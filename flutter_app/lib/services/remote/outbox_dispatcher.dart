import 'dart:convert';

import '../../database/app_database.dart';
import 'erp_tat_gateways.dart';
import 'notification_dispatch_gateway.dart';
import 'remote_sync_gateway.dart';

class OutboxDispatcher {
  OutboxDispatcher({
    required AppDatabase database,
    required RemoteSyncGateway remoteGateway,
    required TatTelemetryGateway tatGateway,
    required NotificationDispatchGateway notificationGateway,
    DateTime Function()? clock,
  }) : _db = database,
       _remoteGateway = remoteGateway,
       _tatGateway = tatGateway,
       _notificationGateway = notificationGateway,
       _clock = clock ?? DateTime.now;

  final AppDatabase _db;
  final RemoteSyncGateway _remoteGateway;
  final TatTelemetryGateway _tatGateway;
  final NotificationDispatchGateway _notificationGateway;
  final DateTime Function() _clock;

  static const Duration _leaseDuration = Duration(minutes: 2);

  /// Processes currently due deliveries.
  ///
  /// Returns the number of deliveries successfully claimed for processing.
  Future<int> dispatchDue({int limit = 50}) async {
    final now = _clock().toUtc();

    final deliveries = await _db.syncOutboxDao.getDueDeliveries(
      now: now,
      limit: limit,
    );

    var claimedCount = 0;

    for (final delivery in deliveries) {
      final leaseToken = await _db.syncOutboxDao.claimDelivery(
        eventId: delivery.eventId,
        destination: delivery.destination,
        now: now,
        leaseDuration: _leaseDuration,
      );

      if (leaseToken == null) continue;

      claimedCount++;

      try {
        final operation = await _db.syncOutboxDao.getOperationByEventId(
          delivery.eventId,
        );

        if (operation == null) {
          throw StateError('Outbox operation not found: ${delivery.eventId}');
        }

        await _dispatchOperation(
          eventId: delivery.eventId,
          destination: delivery.destination,
          operation: operation,
          attemptCount: delivery.attemptCount,
          leaseToken: leaseToken,
        );
      } catch (error) {
        await _recordFailure(
          eventId: delivery.eventId,
          destination: delivery.destination,
          attemptCount: delivery.attemptCount,
          leaseToken: leaseToken,
          error: error,
        );
      }
    }

    return claimedCount;
  }

  Future<void> _dispatchOperation({
    required String eventId,
    required String destination,
    required SyncOutboxRow operation,
    required int attemptCount,
    required String leaseToken,
  }) async {
    switch (destination) {
      case 'remote':
        await _dispatchRemote(
          eventId: eventId,
          operation: operation,
          destination: destination,
          attemptCount: attemptCount,
          leaseToken: leaseToken,
        );
        return;

      case 'tat':
        await _dispatchTat(
          eventId: eventId,
          operation: operation,
          destination: destination,
          attemptCount: attemptCount,
          leaseToken: leaseToken,
        );
        return;

      case 'email':
        await _dispatchEmail(
          eventId: eventId,
          operation: operation,
          destination: destination,
          attemptCount: attemptCount,
          leaseToken: leaseToken,
        );
        return;

      case 'local_only':
        await _db.syncOutboxDao.markDeliverySkipped(
          eventId: eventId,
          destination: destination,
          leaseToken: leaseToken,
          now: _clock().toUtc(),
        );
        return;

      default:
        throw StateError('Unsupported outbox destination: $destination');
    }
  }

  Future<void> _dispatchRemote({
    required String eventId,
    required SyncOutboxRow operation,
    required String destination,
    required int attemptCount,
    required String leaseToken,
  }) async {
    final outcome = await _remoteGateway.pushOutboxEvent(
      eventId: operation.eventId,
      aggregateType: operation.aggregateType,
      aggregateId: operation.aggregateId,
      operationType: operation.operationType,
      payloadJson: operation.payloadJson,
      baseVersion: operation.baseVersion,
    );

    switch (outcome) {
      case RemoteSyncOutcome.syncedToRemote:
        await _markSucceeded(eventId, destination, leaseToken);
        return;

      case RemoteSyncOutcome.conflictDetected:
        await _db.syncOutboxDao.markDeliveryConflict(
          eventId: eventId,
          destination: destination,
          leaseToken: leaseToken,
          reason: 'Remote synchronization conflict.',
          now: _clock().toUtc(),
        );
        return;

      case RemoteSyncOutcome.acceptedOfflineMock:
        await _releaseOffline(eventId, destination, leaseToken);
        return;

      case RemoteSyncOutcome.transientFailure:
        await _recordFailure(
          eventId: eventId,
          destination: destination,
          attemptCount: attemptCount,
          leaseToken: leaseToken,
          error: StateError('Remote synchronization temporarily failed.'),
        );
        return;
    }
  }

  Future<void> _dispatchTat({
    required String eventId,
    required SyncOutboxRow operation,
    required String destination,
    required int attemptCount,
    required String leaseToken,
  }) async {
    final payload = _decodePayload(operation.payloadJson);
    final shipmentId = _requiredString(payload, 'shipmentId');

    final arrival = await _db.shipmentDao.getVehicleArrivalByShipmentId(
      shipmentId,
    );

    if (arrival == null ||
        arrival.gateExitAt == null ||
        arrival.turnaroundMinutes == null) {
      throw StateError(
        'TAT event is missing its vehicle arrival or completion data.',
      );
    }

    final outcome = await _tatGateway.publishVehicleTat(
      shipmentId: shipmentId,
      vehicleNumber: arrival.vehicleNumber,
      gateInAt: arrival.gateInAt,
      gateExitAt: arrival.gateExitAt!,
      turnaroundMinutes: arrival.turnaroundMinutes!,
    );

    switch (outcome) {
      case TatPublishOutcome.publishedToTat:
        await _markSucceeded(eventId, destination, leaseToken);
        return;

      case TatPublishOutcome.recordedOfflineMock:
        await _releaseOffline(eventId, destination, leaseToken);
        return;

      case TatPublishOutcome.deferred:
        await _recordFailure(
          eventId: eventId,
          destination: destination,
          attemptCount: attemptCount,
          leaseToken: leaseToken,
          error: StateError('TAT publication was deferred.'),
        );
        return;
    }
  }

  Future<void> _dispatchEmail({
    required String eventId,
    required SyncOutboxRow operation,
    required String destination,
    required int attemptCount,
    required String leaseToken,
  }) async {
    final payload = _decodePayload(operation.payloadJson);

    final inspectionRef = _requiredString(payload, 'inspectionRef');
    final shipmentRef = _requiredString(payload, 'shipmentRef');
    final supplierId = _requiredString(payload, 'supplierId');
    final decision = _requiredString(payload, 'decision');
    final rejectedQuantity = _requiredInt(payload, 'rejectedQuantity');
    final reason = _requiredString(payload, 'reason');

    final outcome = await _notificationGateway.dispatchInspectionNotification(
      eventId: eventId,
      recipientRole: 'supplier_and_buyer',
      targetId: supplierId,
      subject: 'QC $decision: $shipmentRef ($inspectionRef)',
      body:
          '$rejectedQuantity unit(s) recommended for quarantine. '
          'Reason: $reason',
    );

    switch (outcome) {
      case NotificationDispatchOutcome.sentEmail:
        await _markSucceeded(eventId, destination, leaseToken);
        return;

      case NotificationDispatchOutcome.queuedOfflineMock:
        await _releaseOffline(eventId, destination, leaseToken);
        return;

      case NotificationDispatchOutcome.deferred:
        await _recordFailure(
          eventId: eventId,
          destination: destination,
          attemptCount: attemptCount,
          leaseToken: leaseToken,
          error: StateError('Email delivery was deferred.'),
        );
        return;
    }
  }

  Map<String, dynamic> _decodePayload(String payloadJson) {
    final decoded = jsonDecode(payloadJson);

    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Outbox payload must be a JSON object.');
    }

    return decoded;
  }

  String _requiredString(Map<String, dynamic> payload, String key) {
    final value = payload[key];

    if (value is! String || value.trim().isEmpty) {
      throw FormatException('Missing or invalid payload field: $key');
    }

    return value;
  }

  int _requiredInt(Map<String, dynamic> payload, String key) {
    final value = payload[key];

    if (value is! int || value < 0) {
      throw FormatException('Missing or invalid payload field: $key');
    }

    return value;
  }

  Future<void> _markSucceeded(
    String eventId,
    String destination,
    String leaseToken,
  ) {
    return _db.syncOutboxDao.markDeliverySucceeded(
      eventId: eventId,
      destination: destination,
      leaseToken: leaseToken,
      now: _clock().toUtc(),
    );
  }

  Future<void> _releaseOffline(
    String eventId,
    String destination,
    String leaseToken,
  ) {
    return _db.syncOutboxDao.releaseDeliveryForRetry(
      eventId: eventId,
      destination: destination,
      leaseToken: leaseToken,
      now: _clock().toUtc(),
    );
  }

  Future<void> _recordFailure({
    required String eventId,
    required String destination,
    required String leaseToken,
    required int attemptCount,
    required Object error,
  }) async {
    final now = _clock().toUtc();
    final nextAttemptCount = attemptCount + 1;

    final delayMinutes = 1 << (nextAttemptCount - 1).clamp(0, 6);

    await _db.syncOutboxDao.recordDeliveryFailure(
      eventId: eventId,
      destination: destination,
      leaseToken: leaseToken,
      nextAttemptCount: nextAttemptCount,
      nextAttemptAt: now.add(Duration(minutes: delayMinutes)),
      errorMessage: error.toString(),
      now: now,
    );
  }
}

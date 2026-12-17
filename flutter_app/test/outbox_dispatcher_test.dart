import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:materialiq/database/app_database.dart';
import 'package:materialiq/services/remote/outbox_dispatcher.dart';
import 'package:materialiq/services/remote/remote_sync_gateway.dart';
import 'package:materialiq/services/remote/notification_dispatch_gateway.dart';
import 'package:materialiq/services/remote/erp_tat_gateways.dart';

class FakeRemoteGateway implements RemoteSyncGateway {
  FakeRemoteGateway(this.outcome);

  final RemoteSyncOutcome outcome;
  int calls = 0;

  @override
  bool get isLiveCloudConnected => true;

  @override
  Future<RemoteSyncOutcome> pushOutboxEvent({
    required String eventId,
    required String aggregateType,
    required String aggregateId,
    required String operationType,
    required String payloadJson,
    required int baseVersion,
  }) async {
    calls++;
    return outcome;
  }
}

class FakeTatGateway implements TatTelemetryGateway {
  @override
  bool get isLiveTatConnected => true;

  @override
  Future<TatPublishOutcome> publishVehicleTat({
    required String shipmentId,
    required String vehicleNumber,
    required DateTime gateInAt,
    required DateTime gateExitAt,
    required int turnaroundMinutes,
  }) async {
    return TatPublishOutcome.publishedToTat;
  }
}

class FakeNotificationGateway implements NotificationDispatchGateway {
  @override
  bool get isLiveEmailConnected => true;

  @override
  Future<NotificationDispatchOutcome> dispatchInspectionNotification({
    required String eventId,
    required String recipientRole,
    required String targetId,
    required String subject,
    required String body,
  }) async {
    return NotificationDispatchOutcome.sentEmail;
  }
}

void main() {
  late AppDatabase db;
  final fixedNow = DateTime.utc(2026, 12, 13, 6);

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await db.customStatement('PRAGMA foreign_keys = ON');
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> enqueueRemoteEvent() async {
    await db.syncOutboxDao.enqueueOperation(
      SyncOutboxTableCompanion.insert(
        eventId: 'TEST-EVENT-001',
        aggregateType: 'test',
        aggregateId: 'TEST-001',
        operationType: 'record_barcode_scan',
        payloadJson: '{"test":true}',
        createdAt: fixedNow,
      ),
    );
  }

  Future<OutboxDeliveryRow> getDelivery() async {
    return (await db.select(db.outboxDeliveriesTable).get()).single;
  }

  group('OutboxDispatcher', () {
    test('marks successful remote delivery as delivered', () async {
      await enqueueRemoteEvent();

      final remote = FakeRemoteGateway(RemoteSyncOutcome.syncedToRemote);

      final dispatcher = OutboxDispatcher(
        database: db,
        remoteGateway: remote,
        tatGateway: FakeTatGateway(),
        notificationGateway: FakeNotificationGateway(),
        clock: () => fixedNow,
      );

      final claimed = await dispatcher.dispatchDue();

      final delivery = await getDelivery();
      final operation = await db.syncOutboxDao.getOperationByEventId(
        'TEST-EVENT-001',
      );

      expect(claimed, 1);
      expect(remote.calls, 1);
      expect(delivery.status, 'delivered');
      expect(operation!.status, 'synced');
    });

    test(
      'keeps offline mock delivery queued without increasing attempts',
      () async {
        await enqueueRemoteEvent();

        final remote = FakeRemoteGateway(RemoteSyncOutcome.acceptedOfflineMock);

        final dispatcher = OutboxDispatcher(
          database: db,
          remoteGateway: remote,
          tatGateway: FakeTatGateway(),
          notificationGateway: FakeNotificationGateway(),
          clock: () => fixedNow,
        );

        await dispatcher.dispatchDue();

        final delivery = await getDelivery();

        expect(delivery.status, 'queued');
        expect(delivery.attemptCount, 0);
        expect(delivery.lockedUntil, isNull);
        expect(remote.calls, 1);
      },
    );

    test('records transient failure and schedules retry', () async {
      await enqueueRemoteEvent();

      final remote = FakeRemoteGateway(RemoteSyncOutcome.transientFailure);

      final dispatcher = OutboxDispatcher(
        database: db,
        remoteGateway: remote,
        tatGateway: FakeTatGateway(),
        notificationGateway: FakeNotificationGateway(),
        clock: () => fixedNow,
      );

      await dispatcher.dispatchDue();

      final delivery = await getDelivery();

      expect(delivery.status, 'failed');
      expect(delivery.attemptCount, 1);
      expect(
        delivery.nextAttemptAt!.isAtSameMomentAs(
          fixedNow.add(const Duration(minutes: 1)),
        ),
        isTrue,
      );
      expect(delivery.lockedUntil, isNull);
    });

    test('records remote conflict without retrying', () async {
      await enqueueRemoteEvent();

      final remote = FakeRemoteGateway(RemoteSyncOutcome.conflictDetected);

      final dispatcher = OutboxDispatcher(
        database: db,
        remoteGateway: remote,
        tatGateway: FakeTatGateway(),
        notificationGateway: FakeNotificationGateway(),
        clock: () => fixedNow,
      );

      await dispatcher.dispatchDue();

      final delivery = await getDelivery();
      final operation = await db.syncOutboxDao.getOperationByEventId(
        'TEST-EVENT-001',
      );

      expect(delivery.status, 'conflict');
      expect(delivery.lastError, isNotNull);
      expect(operation!.status, 'conflict');
    });

    test('recovers and dispatches a delivery with an expired lease', () async {
      await enqueueRemoteEvent();

      await (db.update(db.outboxDeliveriesTable)
        ..where((t) => t.eventId.equals('TEST-EVENT-001'))).write(
        OutboxDeliveriesTableCompanion(
          status: const Value('processing'),
          lockedUntil: Value(fixedNow.subtract(const Duration(minutes: 1))),
        ),
      );

      final remote = FakeRemoteGateway(RemoteSyncOutcome.syncedToRemote);

      final dispatcher = OutboxDispatcher(
        database: db,
        remoteGateway: remote,
        tatGateway: FakeTatGateway(),
        notificationGateway: FakeNotificationGateway(),
        clock: () => fixedNow,
      );

      final claimed = await dispatcher.dispatchDue();
      final delivery = await getDelivery();

      expect(claimed, 1);
      expect(remote.calls, 1);
      expect(delivery.status, 'delivered');
      expect(delivery.lockedUntil, isNull);
    });

    test(
      'does not reclaim a delivery with an active processing lease',
      () async {
        await enqueueRemoteEvent();

        await (db.update(db.outboxDeliveriesTable)
          ..where((t) => t.eventId.equals('TEST-EVENT-001'))).write(
          OutboxDeliveriesTableCompanion(
            status: const Value('processing'),
            lockedUntil: Value(fixedNow.add(const Duration(minutes: 1))),
          ),
        );

        final remote = FakeRemoteGateway(RemoteSyncOutcome.syncedToRemote);

        final dispatcher = OutboxDispatcher(
          database: db,
          remoteGateway: remote,
          tatGateway: FakeTatGateway(),
          notificationGateway: FakeNotificationGateway(),
          clock: () => fixedNow,
        );

        final claimed = await dispatcher.dispatchDue();
        final delivery = await getDelivery();

        expect(claimed, 0);
        expect(remote.calls, 0);
        expect(delivery.status, 'processing');
        expect(delivery.lockedUntil?.toUtc(), fixedNow.add(const Duration(minutes: 1)).toUtc());
      },
    );
  });
}

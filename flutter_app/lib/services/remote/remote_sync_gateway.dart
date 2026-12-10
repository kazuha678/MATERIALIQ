/// Isolated remote synchronization contract.
///
/// Phase 1 uses [MockRemoteSyncGateway] because Firebase production approval
/// is pending. When Firebase is authorized in a later phase, a
/// `FirebaseSyncGateway` implementation can be injected without touching
/// domain rules, Drift DAOs, or presentation widgets.
abstract interface class RemoteSyncGateway {
  bool get isLiveCloudConnected;
  Future<RemoteSyncOutcome> pushOutboxEvent({
    required String eventId,
    required String aggregateType,
    required String aggregateId,
    required String operationType,
    required String payloadJson,
    required int baseVersion,
  });
}

enum RemoteSyncOutcome {
  acceptedOfflineMock,
  syncedToRemote,
  conflictDetected,
  transientFailure,
}

class MockRemoteSyncGateway implements RemoteSyncGateway {
  @override
  bool get isLiveCloudConnected => false;

  @override
  Future<RemoteSyncOutcome> pushOutboxEvent({
    required String eventId,
    required String aggregateType,
    required String aggregateId,
    required String operationType,
    required String payloadJson,
    required int baseVersion,
  }) async {
    // Prototype mode: records remain safely queued in local Drift storage.
    return RemoteSyncOutcome.acceptedOfflineMock;
  }
}

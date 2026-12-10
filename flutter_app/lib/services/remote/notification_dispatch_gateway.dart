/// Isolated mockable notification dispatch contract for future company email
/// integration (supplier and buyer alerts).
///
/// Offline-first Phase 2.5 queues notification requests in SyncOutbox and
/// dispatches post-transaction through [MockNotificationDispatchGateway].
abstract interface class NotificationDispatchGateway {
  bool get isLiveEmailConnected;

  Future<NotificationDispatchOutcome> dispatchInspectionNotification({
    required String eventId,
    required String recipientRole,
    required String targetId,
    required String subject,
    required String body,
  });
}

enum NotificationDispatchOutcome {
  queuedOfflineMock,
  sentEmail,
  deferred,
}

class MockNotificationDispatchGateway implements NotificationDispatchGateway {
  @override
  bool get isLiveEmailConnected => false;

  @override
  Future<NotificationDispatchOutcome> dispatchInspectionNotification({
    required String eventId,
    required String recipientRole,
    required String targetId,
    required String subject,
    required String body,
  }) async {
    return NotificationDispatchOutcome.queuedOfflineMock;
  }
}

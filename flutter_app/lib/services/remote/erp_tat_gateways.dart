/// Isolated mockable integration contracts for SAP ERP and Vehicle TAT systems.
///
/// Offline-first Phase 2 uses mock implementations that never perform network
/// calls or connect to live SAP / TAT infrastructure.
abstract interface class SapErpGateway {
  bool get isLiveSapConnected;
  Future<SapPostingOutcome> stagePurchaseOrderGoodsReceipt({
    required String poNumber,
    required String shipmentRef,
    required int quantity,
  });
}

enum SapPostingOutcome {
  queuedOfflineMock,
  postedToSap,
  rejected,
}

class MockSapErpGateway implements SapErpGateway {
  @override
  bool get isLiveSapConnected => false;

  @override
  Future<SapPostingOutcome> stagePurchaseOrderGoodsReceipt({
    required String poNumber,
    required String shipmentRef,
    required int quantity,
  }) async {
    return SapPostingOutcome.queuedOfflineMock;
  }
}

abstract interface class TatTelemetryGateway {
  bool get isLiveTatConnected;
  Future<TatPublishOutcome> publishVehicleTat({
    required String shipmentId,
    required String vehicleNumber,
    required DateTime gateInAt,
    required DateTime gateExitAt,
    required int turnaroundMinutes,
  });
}

enum TatPublishOutcome {
  recordedOfflineMock,
  publishedToTat,
  deferred,
}

class MockTatTelemetryGateway implements TatTelemetryGateway {
  @override
  bool get isLiveTatConnected => false;

  @override
  Future<TatPublishOutcome> publishVehicleTat({
    required String shipmentId,
    required String vehicleNumber,
    required DateTime gateInAt,
    required DateTime gateExitAt,
    required int turnaroundMinutes,
  }) async {
    return TatPublishOutcome.recordedOfflineMock;
  }
}

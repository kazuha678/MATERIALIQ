import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';
import '../../data/repositories/drift_warehouse_repository.dart';
import '../../data/repositories/drift_barcode_lookup_repository.dart';
import '../../data/repositories/drift_inspection_repository.dart';
import '../../data/repositories/drift_po_packing_repositories.dart';
import '../../data/repositories/drift_shipment_repository.dart';
import '../../data/repositories/mock_repositories.dart';
import '../../data/seed/synthetic_seed_data.dart';
import '../../database/app_database.dart';
import '../../domain/models/domain_models.dart';
import '../../domain/repositories/repositories.dart';
import '../../domain/rules/materialiq_rules.dart';
import '../../services/demo/demo_inspection_generator.dart';
import '../../services/evidence/local_evidence_picker.dart';
import '../../services/remote/erp_tat_gateways.dart';
import '../../services/remote/notification_dispatch_gateway.dart';
import '../../services/remote/outbox_dispatcher.dart';
import '../../services/remote/remote_sync_gateway.dart';
import '../../services/scanner/barcode_scanner_service.dart';
import '../../services/scanner/mobile_scanner_barcode_service.dart';
import '../constants/app_roles.dart';

/// Database provider overridden in main.dart after opening the local SQLite database.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  throw UnimplementedError(
    'appDatabaseProvider must be overridden with an opened AppDatabase instance.',
  );
});

final remoteSyncGatewayProvider = Provider<RemoteSyncGateway>((ref) {
  return MockRemoteSyncGateway();
});

final sapErpGatewayProvider = Provider<SapErpGateway>((ref) {
  return MockSapErpGateway();
});

final tatTelemetryGatewayProvider = Provider<TatTelemetryGateway>((ref) {
  return MockTatTelemetryGateway();
});

final notificationDispatchGatewayProvider =
    Provider<NotificationDispatchGateway>((ref) {
      return MockNotificationDispatchGateway();
    });

final outboxDispatcherProvider = Provider<OutboxDispatcher>((ref) {
  return OutboxDispatcher(
    database: ref.watch(appDatabaseProvider),
    remoteGateway: ref.watch(remoteSyncGatewayProvider),
    tatGateway: ref.watch(tatTelemetryGatewayProvider),
    notificationGateway: ref.watch(notificationDispatchGatewayProvider),
  );
});

final localEvidencePickerProvider = Provider<LocalEvidencePicker>((ref) {
  return DeviceLocalEvidencePicker();
});

final demoInspectionGeneratorProvider = Provider<DemoInspectionGenerator>((
  ref,
) {
  return DemoInspectionGenerator(ref.watch(appDatabaseProvider));
});

final barcodeScannerServiceProvider = Provider<BarcodeScannerService>((ref) {
  final service = MobileScannerBarcodeService();
  ref.onDispose(service.dispose);
  return service;
});

final stockMovementLedgerGuardProvider = Provider<StockMovementLedgerGuard>((
  ref,
) {
  return StockMovementLedgerGuard();
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final repo = MockAuthRepository();
  ref.onDispose(repo.dispose);
  return repo;
});

final masterDataRepositoryProvider = Provider<MasterDataRepository>((ref) {
  return DriftMasterDataRepository(ref.watch(appDatabaseProvider));
});

final auditRepositoryProvider = Provider<AuditRepository>((ref) {
  return DriftAuditRepository(ref.watch(appDatabaseProvider));
});

final warehouseRepositoryProvider = Provider<WarehouseRepository>((ref) {
  return DriftWarehouseRepository(ref.watch(appDatabaseProvider));
});
final inventoryLotsStreamProvider = StreamProvider<List<InventoryLot>>((ref) {
  final actor = ref.watch(sessionControllerProvider);
  final perms = getRolePermissions(actor.role);

  if (!perms.canViewInternalWarehouse) {
    return Stream.value(const []);
  }

  return ref.watch(warehouseRepositoryProvider).watchInventoryLots(actor);
});

final warehouseMovementsStreamProvider = StreamProvider<List<StockMovement>>((
  ref,
) {
  final actor = ref.watch(sessionControllerProvider);
  final perms = getRolePermissions(actor.role);

  if (!perms.canViewInternalWarehouse) {
    return Stream.value(const []);
  }

  return ref.watch(warehouseRepositoryProvider).watchStockMovements(actor);
});

final packingStandardsRepositoryProvider = Provider<PackingStandardsRepository>(
  (ref) {
    return DriftPackingStandardsRepository(ref.watch(appDatabaseProvider));
  },
);

final purchaseOrderRepositoryProvider = Provider<PurchaseOrderRepository>((
  ref,
) {
  return DriftPurchaseOrderRepository(ref.watch(appDatabaseProvider));
});

final shipmentRepositoryProvider = Provider<ShipmentRepository>((ref) {
  return DriftShipmentRepository(
    ref.watch(appDatabaseProvider),
    tatGateway: ref.watch(tatTelemetryGatewayProvider),
  );
});

final barcodeLookupRepositoryProvider = Provider<BarcodeLookupRepository>((
  ref,
) {
  return DriftBarcodeLookupRepository(ref.watch(appDatabaseProvider));
});

final inspectionRepositoryProvider = Provider<InspectionRepository>((ref) {
  return DriftInspectionRepository(
    ref.watch(appDatabaseProvider),
    notificationGateway: ref.watch(notificationDispatchGatewayProvider),
  );
});

class SessionController extends Notifier<UserProfile> {
  @override
  UserProfile build() {
    return ref.read(authRepositoryProvider).currentSession;
  }

  Future<void> switchRole(UserRole role, {String? supplierId}) async {
    final nextUser = await ref
        .read(authRepositoryProvider)
        .switchDemoRole(role, supplierId: supplierId);
    state = nextUser;
  }
}

final sessionControllerProvider =
    NotifierProvider<SessionController, UserProfile>(SessionController.new);

final rolePermissionsProvider = Provider<RolePermissions>((ref) {
  final user = ref.watch(sessionControllerProvider);
  return getRolePermissions(user.role);
});

final availableDemoSuppliersProvider = Provider<List<Supplier>>((ref) {
  return SyntheticSeedData.suppliers.where((s) => s.isActive).toList();
});

final suppliersStreamProvider = StreamProvider<List<Supplier>>((ref) {
  final actor = ref.watch(sessionControllerProvider);
  return ref.watch(masterDataRepositoryProvider).watchSuppliers(actor);
});

final materialsStreamProvider = StreamProvider<List<MaterialItem>>((ref) {
  final actor = ref.watch(sessionControllerProvider);
  return ref.watch(masterDataRepositoryProvider).watchMaterials(actor);
});

final storageLocationsStreamProvider = StreamProvider<List<WarehouseLocation>>((
  ref,
) {
  final actor = ref.watch(sessionControllerProvider);
  final perms = getRolePermissions(actor.role);
  if (!perms.canViewInternalWarehouse) {
    return Stream.value(const []);
  }
  return ref.watch(masterDataRepositoryProvider).watchStorageLocations(actor);
});

final auditEventsStreamProvider = StreamProvider<List<AuditEvent>>((ref) {
  final actor = ref.watch(sessionControllerProvider);
  final perms = getRolePermissions(actor.role);
  if (!perms.canViewInternalAudit) {
    return Stream.value(const []);
  }
  return ref.watch(auditRepositoryProvider).watchAuditEvents(actor);
});

final pendingOutboxCountProvider = StreamProvider<int>((ref) {
  final actor = ref.watch(sessionControllerProvider);
  if (actor.role == UserRole.supplier) {
    return Stream.value(0);
  }
  final db = ref.watch(appDatabaseProvider);
  return db.syncOutboxDao.watchPendingOperations().map((rows) => rows.length);
});
final emailDeliveriesStreamProvider = StreamProvider<List<TypedResult>>((ref) {
  final actor = ref.watch(sessionControllerProvider);
  if (actor.role == UserRole.supplier) {
    return Stream.value(const []);
  }
  final db = ref.watch(appDatabaseProvider);
  return db.syncOutboxDao.watchEmailDeliveries(
    scopedFacilityId: actor.facilityId,
  );
});

final packingInstructionsStreamProvider =
    StreamProvider<List<PackingInstruction>>((ref) {
      final actor = ref.watch(sessionControllerProvider);
      return ref
          .watch(packingStandardsRepositoryProvider)
          .watchPackingInstructions(actor);
    });

final packingAcknowledgementsStreamProvider =
    StreamProvider<List<PackingAcknowledgement>>((ref) {
      final actor = ref.watch(sessionControllerProvider);
      return ref
          .watch(packingStandardsRepositoryProvider)
          .watchAcknowledgements(actor);
    });

final purchaseOrdersStreamProvider = StreamProvider<List<PurchaseOrder>>((ref) {
  final actor = ref.watch(sessionControllerProvider);
  return ref.watch(purchaseOrderRepositoryProvider).watchPurchaseOrders(actor);
});

final shipmentsStreamProvider = StreamProvider<List<Shipment>>((ref) {
  final actor = ref.watch(sessionControllerProvider);
  return ref.watch(shipmentRepositoryProvider).watchShipments(actor);
});

final shipmentByIdStreamProvider = StreamProvider.family<Shipment?, String>((
  ref,
  shipmentId,
) {
  final actor = ref.watch(sessionControllerProvider);
  return ref
      .watch(shipmentRepositoryProvider)
      .watchShipments(actor)
      .map(
        (shipments) => shipments.where((s) => s.id == shipmentId).firstOrNull,
      );
});

final vehicleArrivalsStreamProvider =
    StreamProvider<List<VehicleArrivalRecord>>((ref) {
      final actor = ref.watch(sessionControllerProvider);
      return ref.watch(shipmentRepositoryProvider).watchVehicleArrivals(actor);
    });

final recentScansStreamProvider = StreamProvider<List<ScanHistoryEntry>>((ref) {
  final actor = ref.watch(sessionControllerProvider);
  return ref.watch(barcodeLookupRepositoryProvider).watchRecentScans(actor);
});

final inspectionsStreamProvider = StreamProvider<List<InspectionRecord>>((ref) {
  final actor = ref.watch(sessionControllerProvider);
  return ref.watch(inspectionRepositoryProvider).watchInspections(actor);
});

final quarantineRecordsStreamProvider = StreamProvider<List<QuarantineRecord>>((
  ref,
) {
  final actor = ref.watch(sessionControllerProvider);
  final perms = getRolePermissions(actor.role);
  if (!perms.canViewInternalQuarantine) {
    return Stream.value(const []);
  }
  return ref.watch(inspectionRepositoryProvider).watchQuarantineRecords(actor);
});

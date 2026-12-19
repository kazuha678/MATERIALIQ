import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/stage1_tables.dart';
import '../tables/stage2_po_packing_tables.dart';
import '../tables/stage3_shipment_arrival_tables.dart';

part 'stage3_shipment_arrival_daos.g.dart';

@DriftAccessor(
  tables: [
    ShipmentsTable,
    ShipmentCheckpointsTable,
    VehicleArrivalsTable,
    PurchaseOrdersTable,
    SuppliersTable,
    MaterialsTable,
  ],
)
class ShipmentDao extends DatabaseAccessor<AppDatabase>
    with _$ShipmentDaoMixin {
  ShipmentDao(super.db);

  Future<int> countShipments() async {
    final rows = await select(shipmentsTable).get();
    return rows.length;
  }

  Future<void> seedShipments({
    required List<ShipmentsTableCompanion> shipments,
    required List<ShipmentCheckpointsTableCompanion> checkpoints,
    required List<VehicleArrivalsTableCompanion> vehicleArrivals,
  }) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(shipmentsTable, shipments);
      b.insertAll(
        shipmentCheckpointsTable,
        checkpoints,
        mode: InsertMode.insertOrIgnore,
      );
      b.insertAll(
        vehicleArrivalsTable,
        vehicleArrivals,
        mode: InsertMode.insertOrIgnore,
      );
    });
  }

  Stream<List<ShipmentRow>> watchShipments({
    String? scopedSupplierId,
    String? facilityId,
    String? poId,
  }) {
    final query = select(shipmentsTable)
      ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]);

    if (scopedSupplierId != null) {
      query.where((t) => t.supplierId.equals(scopedSupplierId));
    }

    if (facilityId != null) {
      query.where((t) => t.facilityId.equals(facilityId));
    }

    if (poId != null) {
      query.where((t) => t.poId.equals(poId));
    }

    return query.watch();
  }

  Future<List<ShipmentRow>> getShipmentsForPo(String poId) {
    return (select(shipmentsTable)..where((t) => t.poId.equals(poId))).get();
  }

  Future<ShipmentRow?> getShipmentById(
    String id, {
    String? scopedSupplierId,
    String? facilityId,
  }) {
    final query = select(shipmentsTable)..where((t) => t.id.equals(id));
    if (scopedSupplierId != null) {
      query.where((t) => t.supplierId.equals(scopedSupplierId));
    }
    if (facilityId != null) {
      query.where((t) => t.facilityId.equals(facilityId));
    }
    return query.getSingleOrNull();
  }

  Future<ShipmentRow?> getShipmentByRef(String shipmentRef) {
    return (select(shipmentsTable)
      ..where((t) => t.shipmentRef.equals(shipmentRef))).getSingleOrNull();
  }

  Future<ShipmentRow?> getShipmentByQrCode(
    String qrCode, {
    String? scopedSupplierId,
    String? facilityId,
  }) {
    final query = select(shipmentsTable)
      ..where((t) => t.qrIdentifier.equals(qrCode));
    if (scopedSupplierId != null) {
      query.where((t) => t.supplierId.equals(scopedSupplierId));
    }
    if (facilityId != null) {
      query.where((t) => t.facilityId.equals(facilityId));
    }
    return query.getSingleOrNull();
  }

  Future<List<ShipmentCheckpointRow>> getCheckpointsForShipment(
    String shipmentId,
  ) {
    return (select(shipmentCheckpointsTable)
          ..where((t) => t.shipmentId.equals(shipmentId))
          ..orderBy([(t) => OrderingTerm.asc(t.occurredAt)]))
        .get();
  }

  Future<void> insertShipment(ShipmentsTableCompanion entry) {
    return into(shipmentsTable).insert(entry);
  }

  Future<int> updateShipment(
    String id, {
    required String facilityId,
    required int expectedVersion,
    required ShipmentsTableCompanion companion,
  }) {
    return (update(shipmentsTable)..where(
      (t) =>
          t.id.equals(id) &
          t.facilityId.equals(facilityId) &
          t.version.equals(expectedVersion),
    )).write(companion);
  }

  Future<void> insertCheckpoint(ShipmentCheckpointsTableCompanion entry) {
    return into(shipmentCheckpointsTable).insert(entry);
  }

  Stream<List<VehicleArrivalRow>> watchVehicleArrivals({
    String? scopedSupplierId,
    String? facilityId,
  }) {
    final query = select(vehicleArrivalsTable)
      ..orderBy([(t) => OrderingTerm.desc(t.gateInAt)]);

    if (scopedSupplierId != null) {
      query.where((t) => t.supplierId.equals(scopedSupplierId));
    }

    if (facilityId != null) {
      query.where((t) => t.facilityId.equals(facilityId));
    }

    return query.watch();
  }

  Future<VehicleArrivalRow?> getVehicleArrivalByShipmentId(
    String shipmentId, {
    String? facilityId,
  }) {
    final query = select(vehicleArrivalsTable)
      ..where((t) => t.shipmentId.equals(shipmentId));

    if (facilityId != null) {
      query.where((t) => t.facilityId.equals(facilityId));
    }

    return query.getSingleOrNull();
  }

  Future<void> insertVehicleArrival(VehicleArrivalsTableCompanion entry) {
    return into(vehicleArrivalsTable).insert(entry);
  }

  Future<int> updateVehicleArrival(
    String id, {
    required String facilityId,
    required int expectedVersion,
    required VehicleArrivalsTableCompanion companion,
  }) {
    return (update(vehicleArrivalsTable)..where(
      (t) =>
          t.id.equals(id) &
          t.facilityId.equals(facilityId) &
          t.version.equals(expectedVersion),
    )).write(companion);
  }
}

import 'package:drift/drift.dart';

import 'stage1_tables.dart';
import 'stage2_po_packing_tables.dart';

/// Stage 3 of 4 Drift Tables (Part A — Shipments & Dock Arrival):
/// ShipmentsTable, ShipmentCheckpointsTable, VehicleArrivalsTable.

@TableIndex(name: 'idx_shipments_po', columns: {#poId})
@TableIndex(name: 'idx_shipments_supplier', columns: {#supplierId})
@TableIndex(name: 'idx_shipments_material', columns: {#materialId})
@TableIndex(name: 'idx_shipments_stage', columns: {#stage})
@TableIndex(name: 'idx_shipments_facility', columns: {#facilityId})
@DataClassName('ShipmentRow')
class ShipmentsTable extends Table {
  TextColumn get id => text()();
  TextColumn get shipmentRef => text().unique()();
  TextColumn get poId => text().references(PurchaseOrdersTable, #id)();
  TextColumn get poNumber => text()();
  TextColumn get supplierId => text().references(SuppliersTable, #id)();
  TextColumn get facilityId => text()();
  TextColumn get destinationFacility => text()();
  TextColumn get stage => text().withDefault(const Constant('dispatched'))();
  DateTimeColumn get dispatchDate => dateTime()();
  DateTimeColumn get expectedDeliveryDate => dateTime()();
  DateTimeColumn get actualArrivalDate => dateTime().nullable()();
  TextColumn get carrierName => text()();
  TextColumn get vehicleNumber => text()();
  TextColumn get driverName => text()();
  TextColumn get driverPhone => text()();
  TextColumn get dockBay => text().nullable()();
  TextColumn get proofOfDeliveryRef => text().nullable()();
  TextColumn get proofOfDeliveryNote => text().nullable()();
  BoolColumn get isDelayed => boolean().withDefault(const Constant(false))();
  TextColumn get delayReason => text().nullable()();
  TextColumn get materialId => text().references(MaterialsTable, #id)();
  IntColumn get expectedQuantity => integer()();
  IntColumn get dispatchedQuantity => integer()();
  IntColumn get acceptedQuantity => integer().withDefault(const Constant(0))();
  IntColumn get rejectedQuantity => integer().withDefault(const Constant(0))();
  TextColumn get unit => text()();
  IntColumn get packageCount => integer()();
  TextColumn get qrIdentifier => text().unique()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => const [
        'CHECK (expected_quantity > 0)',
        'CHECK (dispatched_quantity > 0)',
        'CHECK (accepted_quantity >= 0 AND rejected_quantity >= 0)',
        'CHECK (package_count > 0)',
      ];
}

@TableIndex(name: 'idx_shipment_checkpoints_shipment', columns: {#shipmentId})
@TableIndex(name: 'idx_shipment_checkpoints_supplier', columns: {#supplierId})
@DataClassName('ShipmentCheckpointRow')
class ShipmentCheckpointsTable extends Table {
  TextColumn get eventId => text()();
  TextColumn get shipmentId => text().references(ShipmentsTable, #id)();
  TextColumn get supplierId => text().references(SuppliersTable, #id)();
  TextColumn get stage => text()();
  DateTimeColumn get occurredAt => dateTime()();
  TextColumn get actorName => text()();
  TextColumn get note => text()();
  BoolColumn get isDelayEvent => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {eventId};
}

@TableIndex(name: 'idx_vehicle_arrivals_shipment', columns: {#shipmentId})
@TableIndex(name: 'idx_vehicle_arrivals_po', columns: {#poId})
@TableIndex(name: 'idx_vehicle_arrivals_supplier', columns: {#supplierId})
@TableIndex(name: 'idx_vehicle_arrivals_vehicle', columns: {#vehicleNumber})
@DataClassName('VehicleArrivalRow')
class VehicleArrivalsTable extends Table {
  TextColumn get id => text()();
  TextColumn get shipmentId => text().unique().references(ShipmentsTable, #id)();
  TextColumn get poId => text().references(PurchaseOrdersTable, #id)();
  TextColumn get supplierId => text().references(SuppliersTable, #id)();
  TextColumn get facilityId => text()();
  TextColumn get vehicleNumber => text()();
  TextColumn get driverName => text()();
  TextColumn get driverPhone => text()();
  TextColumn get dockBay => text()();
  DateTimeColumn get gateInAt => dateTime()();
  DateTimeColumn get verificationStartedAt => dateTime().nullable()();
  DateTimeColumn get verificationCompletedAt => dateTime().nullable()();
  DateTimeColumn get gateExitAt => dateTime().nullable()();
  IntColumn get turnaroundMinutes => integer().nullable()();
  TextColumn get podRef => text()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get recordedBy => text()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get syncStatus =>
      text().withDefault(const Constant('pending_create'))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => const [
        'CHECK (verification_started_at IS NULL OR verification_started_at >= gate_in_at)',
        'CHECK (verification_completed_at IS NULL OR (verification_started_at IS NOT NULL AND verification_completed_at >= verification_started_at))',
        'CHECK (gate_exit_at IS NULL OR (verification_completed_at IS NOT NULL AND gate_exit_at >= verification_completed_at))',
        'CHECK (turnaround_minutes IS NULL OR turnaround_minutes >= 0)',
      ];
}

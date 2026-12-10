import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../core/constants/app_roles.dart';
import '../../core/constants/storage_locations.dart';
import '../../core/errors/app_exception.dart';
import '../../core/utils/id_generator.dart';
import '../../database/app_database.dart';
import '../../domain/models/domain_models.dart';
import '../../domain/rules/materialiq_rules.dart';
import '../../data/seed/stage5_seed_data.dart';

enum DemoInspectionScenario {
  accepted('Accepted'),
  rejected('Rejected'),
  partiallyAccepted('Partially Accepted');

  const DemoInspectionScenario(this.label);
  final String label;
}

class DemoInspectionGenerator {
  DemoInspectionGenerator(
    this._db, {
    bool isReleaseMode = kReleaseMode,
  }) : _isReleaseMode = isReleaseMode;

  final AppDatabase _db;
  final bool _isReleaseMode;

  Future<InspectionRecord> generatePendingInspection({
    required UserProfile actor,
    required String requestKey,
    required DemoInspectionScenario scenario,
  }) async {
    if (_isReleaseMode) {
      throw const UnauthorizedRoleException(
        'Demo inspection generator is disabled in release builds.',
      );
    }

    RoleSecurityGuard.assertPermission(
      actor,
      (_) => actor.role == UserRole.administrator,
      'generate demo test inspection',
    );

    return _db.transaction(() async {
      final now = DateTime.now().toUtc();
      final enqueued = await _db.syncOutboxDao.enqueueOperation(
        SyncOutboxTableCompanion.insert(
          eventId: requestKey,
          aggregateType: 'demo_inspection',
          aggregateId: requestKey,
          operationType: 'generate_demo_inspection',
          payloadJson: jsonEncode({
            'scenario': scenario.name,
            'actorId': actor.id,
          }),
          createdAt: now,
        ),
      );
      if (!enqueued) {
        throw DuplicateEventException(
          'Duplicate demo inspection generation blocked for requestKey $requestKey.',
        );
      }

      final suffix =
          IdGenerator.newEventId().replaceAll('-', '').substring(0, 6).toUpperCase();
      final shipmentId = 'SHP-DEMO-$suffix';
      final shipmentRef = 'DEMO-SHP-$suffix';
      final qrIdentifier = 'QR-DEMO-$suffix';
      final inspectionId = 'INS-DEMO-$suffix';
      final inspectionRef = 'DEMO-INS-$suffix';

      await _db.shipmentDao.insertShipment(
        ShipmentsTableCompanion.insert(
          id: shipmentId,
          shipmentRef: shipmentRef,
          poId: 'PO-2026-7730',
          poNumber: 'PO-AL-2026-7730',
          supplierId: 'SUP-01',
          facilityId: StorageLocations.defaultFacilityId,
          destinationFacility: StorageLocations.defaultFacilityName,
          stage: Value(ShipmentStage.inspectionPending.name),
          dispatchDate: now.subtract(const Duration(hours: 6)),
          expectedDeliveryDate: now.add(const Duration(hours: 2)),
          actualArrivalDate: Value(now),
          carrierName: '[DEMO] Southern Freight',
          vehicleNumber: 'TN-DEMO-$suffix',
          driverName: '[DEMO] Test Driver',
          driverPhone: '+91 90000 00000',
          dockBay: const Value('Dock 01'),
          proofOfDeliveryRef: Value('POD-DEMO-$suffix'),
          proofOfDeliveryNote: Value(
            '[DEMO] Generated for physical QC testing (${scenario.label}).',
          ),
          materialId: 'MAT-101',
          expectedQuantity: 40,
          dispatchedQuantity: 40,
          unit: 'PCS',
          packageCount: 4,
          qrIdentifier: qrIdentifier,
          updatedAt: now,
          syncStatus: Value(SyncStatus.pendingCreate.key),
        ),
      );

      final (acceptedQty, rejectedQty, pkgCompliant, abnormalities) =
          switch (scenario) {
        DemoInspectionScenario.accepted => (
            40,
            0,
            true,
            '[DEMO] Packaging intact per SOP-PKG-PT-01.',
          ),
        DemoInspectionScenario.rejected => (
            0,
            40,
            false,
            '[DEMO] Torn VCI film & surface corrosion observed on crate.',
          ),
        DemoInspectionScenario.partiallyAccepted => (
            32,
            8,
            false,
            '[DEMO] 8 units with crushed corner dunnage; 32 units intact.',
          ),
      };

      final checklist = [
        const InspectionChecklistItem(
          id: 'CHK-1',
          label: 'Verify 120-micron amber VCI film seal',
          mandatory: true,
        ),
        const InspectionChecklistItem(
          id: 'CHK-2',
          label: 'Verify ISPM-15 crate & galvanized strapping',
          mandatory: true,
        ),
      ];

      await _db.inspectionDao.insertInspection(
        InspectionRecordsTableCompanion.insert(
          id: inspectionId,
          inspectionRef: inspectionRef,
          shipmentId: shipmentId,
          shipmentRef: shipmentRef,
          materialId: 'MAT-101',
          supplierId: 'SUP-01',
          facilityId: StorageLocations.defaultFacilityId,
          packingInstructionId: 'PKG-01',
          packingSnapshotJson: Stage5SeedData.buildPackingSnapshotJson('PKG-01'),
          expectedQuantity: 40,
          receivedQuantity: 40,
          acceptedQuantity: acceptedQty,
          rejectedQuantity: rejectedQty,
          packingStandardCompliant: Value(pkgCompliant),
          packingAbnormalities: Value(abnormalities),
          decision: Value(InspectionDecision.pending.name),
          inspectorName: actor.name,
          checklistJson: jsonEncode(
            checklist
                .map(
                  (c) => {
                    'id': c.id,
                    'label': c.label,
                    'mandatory': c.mandatory,
                    'status': c.status.name,
                    'remarks': c.remarks,
                  },
                )
                .toList(),
          ),
          createdAt: now,
          syncStatus: Value(SyncStatus.pendingCreate.key),
        ),
      );

      await _db.masterDataDao.insertAuditEvent(
        AuditEventsTableCompanion.insert(
          id: IdGenerator.prefixedId('AUD'),
          eventId: IdGenerator.newEventId(),
          occurredAt: now,
          actorUid: actor.id,
          actorName: actor.name,
          actorRole: actor.role.storageKey,
          facilityId: actor.facilityId,
          supplierId: const Value('SUP-01'),
          action: 'GENERATE_DEMO_INSPECTION',
          entityType: 'Inspection',
          entityId: inspectionId,
          entityRef: inspectionRef,
          details:
              '[DEMO] Generated pending inspection $inspectionRef (${scenario.label}) for $shipmentRef.',
        ),
      );

      return InspectionRecord(
        id: inspectionId,
        inspectionRef: inspectionRef,
        shipmentId: shipmentId,
        shipmentRef: shipmentRef,
        materialId: 'MAT-101',
        supplierId: 'SUP-01',
        facilityId: StorageLocations.defaultFacilityId,
        expectedQuantity: 40,
        receivedQuantity: 40,
        acceptedQuantity: acceptedQty,
        rejectedQuantity: rejectedQty,
        packagingCondition: PackagingCondition.unchecked,
        physicalDamageObserved: false,
        specificationCompliant: false,
        decision: InspectionDecision.pending,
        rejectionReason: '',
        inspectorName: actor.name,
        createdAt: now,
        checklist: checklist,
        packingInstructionId: 'PKG-01',
        packingSnapshotJson: Stage5SeedData.buildPackingSnapshotJson('PKG-01'),
        packingStandardCompliant: pkgCompliant,
        packingAbnormalities: abnormalities,
        syncStatus: SyncStatus.pendingCreate,
      );
    });
  }
}

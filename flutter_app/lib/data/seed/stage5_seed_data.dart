import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/constants/storage_locations.dart';
import '../../database/app_database.dart';
import 'stage2_seed_data.dart';

class Stage5SeedData {
  const Stage5SeedData._();

  static String buildPackingSnapshotJson(String packingInstructionId) {
    final instr = Stage2SeedData.packingInstructions.firstWhere(
      (p) => p.id == packingInstructionId,
      orElse: () => Stage2SeedData.packingInstructions.first,
    );
    return jsonEncode({
      'id': instr.id,
      'code': instr.code,
      'revision': instr.revision,
      'title': instr.title,
      'steps': instr.steps,
      'requiredMaterials': instr.requiredMaterials,
      'handlingPrecautions': instr.handlingPrecautions,
      'stackingRestrictions': instr.stackingRestrictions,
      'transportRequirements': instr.transportRequirements,
    });
  }

  static List<InspectionRecordsTableCompanion> inspectionCompanions() => [
        InspectionRecordsTableCompanion.insert(
          id: 'INS-2026-0415',
          inspectionRef: 'INS-2026-0415',
          shipmentId: 'SHP-02',
          shipmentRef: 'SHP-2026-0894',
          materialId: 'MAT-102',
          supplierId: 'SUP-02',
          facilityId: StorageLocations.defaultFacilityId,
          packingInstructionId: 'PKG-02',
          packingSnapshotJson: buildPackingSnapshotJson('PKG-02'),
          expectedQuantity: 18,
          receivedQuantity: 18,
          acceptedQuantity: 18,
          rejectedQuantity: 0,
          packagingCondition: const Value('minorWear'),
          packingStandardCompliant: const Value(true),
          packingAbnormalities: const Value(
            'Slight tarpaulin scuff on Stillage #3; EVA foam cradles intact.',
          ),
          decision: const Value('pending'),
          inspectorName: 'Ananya Deshmukh',
          checklistJson: jsonEncode([
            {
              'id': 'CHK-01',
              'label': 'LDPE spindle thread protectors intact',
              'mandatory': true,
              'status': 'unchecked',
              'remarks': '',
            },
            {
              'id': 'CHK-02',
              'label': 'Returnable steel stillage & EVA cradles undamaged',
              'mandatory': true,
              'status': 'unchecked',
              'remarks': '',
            },
          ]),
          createdAt: DateTime.utc(2026, 12, 1, 8, 50),
          syncStatus: const Value('synced'),
        ),
      ];

  static List<InspectionEvidenceTableCompanion> evidenceCompanions() => [
        InspectionEvidenceTableCompanion.insert(
          id: 'EVD-01',
          inspectionId: 'INS-2026-0415',
          localFilePath: '/local/evidence/ins_2026_0415_stillage3.jpg',
          mimeType: 'image/jpeg',
          caption: const Value('Stillage #3 tarpaulin scuff at Dock 02'),
          capturedBy: 'Senthil Kumar R.',
          capturedAt: DateTime.utc(2026, 12, 1, 8, 45),
          syncStatus: const Value('synced'),
        ),
      ];

  static List<QuarantineRecordsTableCompanion> quarantineCompanions() =>
      const [];
}

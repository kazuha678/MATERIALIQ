import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/providers/app_providers.dart';
import 'data/repositories/drift_inspection_repository.dart';
import 'data/repositories/drift_po_packing_repositories.dart';
import 'data/repositories/drift_shipment_repository.dart';
import 'data/repositories/mock_repositories.dart';
import 'database/app_database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = await AppDatabase.openLocal();
  final masterDataRepo = DriftMasterDataRepository(database);
  await masterDataRepo.seedIfEmpty();
  final purchaseOrderRepo = DriftPurchaseOrderRepository(database);
  await purchaseOrderRepo.seedIfEmpty();
  final shipmentRepo = DriftShipmentRepository(database);
  await shipmentRepo.seedIfEmpty();
  final inspectionRepo = DriftInspectionRepository(database);
  await inspectionRepo.seedIfEmpty();

  runApp(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(database),
      ],
      child: const MaterialiqApp(),
    ),
  );
}

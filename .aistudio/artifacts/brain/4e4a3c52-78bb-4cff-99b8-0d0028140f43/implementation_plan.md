# MATERIALIQ — Existing Flutter Implementation Audit & 1-Month MVP Plan

A rigorous, source-verified audit of `/flutter_app/` (no source files modified, `/src/` React prototype preserved intact) paired with a prioritized 4-week single-developer roadmap to deliver the MATERIALIQ Android-first MVP.

---

## User Review & Critical Decisions

> [!IMPORTANT]
> Confirmed planning decisions shape the 4-week roadmap below. Because no Flutter or Dart SDK is installed in this environment, **zero Dart code has been compiled or tested yet**—Week 1 Day 1 begins with runner generation, `build_runner`, static analysis, and baseline unit test execution.

- **Target Platform Priority**: Android first (physical APK validation in Weeks 2–4), followed by iOS runner/CocoaPods verification.
- **Barcode & QR Scanning Scope**: Phone camera scanner (`mobile_scanner` + Android camera permission) with manual QR/code entry fallback.
- **Backend & ERP Scope**: Offline-first Drift SQLite as the system of record, keeping both Firebase (`RemoteSyncGateway`) and SAP (`SapIntegrationGateway`) isolated behind repository/service interfaces with mock implementations for Month 1.

---

## 1. Executive Audit Summary

`/flutter_app/` currently implements **Phase 1 — Stage 1 of 4** of the Flutter migration. It provides a clean feature-first architecture, design system tokens, shared shell widgets, `GoRouter` RBAC redirects, domain rules, and 6 Stage 1 Drift master/outbox/audit tables. However, **none of the core operational workflows** (Purchase Orders, Supplier Dispatch, Shipments, Dock Arrival, QR Camera Scanning, Quality Inspection, Quarantine UI, or Persistent Warehouse Putaway) are implemented in Drift or UI yet.

---

## 2. Comprehensive Implementation Audit

### 2.1 Feature Completion Classification Matrix

| Feature / Capability | Status | Evidence & Exact File Paths | Notes / Gaps |
| :--- | :--- | :--- | :--- |
| **App Bootstrap, Theme & Design Tokens** | **Partially implemented** | `flutter_app/pubspec.yaml`, `flutter_app/lib/app.dart`, `flutter_app/lib/main.dart`, `flutter_app/lib/core/config/app_theme.dart` | `#101C2C` theme & Material 3 config exist; missing `android/` & `ios/` platform runners and generated `.g.dart` files prevent build. |
| **Shared UI Components (`AppShell`, Badges, Dialogs)** | **Partially implemented** | `flutter_app/lib/core/widgets/app_shell.dart`, `status_badge.dart`, `confirmation_dialog.dart`, `role_switcher_sheet.dart`, `flutter_app/lib/features/auth/presentation/splash_screen.dart` | Complete source code for adaptive mobile bottom nav / desktop rail, semantic badges, confirmation modal, and splash screen; uncompiled until `build_runner` completes. |
| **Navigation & RBAC Route Guards** | **Implemented and functional** | `flutter_app/lib/router/route_paths.dart`, `flutter_app/lib/router/app_router.dart` | `GoRouter` + `ShellRoute` + pure `evaluateRouteRedirect()` separates employee (`/home`..`/settings`) vs supplier (`/supplier/*`) routes and enforces `RolePermissions.isModuleAllowed`. |
| **State Management (Riverpod Session & Scoped Streams)** | **Implemented and functional** | `flutter_app/lib/core/providers/app_providers.dart` | `SessionController` (`NotifierProvider`), `rolePermissionsProvider`, `suppliersStreamProvider`, `materialsStreamProvider`, `storageLocationsStreamProvider`, `auditEventsStreamProvider`, `pendingOutboxCountProvider`. |
| **Authentication & Demo Role Switcher** | **Mock implementation** | `flutter_app/lib/data/repositories/mock_repositories.dart` (`MockAuthRepository`), `flutter_app/lib/core/widgets/role_switcher_sheet.dart` | Switches in-memory among 5 synthetic roles & active supplier tenants (`SUP-01`..`SUP-04`). `UsersTable` in `stage1_tables.dart` is seeded but never queried by `MockAuthRepository`. |
| **RBAC Domain Permissions & Security Guards** | **Implemented and functional** | `flutter_app/lib/core/constants/app_roles.dart`, `flutter_app/lib/domain/rules/materialiq_rules.dart` (`RoleSecurityGuard`), `flutter_app/lib/core/errors/app_exception.dart` | Enforces role barriers (`UnauthorizedRoleException`, `SupplierScopeViolationException`) inside domain & repository calls, not only UI visibility. |
| **Drift SQLite Database (Stage 1 Master, Outbox & Audit)** | **Partially implemented** | `flutter_app/lib/database/app_database.dart`, `flutter_app/lib/database/tables/stage1_tables.dart`, `flutter_app/lib/database/daos/stage1_daos.dart`, `flutter_app/lib/data/seed/synthetic_seed_data.dart` | 6 Stage 1 tables + 2 DAOs + `PRAGMA foreign_keys = ON` + transactional `enqueueOperation` idempotency written; missing `app_database.g.dart` & `stage1_daos.g.dart`; Stages 2–4 tables missing. |
| **Master Data & Audit Repositories** | **Partially implemented** | `flutter_app/lib/domain/repositories/repositories.dart`, `flutter_app/lib/data/repositories/mock_repositories.dart` (`DriftMasterDataRepository`, `DriftAuditRepository`) | Supplier scoping (`scopedSupplierId`) & internal storage/audit blocking implemented cleanly; `DriftAuditRepository.recordAuditEvent` lacks an actor RBAC check. |
| **Offline Sync Outbox & Remote Cloud Gateway** | **Mock implementation** | `flutter_app/lib/database/daos/stage1_daos.dart` (`SyncOutboxDao`), `flutter_app/lib/services/remote/remote_sync_gateway.dart` (`MockRemoteSyncGateway`) | Outbox queue/retry/conflict DAO exists, `MockRemoteSyncGateway` returns `acceptedOfflineMock`; no background retry runner or live remote gateway exists. |
| **SAP / ERP Integration Boundary** | **Not implemented** | `flutter_app/lib/services/remote/` (absent) | No `SapIntegrationGateway` or mock SAP connector exists in `/flutter_app/`. Only ERP-style model fields (`poNumber`, `materialCode`, `Supplier.code`) and generic `RemoteSyncGateway` exist. |
| **Operations Home & Supplier Portal Home** | **Partially implemented** | `flutter_app/lib/features/common/presentation/phase1_foundation_screen.dart` | Displays live Stage 1 Drift master-data counts & permission matrix; lacks operational KPIs (pending arrivals, QC queue, delays, pending putaway). |
| **Secondary & Portal Screens (`/more`, `/materials`, `/suppliers`, `/packing`, `/reports`, `/notifications`, `/settings`, `/supplier/*`)** | **UI only** | `flutter_app/lib/features/common/presentation/phase1_foundation_screen.dart`, `flutter_app/lib/router/app_router.dart` | Placeholder views listing target stages plus a role-filtered directory on `/more`; no interactive lists, search/filters, detail sheets, or forms. |
| **Purchase Orders & Packing Acknowledgement** | **Not implemented** | `flutter_app/lib/domain/models/domain_models.dart` (`PurchaseOrder` class only) | No `PackingInstruction` model, no Drift tables, no repository, no UI screens. |
| **Supplier Dispatch & Validation** | **Partially implemented** | `flutter_app/lib/domain/rules/materialiq_rules.dart` (`validateSupplierDispatchForm`) | Pure validation logic implemented; no Drift persistence, no `ShipmentRepository` implementation, no dispatch form UI. |
| **Shipments, Checkpoints & Dock Arrival** | **Partially implemented** | `flutter_app/lib/domain/models/domain_models.dart`, `materialiq_rules.dart` (`canTransitionShipmentStage`), `repositories.dart` (`ShipmentRepository`) | Stage graph & abstract interface exist; zero Drift tables, zero repository implementation, `/shipments` is a placeholder. |
| **Barcode / QR Scanning (Camera + Manual)** | **Partially implemented** | `stage1_tables.dart` (`MaterialsTable.qrIdentifier`), `repositories.dart` (`lookupByQrCode`) | Data identifier & lookup contract only; `pubspec.yaml` lacks `mobile_scanner` / `permission_handler`, `/scan` has no camera viewfinder or manual lookup UI. |
| **Quality Inspection Workflow & Validation** | **Partially implemented** | `domain_models.dart`, `materialiq_rules.dart` (`validateInspectionSubmission`), `repositories.dart` (`InspectionRepository`) | Validation rules & models exist; no Drift tables, no repository implementation, `/inspections` is a placeholder. |
| **Quarantine Segregation & Rejected Stock Isolation** | **Partially implemented** | `materialiq_rules.dart` (`computeInventoryAllocations`), `mock_repositories.dart` (`MockWarehouseRepository`) | Enforces rejected stock never enters `available` inventory; backed only by in-memory `MockWarehouseRepository`, no Drift table or Quarantine UI. |
| **Warehouse Putaway & Append-Only Stock Ledger** | **Mock implementation** | `materialiq_rules.dart` (`validateWarehousePutaway`, `StockMovementLedgerGuard`), `mock_repositories.dart` (`MockWarehouseRepository`) | Putaway & duplicate `eventId` guards work in memory (`Stream.value(...)` non-reactive); no Drift `InventoryLotsTable` / `StockMovementsTable`, `/warehouse` is a placeholder. |
| **Document Attachments & Reporting Exports** | **Not implemented** | None in `/flutter_app/` | No attachment model/table, file picker, or reports/charts UI. |
| **Automated Unit & Database Tests** | **Partially implemented** | `flutter_app/test/domain_rules_test.dart`, `flutter_app/test/stage1_database_and_security_test.dart` | 12 tests written across pure rules, Drift DAOs, supplier scoping, and mock putaway; **0 tests executed** (no Flutter/Dart SDK in environment). |

---

### 2.2 Detailed Technical Findings (Audit Items 1–9)

1. **Implemented Screens (`lib/features/`)**:
   - `SplashScreen` (`lib/features/auth/presentation/splash_screen.dart`): Branded `#101C2C` entry screen navigating to `/home` or `/supplier`.
   - `Phase1FoundationScreen` (`lib/features/common/presentation/phase1_foundation_screen.dart`): Reused across all 17 `ShellRoute` paths inside `lib/router/app_router.dart`; shows live Drift master-data counts on `isHomeDashboard: true` and filtered secondary links on `isMoreDirectory: true`. All operational modules (`/shipments`, `/scan`, `/inspections`, `/warehouse`, `/materials`, `/suppliers`, `/packing`, `/reports`, `/notifications`, `/settings`, `/supplier/*`) are currently placeholders.
2. **Drift / SQLite Implementation (`lib/database/`)**:
   - Stage 1 of 4 tables defined in `lib/database/tables/stage1_tables.dart`: `UsersTable`, `SuppliersTable`, `MaterialsTable`, `WarehouseLocationsTable`, `SyncOutboxTable`, `AuditEventsTable`.
   - Foreign keys: `MaterialsTable.supplierId -> SuppliersTable.id`, `MaterialsTable.defaultLocationId -> WarehouseLocationsTable.id`, enforced via `PRAGMA foreign_keys = ON` in `AppDatabase.migration.beforeOpen` (`lib/database/app_database.dart`).
   - Unique constraints: `employeeCode`, `SuppliersTable.code`, `materialCode`, `qrIdentifier`, `WarehouseLocationsTable.code`, `AuditEventsTable.eventId`, and primary key `SyncOutboxTable.eventId`.
   - Idempotency: `SyncOutboxDao.enqueueOperation` (`lib/database/daos/stage1_daos.dart`) wraps an existence lookup + insert in a transaction so duplicate `eventId` entries return `false`.
   - **Missing Stage 2–4 tables**: `PurchaseOrders`, `PackingInstructions`, `Shipments`, `ShipmentCheckpoints`, `InspectionRecords`, `InspectionChecklistItems`, `QuarantineRecords`, `InventoryLots`, `StockMovements`, `Attachments`.
   - **Observation**: `MasterDataDao.watchStorageLocations()` returns all active rows (`staging`, `storage`, `quarantine`); Stage 4 putaway selectors must filter `zoneType == WarehouseZoneType.storage` alongside `validateWarehousePutaway`.
3. **Repositories & Services (`lib/domain/repositories/`, `lib/data/`, `lib/services/`)**:
   - Concrete implementations exist only for `AuthRepository` (`MockAuthRepository`), `MasterDataRepository` (`DriftMasterDataRepository`), `AuditRepository` (`DriftAuditRepository`), and `WarehouseRepository` (`MockWarehouseRepository`).
   - `ShipmentRepository` and `InspectionRepository` are unimplemented interfaces.
   - `MockWarehouseRepository` uses non-reactive `Stream.value(...)` and reads locations from `SyntheticSeedData.warehouseLocations` instead of `AppDatabase`. Its `StockMovementLedgerGuard` is in-memory and resets on app restart until Stage 4 adds SQLite `UNIQUE(event_id)` on `StockMovementsTable`.
   - `DriftAuditRepository.recordAuditEvent(AuditEvent)` lacks an actor parameter/RBAC check.
4. **Navigation & State Management**:
   - `GoRouter` (`^14.6.2`) in `lib/router/app_router.dart` refreshes via `_SessionRefreshNotifier` listening to `sessionControllerProvider`.
   - `AppShell` (`lib/core/widgets/app_shell.dart`) switches between mobile bottom `NavigationBar` (`< 900px`) and `#101C2C` sidebar rail (`>= 900px`) with 5 employee tabs / 5 supplier tabs.
   - `RoleSwitcherSheet` updates Riverpod `sessionControllerProvider`, triggering immediate router redirects and re-subscription of scoped stream providers.
5. **Barcode Scanning Functionality**:
   - No `mobile_scanner` or camera permissions exist in `pubspec.yaml`.
   - `MaterialsTable.qrIdentifier` and `ShipmentRepository.lookupByQrCode` exist as schema/interface contracts only.
6. **Mock SAP Integration Boundaries**:
   - **No SAP-specific gateway exists yet** in `/flutter_app/`.
   - The only external integration boundary is `RemoteSyncGateway` / `MockRemoteSyncGateway` (`lib/services/remote/remote_sync_gateway.dart`) paired with `SyncOutboxTable` (`lib/database/tables/stage1_tables.dart`).
   - Dedicated SAP boundary adapters (`SapIntegrationGateway` for inbound PO/Material master pull and outbound Goods Receipt / Inspection / Putaway confirmation payloads) must be introduced in Stage 2 alongside `RemoteSyncGateway`.
7. **Existing Tests**:
   - `test/domain_rules_test.dart`: Covers all 5 roles, `RoleSecurityGuard`, `evaluateRouteRedirect`, 11-stage transitions, `validateSupplierDispatchForm`, `validateInspectionSubmission`, `computeInventoryAllocations`, `StockMovementLedgerGuard`, and `validateWarehousePutaway`.
   - `test/stage1_database_and_security_test.dart`: Covers in-memory Drift seeding, supplier isolation by `supplierId`, repository RBAC exceptions for suppliers, `SyncOutboxDao` duplicate `eventId` rejection, and `MockWarehouseRepository` putaway + quarantine isolation + duplicate event replay blocking.
   - **Execution Status**: **0 tests executed** in this container (no Flutter/Dart SDK available).
8. **Compilation, Runner & Dependency Issues**:
   - **Critical Blocker 1**: Missing `lib/database/app_database.g.dart` and `lib/database/daos/stage1_daos.g.dart` (`part` files required by Drift). Must be generated via `dart run build_runner build --delete-conflicting-outputs`.
   - **Critical Blocker 2**: Missing `android/` and `ios/` platform runner directories in `/flutter_app/` (must run `flutter create . --platforms=android,ios` before `flutter build apk`).
   - **Critical Blocker 3**: No Flutter/Dart SDK in current AI Studio environment (`flutter analyze` and `flutter test` unrun).
   - **Dependency Additions Required for Month 1 MVP**: `mobile_scanner` + `permission_handler` (camera QR/barcode scanning) and `file_picker` / `image_picker` (if inspection/POD attachments are included in Week 4).
   - **Test Runner Dependency**: `NativeDatabase.memory()` in `stage1_database_and_security_test.dart` requires host `libsqlite3` when running `flutter test` on desktop/CI.

---

## 3. Target MVP Architecture & Integration Boundaries

```
┌────────────────────────────────────────────────────────────────────────────┐
│                        Flutter Presentation Layer                          │
│  SplashScreen · AppShell (Mobile Nav / Tablet Rail) · RoleSwitcherSheet    │
│  Employee: Home · Shipments · QR Scanner (Camera+Manual) · QC · Warehouse  │
│  Supplier: Portal Home · Assigned POs · Packing Ack · Dispatch · Transit   │
└───────────────────────────────┬────────────────────────────────────────────┘
                                │ Riverpod Providers & GoRouter RBAC Guards
┌───────────────────────────────▼────────────────────────────────────────────┐
│                          Domain & Security Layer                           │
│  RoleSecurityGuard · Shipment Stage Graph · Dispatch & QC Validation       │
│  computeInventoryAllocations · validateWarehousePutaway · Ledger Guards    │
└───────┬───────────────────────┬───────────────────────────────┬────────────┘
        │                       │                               │
┌───────▼───────────┐   ┌───────▼───────────────┐   ┌───────────▼────────────┐
│ Drift Local Store │   │ Remote Cloud Boundary │   │ SAP / ERP Boundary     │
│ (System of Record)│   │ (Isolated for Later)  │   │ (Isolated for Later)   │
│                   │   │                       │   │                        │
│ Stage 1..4 Tables │   │ RemoteSyncGateway     │   │ SapIntegrationGateway  │
│ SyncOutboxTable   │   │ └─ MockRemoteSync...  │   │ └─ MockSapGateway      │
│ (eventId PK)      │   │ (Future: Firebase)    │   │ (Future: OData/REST)   │
└───────────────────┘   └───────────────────────┘   └────────────────────────┘
```

---

## 4. Prioritized 1-Month MVP Roadmap (1 Developer, Android-First)

### Week 1 — Bring-Up, Stage 2 Drift Schema & Isolated SAP/Sync Boundaries
> [!NOTE]
> Exit criterion: App compiles cleanly, all Stage 1 + Stage 2 tests pass on a real Flutter SDK, and a debug Android APK launches on an emulator/device.

- **Day 1 — Flutter SDK Bring-Up & Stage 1 Baseline**:
  - Run `flutter create . --platforms=android,ios`, `flutter pub get`, `dart run build_runner build --delete-conflicting-outputs`, `flutter analyze`, and `flutter test`.
  - Remove any boilerplate `test/widget_test.dart` generated by `flutter create` and verify baseline Android debug APK build (`flutter build apk --debug`).
- **Days 2–3 — Stage 2 Drift Tables & DAOs**:
  - Implement `PurchaseOrdersTable`, `PackingInstructionsTable`, `ShipmentsTable`, and `ShipmentCheckpointsTable` (with `eventId` unique keys, FKs to `SuppliersTable` & `MaterialsTable`, and `version`/`syncStatus` metadata).
  - Add `PackingInstruction` domain model + `InboundLogisticsDao` with strict `scopedSupplierId` query filtering.
- **Days 4–5 — `DriftShipmentRepository` & Mock SAP Integration Boundary**:
  - Implement `DriftShipmentRepository` (`watchShipments`, `getShipmentById`, `lookupByQrCode`, `acknowledgePacking`, `submitSupplierDispatch`, `recordDockArrival`, `reportTransitDelay`) with transactional `SyncOutboxDao` + `AuditEventsTable` writes and `RoleSecurityGuard` checks.
  - Create `SapIntegrationGateway` + `MockSapIntegrationGateway` in `lib/services/sap/` defining clean interfaces for `fetchOpenPurchaseOrders` and `postGoodsReceiptPayload` without coupling domain/UI to SAP schemas.
  - Add `DriftAuditRepository.recordAuditEvent` actor verification and unit tests for Stage 2 repository operations and supplier scoping.

### Week 2 — Supplier Dispatch, Dock Arrival & Camera QR/Barcode Scanner
- **Days 6–7 — Supplier Portal Workflows**:
  - Build Supplier Portal Home (scoped PO/dispatch KPIs), Assigned POs list, Packing Instruction acknowledgement modal (`ConfirmationDialog`), and Supplier Dispatch form (`validateSupplierDispatchForm`) writing atomically to Drift.
  - Build Supplier Shipments & Transit Delay reporting view scoped strictly to `actor.supplierId`.
- **Days 8–9 — Employee Shipments & Dock Arrival Intake**:
  - Build Employee Shipments list (search, stage filter, delayed filter) and Shipment Detail with 11-stage checkpoint timeline.
  - Implement Dock Arrival intake modal (`dockBay`, `podNote`, `RolePermissions.canRecordArrival` guard) transitioning `Dispatched`/`In Transit` -> `Arrived` -> `Inspection Pending` and spawning the pending QC task.
- **Day 10 — Phone Camera QR Scanner + Manual Fallback**:
  - Add `mobile_scanner` and `permission_handler` to `pubspec.yaml` and configure `CAMERA` permission + Android minSdk requirements in `android/app/`.
  - Build `QrScannerScreen` (`/scan`) featuring live camera viewfinder (pause/torch controls, permission-denied recovery) plus manual QR/shipment/material code entry and quick-route actions (Dock Arrival, Open QC, Assign Putaway) backed by `DriftShipmentRepository.lookupByQrCode`.

### Week 3 — Mandatory Quality Inspection, Quarantine Isolation & Warehouse Putaway
- **Days 11–12 — Stage 3 & Stage 4 Drift Schema**:
  - Implement `InspectionRecordsTable`, `InspectionChecklistItemsTable`, `QuarantineRecordsTable`, `InventoryLotsTable`, `StockMovementsTable` (`eventId` `UNIQUE` constraint for persistent duplicate prevention), and `AttachmentsTable`.
  - Implement `DriftInspectionRepository` and `DriftWarehouseRepository` (replacing in-memory `MockWarehouseRepository`) wired directly to reactive Drift streams and `WarehouseLocationsTable`.
- **Days 13–14 — Mandatory QC Inspection & Quarantine Segregation**:
  - Build Incoming Quality Inspection Queue & Inspection Form (`/inspections`) enforcing `validateInspectionSubmission`, packaging condition, mandatory checklist items, and Accepted / Partially Accepted / Rejected split quantity math.
  - Wire `computeInventoryAllocations` into SQLite transactions so accepted quantities create `pendingPutaway` lots and rejected quantities create isolated `QuarantineRecord`s (never entering `available` inventory).
- **Day 15 — Warehouse Putaway Slotting & Audit History**:
  - Build Warehouse screen (`/warehouse`) with 3 tabs: `Pending Putaway`, `Available Storage`, and `Quarantine Isolation` (enforcing `canViewInternalWarehouse` / `canViewInternalQuarantine`), plus bin-slotting workflow (`validateWarehousePutaway` + `ConfirmationDialog`).
  - Build immutable Audit Trail viewer for internal roles.

### Week 4 — Secondary Modules, Offline Sync Runner, Android Release QA & iOS Verification
- **Days 16–17 — Master Data, Notifications & Operational Reports**:
  - Build Material Registry (`/materials`), Supplier Directory (`/suppliers`), Packing Standards (`/packing`), Operational Alerts (`/notifications`), and Analytics Reports (`/reports` computed from live Drift tables).
  - Build Settings & Offline Outbox Inspector (`/settings`) displaying queued `SyncOutboxTable` items, simulated `MockRemoteSyncGateway` / `MockSapIntegrationGateway` status, and synthetic demo reset.
- **Day 18 — Outbox Sync Coordinator & Retry Handling**:
  - Implement `OutboxSyncCoordinator` processing queued Drift operations against `MockRemoteSyncGateway` and `MockSapIntegrationGateway`, handling transient retries, conflict states, and duplicate-event idempotency.
- **Days 19–20 — End-to-End Integration Testing, Android APK Release & iOS Prep**:
  - Write and run full end-to-end integration tests in `test/` covering: *Packing Ack → Supplier Dispatch → Dock Arrival → Camera/Manual QR Lookup → Partial QC Acceptance → Quarantine Isolation → Warehouse Putaway → Audit History*, plus cross-tenant supplier negative tests.
  - Validate `flutter build apk --release` on physical Android hardware (camera permissions, offline airplane-mode persistence, cold restart survival).
  - Document and verify iOS runner setup (`ios/Runner/Info.plist` `NSCameraUsageDescription`, `pod install`) on macOS before handover.

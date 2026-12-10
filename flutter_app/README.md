# MATERIALIQ (Flutter Migration — Phase 1 Foundation)

Industrial Material Traceability, Verification, and Warehouse Management System.  
Tagline: **Track. Verify. Receive. Store.**

## Phase 1 Scope (Stage 1 of 4)
- **Feature-first layered architecture**: `core`, `domain`, `database`, `data`, `services`, `router`, and `features`.
- **Industrial UI Theme & Shared Components**: `#101C2C` primary navy, `#F4F6F9` surfaces, semantic Emerald/Amber/Crimson/Blue badges, `AppShell`, `StatusBadge`, `ConfirmationDialog`, and `RoleSwitcherSheet`.
- **GoRouter Navigation & RBAC Guards**: Role-scoped routing across all 5 roles (`Administrator`, `Warehouse Operator`, `Quality Inspector`, `Procurement Officer`, `Supplier`) with strict supplier isolation.
- **Repository & Domain Security**: `RoleSecurityGuard` and supplier `supplierId` filtering enforced directly in domain rules and repository/DAO queries.
- **Drift SQLite Foundation (Stage 1 of 4)**: `UsersTable`, `SuppliersTable`, `MaterialsTable`, `WarehouseLocationsTable`, `SyncOutboxTable`, and `AuditEventsTable` with foreign keys (`PRAGMA foreign_keys = ON`), unique constraints, and transactional `eventId` outbox idempotency.
- **Offline / Synthetic Prototype Boundaries**: Uses **synthetic seed data exclusively** (`lib/data/seed/synthetic_seed_data.dart`), simulated local role switching, and an isolated `MockRemoteSyncGateway`. **Firebase is not connected or provisioned.**
- **Unit Tests**: Domain rules, RBAC isolation, stage transitions, dispatch validation, mandatory QC checks, partial acceptance, quarantine segregation, duplicate ledger prevention, and warehouse putaway validation.

---

## Prerequisites
- **Flutter**: `>= 3.29.0`
- **Dart**: `>= 3.7.0 < 4.0.0`
- **Android Build Tools**: Android SDK / JDK 17+ (for APK builds)
- **Desktop SQLite (for `flutter test`)**: Host `libsqlite3` available on macOS/Linux/Windows for `NativeDatabase.memory()` tests.

---

## Setup & Verification Instructions

> **Note**: `lib/database/app_database.g.dart` and `lib/database/daos/stage1_daos.g.dart` are intentionally **not** checked in or hand-written; generate them using `build_runner`. Also, if `android/` or `ios/` platform runner directories are not yet present in the exported folder, generate them first with `flutter create`.

### 1. Generate Platform Runners (if needed) & Fetch Dependencies
```bash
cd flutter_app
flutter create . --platforms=android,ios
flutter pub get
```
*(Existing `lib/main.dart` and `pubspec.yaml` are preserved; if `flutter create` generates a boilerplate `test/widget_test.dart`, remove it before running `flutter test`.)*

### 2. Generate Drift Database & DAO Code (`build_runner`)
```bash
dart run build_runner build --delete-conflicting-outputs
```
This generates:
- `lib/database/app_database.g.dart`
- `lib/database/daos/stage1_daos.g.dart`

### 3. Run Static Analysis
```bash
flutter analyze
```

### 4. Run Unit & Database Security Tests
```bash
flutter test
```
To run specific suites:
```bash
flutter test test/domain_rules_test.dart
flutter test test/stage1_database_and_security_test.dart
```

### 5. Build for Android
Debug APK:
```bash
flutter build apk --debug
```
Release APK:
```bash
flutter build apk --release
```
App Bundle (Play / Enterprise distribution):
```bash
flutter build appbundle --release
```

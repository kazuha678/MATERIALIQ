// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsersTableTable extends UsersTable
    with TableInfo<$UsersTableTable, UserRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _employeeCodeMeta = const VerificationMeta(
    'employeeCode',
  );
  @override
  late final GeneratedColumn<String> employeeCode = GeneratedColumn<String>(
    'employee_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _facilityIdMeta = const VerificationMeta(
    'facilityId',
  );
  @override
  late final GeneratedColumn<String> facilityId = GeneratedColumn<String>(
    'facility_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _facilityNameMeta = const VerificationMeta(
    'facilityName',
  );
  @override
  late final GeneratedColumn<String> facilityName = GeneratedColumn<String>(
    'facility_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    employeeCode,
    name,
    role,
    title,
    facilityId,
    facilityName,
    supplierId,
    isActive,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('employee_code')) {
      context.handle(
        _employeeCodeMeta,
        employeeCode.isAcceptableOrUnknown(
          data['employee_code']!,
          _employeeCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_employeeCodeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('facility_id')) {
      context.handle(
        _facilityIdMeta,
        facilityId.isAcceptableOrUnknown(data['facility_id']!, _facilityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_facilityIdMeta);
    }
    if (data.containsKey('facility_name')) {
      context.handle(
        _facilityNameMeta,
        facilityName.isAcceptableOrUnknown(
          data['facility_name']!,
          _facilityNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_facilityNameMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      employeeCode:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}employee_code'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      role:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}role'],
          )!,
      title:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}title'],
          )!,
      facilityId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}facility_id'],
          )!,
      facilityName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}facility_name'],
          )!,
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplier_id'],
      ),
      isActive:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_active'],
          )!,
      updatedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}updated_at'],
          )!,
    );
  }

  @override
  $UsersTableTable createAlias(String alias) {
    return $UsersTableTable(attachedDatabase, alias);
  }
}

class UserRow extends DataClass implements Insertable<UserRow> {
  final String id;
  final String employeeCode;
  final String name;
  final String role;
  final String title;
  final String facilityId;
  final String facilityName;
  final String? supplierId;
  final bool isActive;
  final DateTime updatedAt;
  const UserRow({
    required this.id,
    required this.employeeCode,
    required this.name,
    required this.role,
    required this.title,
    required this.facilityId,
    required this.facilityName,
    this.supplierId,
    required this.isActive,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['employee_code'] = Variable<String>(employeeCode);
    map['name'] = Variable<String>(name);
    map['role'] = Variable<String>(role);
    map['title'] = Variable<String>(title);
    map['facility_id'] = Variable<String>(facilityId);
    map['facility_name'] = Variable<String>(facilityName);
    if (!nullToAbsent || supplierId != null) {
      map['supplier_id'] = Variable<String>(supplierId);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UsersTableCompanion toCompanion(bool nullToAbsent) {
    return UsersTableCompanion(
      id: Value(id),
      employeeCode: Value(employeeCode),
      name: Value(name),
      role: Value(role),
      title: Value(title),
      facilityId: Value(facilityId),
      facilityName: Value(facilityName),
      supplierId:
          supplierId == null && nullToAbsent
              ? const Value.absent()
              : Value(supplierId),
      isActive: Value(isActive),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserRow(
      id: serializer.fromJson<String>(json['id']),
      employeeCode: serializer.fromJson<String>(json['employeeCode']),
      name: serializer.fromJson<String>(json['name']),
      role: serializer.fromJson<String>(json['role']),
      title: serializer.fromJson<String>(json['title']),
      facilityId: serializer.fromJson<String>(json['facilityId']),
      facilityName: serializer.fromJson<String>(json['facilityName']),
      supplierId: serializer.fromJson<String?>(json['supplierId']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'employeeCode': serializer.toJson<String>(employeeCode),
      'name': serializer.toJson<String>(name),
      'role': serializer.toJson<String>(role),
      'title': serializer.toJson<String>(title),
      'facilityId': serializer.toJson<String>(facilityId),
      'facilityName': serializer.toJson<String>(facilityName),
      'supplierId': serializer.toJson<String?>(supplierId),
      'isActive': serializer.toJson<bool>(isActive),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserRow copyWith({
    String? id,
    String? employeeCode,
    String? name,
    String? role,
    String? title,
    String? facilityId,
    String? facilityName,
    Value<String?> supplierId = const Value.absent(),
    bool? isActive,
    DateTime? updatedAt,
  }) => UserRow(
    id: id ?? this.id,
    employeeCode: employeeCode ?? this.employeeCode,
    name: name ?? this.name,
    role: role ?? this.role,
    title: title ?? this.title,
    facilityId: facilityId ?? this.facilityId,
    facilityName: facilityName ?? this.facilityName,
    supplierId: supplierId.present ? supplierId.value : this.supplierId,
    isActive: isActive ?? this.isActive,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserRow copyWithCompanion(UsersTableCompanion data) {
    return UserRow(
      id: data.id.present ? data.id.value : this.id,
      employeeCode:
          data.employeeCode.present
              ? data.employeeCode.value
              : this.employeeCode,
      name: data.name.present ? data.name.value : this.name,
      role: data.role.present ? data.role.value : this.role,
      title: data.title.present ? data.title.value : this.title,
      facilityId:
          data.facilityId.present ? data.facilityId.value : this.facilityId,
      facilityName:
          data.facilityName.present
              ? data.facilityName.value
              : this.facilityName,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserRow(')
          ..write('id: $id, ')
          ..write('employeeCode: $employeeCode, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('title: $title, ')
          ..write('facilityId: $facilityId, ')
          ..write('facilityName: $facilityName, ')
          ..write('supplierId: $supplierId, ')
          ..write('isActive: $isActive, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    employeeCode,
    name,
    role,
    title,
    facilityId,
    facilityName,
    supplierId,
    isActive,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserRow &&
          other.id == this.id &&
          other.employeeCode == this.employeeCode &&
          other.name == this.name &&
          other.role == this.role &&
          other.title == this.title &&
          other.facilityId == this.facilityId &&
          other.facilityName == this.facilityName &&
          other.supplierId == this.supplierId &&
          other.isActive == this.isActive &&
          other.updatedAt == this.updatedAt);
}

class UsersTableCompanion extends UpdateCompanion<UserRow> {
  final Value<String> id;
  final Value<String> employeeCode;
  final Value<String> name;
  final Value<String> role;
  final Value<String> title;
  final Value<String> facilityId;
  final Value<String> facilityName;
  final Value<String?> supplierId;
  final Value<bool> isActive;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UsersTableCompanion({
    this.id = const Value.absent(),
    this.employeeCode = const Value.absent(),
    this.name = const Value.absent(),
    this.role = const Value.absent(),
    this.title = const Value.absent(),
    this.facilityId = const Value.absent(),
    this.facilityName = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.isActive = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersTableCompanion.insert({
    required String id,
    required String employeeCode,
    required String name,
    required String role,
    required String title,
    required String facilityId,
    required String facilityName,
    this.supplierId = const Value.absent(),
    this.isActive = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       employeeCode = Value(employeeCode),
       name = Value(name),
       role = Value(role),
       title = Value(title),
       facilityId = Value(facilityId),
       facilityName = Value(facilityName),
       updatedAt = Value(updatedAt);
  static Insertable<UserRow> custom({
    Expression<String>? id,
    Expression<String>? employeeCode,
    Expression<String>? name,
    Expression<String>? role,
    Expression<String>? title,
    Expression<String>? facilityId,
    Expression<String>? facilityName,
    Expression<String>? supplierId,
    Expression<bool>? isActive,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (employeeCode != null) 'employee_code': employeeCode,
      if (name != null) 'name': name,
      if (role != null) 'role': role,
      if (title != null) 'title': title,
      if (facilityId != null) 'facility_id': facilityId,
      if (facilityName != null) 'facility_name': facilityName,
      if (supplierId != null) 'supplier_id': supplierId,
      if (isActive != null) 'is_active': isActive,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersTableCompanion copyWith({
    Value<String>? id,
    Value<String>? employeeCode,
    Value<String>? name,
    Value<String>? role,
    Value<String>? title,
    Value<String>? facilityId,
    Value<String>? facilityName,
    Value<String?>? supplierId,
    Value<bool>? isActive,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UsersTableCompanion(
      id: id ?? this.id,
      employeeCode: employeeCode ?? this.employeeCode,
      name: name ?? this.name,
      role: role ?? this.role,
      title: title ?? this.title,
      facilityId: facilityId ?? this.facilityId,
      facilityName: facilityName ?? this.facilityName,
      supplierId: supplierId ?? this.supplierId,
      isActive: isActive ?? this.isActive,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (employeeCode.present) {
      map['employee_code'] = Variable<String>(employeeCode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (facilityId.present) {
      map['facility_id'] = Variable<String>(facilityId.value);
    }
    if (facilityName.present) {
      map['facility_name'] = Variable<String>(facilityName.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersTableCompanion(')
          ..write('id: $id, ')
          ..write('employeeCode: $employeeCode, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('title: $title, ')
          ..write('facilityId: $facilityId, ')
          ..write('facilityName: $facilityName, ')
          ..write('supplierId: $supplierId, ')
          ..write('isActive: $isActive, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SuppliersTableTable extends SuppliersTable
    with TableInfo<$SuppliersTableTable, SupplierRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SuppliersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _companyNameMeta = const VerificationMeta(
    'companyName',
  );
  @override
  late final GeneratedColumn<String> companyName = GeneratedColumn<String>(
    'company_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contactNameMeta = const VerificationMeta(
    'contactName',
  );
  @override
  late final GeneratedColumn<String> contactName = GeneratedColumn<String>(
    'contact_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contactEmailMeta = const VerificationMeta(
    'contactEmail',
  );
  @override
  late final GeneratedColumn<String> contactEmail = GeneratedColumn<String>(
    'contact_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contactPhoneMeta = const VerificationMeta(
    'contactPhone',
  );
  @override
  late final GeneratedColumn<String> contactPhone = GeneratedColumn<String>(
    'contact_phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
    'city',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoriesJsonMeta = const VerificationMeta(
    'categoriesJson',
  );
  @override
  late final GeneratedColumn<String> categoriesJson = GeneratedColumn<String>(
    'categories_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _onTimeRatePercentMeta = const VerificationMeta(
    'onTimeRatePercent',
  );
  @override
  late final GeneratedColumn<double> onTimeRatePercent =
      GeneratedColumn<double>(
        'on_time_rate_percent',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _qualityAcceptancePercentMeta =
      const VerificationMeta('qualityAcceptancePercent');
  @override
  late final GeneratedColumn<double> qualityAcceptancePercent =
      GeneratedColumn<double>(
        'quality_acceptance_percent',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _totalDeliveriesMeta = const VerificationMeta(
    'totalDeliveries',
  );
  @override
  late final GeneratedColumn<int> totalDeliveries = GeneratedColumn<int>(
    'total_deliveries',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    companyName,
    contactName,
    contactEmail,
    contactPhone,
    city,
    state,
    categoriesJson,
    isActive,
    onTimeRatePercent,
    qualityAcceptancePercent,
    totalDeliveries,
    version,
    updatedAt,
    syncStatus,
    lastSyncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'suppliers_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SupplierRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('company_name')) {
      context.handle(
        _companyNameMeta,
        companyName.isAcceptableOrUnknown(
          data['company_name']!,
          _companyNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_companyNameMeta);
    }
    if (data.containsKey('contact_name')) {
      context.handle(
        _contactNameMeta,
        contactName.isAcceptableOrUnknown(
          data['contact_name']!,
          _contactNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contactNameMeta);
    }
    if (data.containsKey('contact_email')) {
      context.handle(
        _contactEmailMeta,
        contactEmail.isAcceptableOrUnknown(
          data['contact_email']!,
          _contactEmailMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contactEmailMeta);
    }
    if (data.containsKey('contact_phone')) {
      context.handle(
        _contactPhoneMeta,
        contactPhone.isAcceptableOrUnknown(
          data['contact_phone']!,
          _contactPhoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contactPhoneMeta);
    }
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    } else if (isInserting) {
      context.missing(_cityMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('categories_json')) {
      context.handle(
        _categoriesJsonMeta,
        categoriesJson.isAcceptableOrUnknown(
          data['categories_json']!,
          _categoriesJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoriesJsonMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('on_time_rate_percent')) {
      context.handle(
        _onTimeRatePercentMeta,
        onTimeRatePercent.isAcceptableOrUnknown(
          data['on_time_rate_percent']!,
          _onTimeRatePercentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_onTimeRatePercentMeta);
    }
    if (data.containsKey('quality_acceptance_percent')) {
      context.handle(
        _qualityAcceptancePercentMeta,
        qualityAcceptancePercent.isAcceptableOrUnknown(
          data['quality_acceptance_percent']!,
          _qualityAcceptancePercentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_qualityAcceptancePercentMeta);
    }
    if (data.containsKey('total_deliveries')) {
      context.handle(
        _totalDeliveriesMeta,
        totalDeliveries.isAcceptableOrUnknown(
          data['total_deliveries']!,
          _totalDeliveriesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalDeliveriesMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SupplierRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SupplierRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      code:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}code'],
          )!,
      companyName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}company_name'],
          )!,
      contactName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}contact_name'],
          )!,
      contactEmail:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}contact_email'],
          )!,
      contactPhone:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}contact_phone'],
          )!,
      city:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}city'],
          )!,
      state:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}state'],
          )!,
      categoriesJson:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}categories_json'],
          )!,
      isActive:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_active'],
          )!,
      onTimeRatePercent:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}on_time_rate_percent'],
          )!,
      qualityAcceptancePercent:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}quality_acceptance_percent'],
          )!,
      totalDeliveries:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}total_deliveries'],
          )!,
      version:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}version'],
          )!,
      updatedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}updated_at'],
          )!,
      syncStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_status'],
          )!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
      ),
    );
  }

  @override
  $SuppliersTableTable createAlias(String alias) {
    return $SuppliersTableTable(attachedDatabase, alias);
  }
}

class SupplierRow extends DataClass implements Insertable<SupplierRow> {
  final String id;
  final String code;
  final String companyName;
  final String contactName;
  final String contactEmail;
  final String contactPhone;
  final String city;
  final String state;
  final String categoriesJson;
  final bool isActive;
  final double onTimeRatePercent;
  final double qualityAcceptancePercent;
  final int totalDeliveries;
  final int version;
  final DateTime updatedAt;
  final String syncStatus;
  final DateTime? lastSyncedAt;
  const SupplierRow({
    required this.id,
    required this.code,
    required this.companyName,
    required this.contactName,
    required this.contactEmail,
    required this.contactPhone,
    required this.city,
    required this.state,
    required this.categoriesJson,
    required this.isActive,
    required this.onTimeRatePercent,
    required this.qualityAcceptancePercent,
    required this.totalDeliveries,
    required this.version,
    required this.updatedAt,
    required this.syncStatus,
    this.lastSyncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['code'] = Variable<String>(code);
    map['company_name'] = Variable<String>(companyName);
    map['contact_name'] = Variable<String>(contactName);
    map['contact_email'] = Variable<String>(contactEmail);
    map['contact_phone'] = Variable<String>(contactPhone);
    map['city'] = Variable<String>(city);
    map['state'] = Variable<String>(state);
    map['categories_json'] = Variable<String>(categoriesJson);
    map['is_active'] = Variable<bool>(isActive);
    map['on_time_rate_percent'] = Variable<double>(onTimeRatePercent);
    map['quality_acceptance_percent'] = Variable<double>(
      qualityAcceptancePercent,
    );
    map['total_deliveries'] = Variable<int>(totalDeliveries);
    map['version'] = Variable<int>(version);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  SuppliersTableCompanion toCompanion(bool nullToAbsent) {
    return SuppliersTableCompanion(
      id: Value(id),
      code: Value(code),
      companyName: Value(companyName),
      contactName: Value(contactName),
      contactEmail: Value(contactEmail),
      contactPhone: Value(contactPhone),
      city: Value(city),
      state: Value(state),
      categoriesJson: Value(categoriesJson),
      isActive: Value(isActive),
      onTimeRatePercent: Value(onTimeRatePercent),
      qualityAcceptancePercent: Value(qualityAcceptancePercent),
      totalDeliveries: Value(totalDeliveries),
      version: Value(version),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      lastSyncedAt:
          lastSyncedAt == null && nullToAbsent
              ? const Value.absent()
              : Value(lastSyncedAt),
    );
  }

  factory SupplierRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SupplierRow(
      id: serializer.fromJson<String>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      companyName: serializer.fromJson<String>(json['companyName']),
      contactName: serializer.fromJson<String>(json['contactName']),
      contactEmail: serializer.fromJson<String>(json['contactEmail']),
      contactPhone: serializer.fromJson<String>(json['contactPhone']),
      city: serializer.fromJson<String>(json['city']),
      state: serializer.fromJson<String>(json['state']),
      categoriesJson: serializer.fromJson<String>(json['categoriesJson']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      onTimeRatePercent: serializer.fromJson<double>(json['onTimeRatePercent']),
      qualityAcceptancePercent: serializer.fromJson<double>(
        json['qualityAcceptancePercent'],
      ),
      totalDeliveries: serializer.fromJson<int>(json['totalDeliveries']),
      version: serializer.fromJson<int>(json['version']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'code': serializer.toJson<String>(code),
      'companyName': serializer.toJson<String>(companyName),
      'contactName': serializer.toJson<String>(contactName),
      'contactEmail': serializer.toJson<String>(contactEmail),
      'contactPhone': serializer.toJson<String>(contactPhone),
      'city': serializer.toJson<String>(city),
      'state': serializer.toJson<String>(state),
      'categoriesJson': serializer.toJson<String>(categoriesJson),
      'isActive': serializer.toJson<bool>(isActive),
      'onTimeRatePercent': serializer.toJson<double>(onTimeRatePercent),
      'qualityAcceptancePercent': serializer.toJson<double>(
        qualityAcceptancePercent,
      ),
      'totalDeliveries': serializer.toJson<int>(totalDeliveries),
      'version': serializer.toJson<int>(version),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  SupplierRow copyWith({
    String? id,
    String? code,
    String? companyName,
    String? contactName,
    String? contactEmail,
    String? contactPhone,
    String? city,
    String? state,
    String? categoriesJson,
    bool? isActive,
    double? onTimeRatePercent,
    double? qualityAcceptancePercent,
    int? totalDeliveries,
    int? version,
    DateTime? updatedAt,
    String? syncStatus,
    Value<DateTime?> lastSyncedAt = const Value.absent(),
  }) => SupplierRow(
    id: id ?? this.id,
    code: code ?? this.code,
    companyName: companyName ?? this.companyName,
    contactName: contactName ?? this.contactName,
    contactEmail: contactEmail ?? this.contactEmail,
    contactPhone: contactPhone ?? this.contactPhone,
    city: city ?? this.city,
    state: state ?? this.state,
    categoriesJson: categoriesJson ?? this.categoriesJson,
    isActive: isActive ?? this.isActive,
    onTimeRatePercent: onTimeRatePercent ?? this.onTimeRatePercent,
    qualityAcceptancePercent:
        qualityAcceptancePercent ?? this.qualityAcceptancePercent,
    totalDeliveries: totalDeliveries ?? this.totalDeliveries,
    version: version ?? this.version,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
  );
  SupplierRow copyWithCompanion(SuppliersTableCompanion data) {
    return SupplierRow(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      companyName:
          data.companyName.present ? data.companyName.value : this.companyName,
      contactName:
          data.contactName.present ? data.contactName.value : this.contactName,
      contactEmail:
          data.contactEmail.present
              ? data.contactEmail.value
              : this.contactEmail,
      contactPhone:
          data.contactPhone.present
              ? data.contactPhone.value
              : this.contactPhone,
      city: data.city.present ? data.city.value : this.city,
      state: data.state.present ? data.state.value : this.state,
      categoriesJson:
          data.categoriesJson.present
              ? data.categoriesJson.value
              : this.categoriesJson,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      onTimeRatePercent:
          data.onTimeRatePercent.present
              ? data.onTimeRatePercent.value
              : this.onTimeRatePercent,
      qualityAcceptancePercent:
          data.qualityAcceptancePercent.present
              ? data.qualityAcceptancePercent.value
              : this.qualityAcceptancePercent,
      totalDeliveries:
          data.totalDeliveries.present
              ? data.totalDeliveries.value
              : this.totalDeliveries,
      version: data.version.present ? data.version.value : this.version,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      lastSyncedAt:
          data.lastSyncedAt.present
              ? data.lastSyncedAt.value
              : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SupplierRow(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('companyName: $companyName, ')
          ..write('contactName: $contactName, ')
          ..write('contactEmail: $contactEmail, ')
          ..write('contactPhone: $contactPhone, ')
          ..write('city: $city, ')
          ..write('state: $state, ')
          ..write('categoriesJson: $categoriesJson, ')
          ..write('isActive: $isActive, ')
          ..write('onTimeRatePercent: $onTimeRatePercent, ')
          ..write('qualityAcceptancePercent: $qualityAcceptancePercent, ')
          ..write('totalDeliveries: $totalDeliveries, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    code,
    companyName,
    contactName,
    contactEmail,
    contactPhone,
    city,
    state,
    categoriesJson,
    isActive,
    onTimeRatePercent,
    qualityAcceptancePercent,
    totalDeliveries,
    version,
    updatedAt,
    syncStatus,
    lastSyncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SupplierRow &&
          other.id == this.id &&
          other.code == this.code &&
          other.companyName == this.companyName &&
          other.contactName == this.contactName &&
          other.contactEmail == this.contactEmail &&
          other.contactPhone == this.contactPhone &&
          other.city == this.city &&
          other.state == this.state &&
          other.categoriesJson == this.categoriesJson &&
          other.isActive == this.isActive &&
          other.onTimeRatePercent == this.onTimeRatePercent &&
          other.qualityAcceptancePercent == this.qualityAcceptancePercent &&
          other.totalDeliveries == this.totalDeliveries &&
          other.version == this.version &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class SuppliersTableCompanion extends UpdateCompanion<SupplierRow> {
  final Value<String> id;
  final Value<String> code;
  final Value<String> companyName;
  final Value<String> contactName;
  final Value<String> contactEmail;
  final Value<String> contactPhone;
  final Value<String> city;
  final Value<String> state;
  final Value<String> categoriesJson;
  final Value<bool> isActive;
  final Value<double> onTimeRatePercent;
  final Value<double> qualityAcceptancePercent;
  final Value<int> totalDeliveries;
  final Value<int> version;
  final Value<DateTime> updatedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const SuppliersTableCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.companyName = const Value.absent(),
    this.contactName = const Value.absent(),
    this.contactEmail = const Value.absent(),
    this.contactPhone = const Value.absent(),
    this.city = const Value.absent(),
    this.state = const Value.absent(),
    this.categoriesJson = const Value.absent(),
    this.isActive = const Value.absent(),
    this.onTimeRatePercent = const Value.absent(),
    this.qualityAcceptancePercent = const Value.absent(),
    this.totalDeliveries = const Value.absent(),
    this.version = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SuppliersTableCompanion.insert({
    required String id,
    required String code,
    required String companyName,
    required String contactName,
    required String contactEmail,
    required String contactPhone,
    required String city,
    required String state,
    required String categoriesJson,
    this.isActive = const Value.absent(),
    required double onTimeRatePercent,
    required double qualityAcceptancePercent,
    required int totalDeliveries,
    this.version = const Value.absent(),
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       code = Value(code),
       companyName = Value(companyName),
       contactName = Value(contactName),
       contactEmail = Value(contactEmail),
       contactPhone = Value(contactPhone),
       city = Value(city),
       state = Value(state),
       categoriesJson = Value(categoriesJson),
       onTimeRatePercent = Value(onTimeRatePercent),
       qualityAcceptancePercent = Value(qualityAcceptancePercent),
       totalDeliveries = Value(totalDeliveries),
       updatedAt = Value(updatedAt);
  static Insertable<SupplierRow> custom({
    Expression<String>? id,
    Expression<String>? code,
    Expression<String>? companyName,
    Expression<String>? contactName,
    Expression<String>? contactEmail,
    Expression<String>? contactPhone,
    Expression<String>? city,
    Expression<String>? state,
    Expression<String>? categoriesJson,
    Expression<bool>? isActive,
    Expression<double>? onTimeRatePercent,
    Expression<double>? qualityAcceptancePercent,
    Expression<int>? totalDeliveries,
    Expression<int>? version,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (companyName != null) 'company_name': companyName,
      if (contactName != null) 'contact_name': contactName,
      if (contactEmail != null) 'contact_email': contactEmail,
      if (contactPhone != null) 'contact_phone': contactPhone,
      if (city != null) 'city': city,
      if (state != null) 'state': state,
      if (categoriesJson != null) 'categories_json': categoriesJson,
      if (isActive != null) 'is_active': isActive,
      if (onTimeRatePercent != null) 'on_time_rate_percent': onTimeRatePercent,
      if (qualityAcceptancePercent != null)
        'quality_acceptance_percent': qualityAcceptancePercent,
      if (totalDeliveries != null) 'total_deliveries': totalDeliveries,
      if (version != null) 'version': version,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SuppliersTableCompanion copyWith({
    Value<String>? id,
    Value<String>? code,
    Value<String>? companyName,
    Value<String>? contactName,
    Value<String>? contactEmail,
    Value<String>? contactPhone,
    Value<String>? city,
    Value<String>? state,
    Value<String>? categoriesJson,
    Value<bool>? isActive,
    Value<double>? onTimeRatePercent,
    Value<double>? qualityAcceptancePercent,
    Value<int>? totalDeliveries,
    Value<int>? version,
    Value<DateTime>? updatedAt,
    Value<String>? syncStatus,
    Value<DateTime?>? lastSyncedAt,
    Value<int>? rowid,
  }) {
    return SuppliersTableCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      companyName: companyName ?? this.companyName,
      contactName: contactName ?? this.contactName,
      contactEmail: contactEmail ?? this.contactEmail,
      contactPhone: contactPhone ?? this.contactPhone,
      city: city ?? this.city,
      state: state ?? this.state,
      categoriesJson: categoriesJson ?? this.categoriesJson,
      isActive: isActive ?? this.isActive,
      onTimeRatePercent: onTimeRatePercent ?? this.onTimeRatePercent,
      qualityAcceptancePercent:
          qualityAcceptancePercent ?? this.qualityAcceptancePercent,
      totalDeliveries: totalDeliveries ?? this.totalDeliveries,
      version: version ?? this.version,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (companyName.present) {
      map['company_name'] = Variable<String>(companyName.value);
    }
    if (contactName.present) {
      map['contact_name'] = Variable<String>(contactName.value);
    }
    if (contactEmail.present) {
      map['contact_email'] = Variable<String>(contactEmail.value);
    }
    if (contactPhone.present) {
      map['contact_phone'] = Variable<String>(contactPhone.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (categoriesJson.present) {
      map['categories_json'] = Variable<String>(categoriesJson.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (onTimeRatePercent.present) {
      map['on_time_rate_percent'] = Variable<double>(onTimeRatePercent.value);
    }
    if (qualityAcceptancePercent.present) {
      map['quality_acceptance_percent'] = Variable<double>(
        qualityAcceptancePercent.value,
      );
    }
    if (totalDeliveries.present) {
      map['total_deliveries'] = Variable<int>(totalDeliveries.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SuppliersTableCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('companyName: $companyName, ')
          ..write('contactName: $contactName, ')
          ..write('contactEmail: $contactEmail, ')
          ..write('contactPhone: $contactPhone, ')
          ..write('city: $city, ')
          ..write('state: $state, ')
          ..write('categoriesJson: $categoriesJson, ')
          ..write('isActive: $isActive, ')
          ..write('onTimeRatePercent: $onTimeRatePercent, ')
          ..write('qualityAcceptancePercent: $qualityAcceptancePercent, ')
          ..write('totalDeliveries: $totalDeliveries, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WarehouseLocationsTableTable extends WarehouseLocationsTable
    with TableInfo<$WarehouseLocationsTableTable, WarehouseLocationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WarehouseLocationsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _facilityIdMeta = const VerificationMeta(
    'facilityId',
  );
  @override
  late final GeneratedColumn<String> facilityId = GeneratedColumn<String>(
    'facility_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _zoneTypeMeta = const VerificationMeta(
    'zoneType',
  );
  @override
  late final GeneratedColumn<String> zoneType = GeneratedColumn<String>(
    'zone_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _capacityUnitsMeta = const VerificationMeta(
    'capacityUnits',
  );
  @override
  late final GeneratedColumn<int> capacityUnits = GeneratedColumn<int>(
    'capacity_units',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    facilityId,
    code,
    zoneType,
    isActive,
    capacityUnits,
    updatedAt,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'warehouse_locations_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<WarehouseLocationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('facility_id')) {
      context.handle(
        _facilityIdMeta,
        facilityId.isAcceptableOrUnknown(data['facility_id']!, _facilityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_facilityIdMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('zone_type')) {
      context.handle(
        _zoneTypeMeta,
        zoneType.isAcceptableOrUnknown(data['zone_type']!, _zoneTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_zoneTypeMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('capacity_units')) {
      context.handle(
        _capacityUnitsMeta,
        capacityUnits.isAcceptableOrUnknown(
          data['capacity_units']!,
          _capacityUnitsMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WarehouseLocationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WarehouseLocationRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      facilityId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}facility_id'],
          )!,
      code:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}code'],
          )!,
      zoneType:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}zone_type'],
          )!,
      isActive:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_active'],
          )!,
      capacityUnits: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}capacity_units'],
      ),
      updatedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}updated_at'],
          )!,
      syncStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_status'],
          )!,
    );
  }

  @override
  $WarehouseLocationsTableTable createAlias(String alias) {
    return $WarehouseLocationsTableTable(attachedDatabase, alias);
  }
}

class WarehouseLocationRow extends DataClass
    implements Insertable<WarehouseLocationRow> {
  final String id;
  final String facilityId;
  final String code;
  final String zoneType;
  final bool isActive;
  final int? capacityUnits;
  final DateTime updatedAt;
  final String syncStatus;
  const WarehouseLocationRow({
    required this.id,
    required this.facilityId,
    required this.code,
    required this.zoneType,
    required this.isActive,
    this.capacityUnits,
    required this.updatedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['facility_id'] = Variable<String>(facilityId);
    map['code'] = Variable<String>(code);
    map['zone_type'] = Variable<String>(zoneType);
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || capacityUnits != null) {
      map['capacity_units'] = Variable<int>(capacityUnits);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  WarehouseLocationsTableCompanion toCompanion(bool nullToAbsent) {
    return WarehouseLocationsTableCompanion(
      id: Value(id),
      facilityId: Value(facilityId),
      code: Value(code),
      zoneType: Value(zoneType),
      isActive: Value(isActive),
      capacityUnits:
          capacityUnits == null && nullToAbsent
              ? const Value.absent()
              : Value(capacityUnits),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory WarehouseLocationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WarehouseLocationRow(
      id: serializer.fromJson<String>(json['id']),
      facilityId: serializer.fromJson<String>(json['facilityId']),
      code: serializer.fromJson<String>(json['code']),
      zoneType: serializer.fromJson<String>(json['zoneType']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      capacityUnits: serializer.fromJson<int?>(json['capacityUnits']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'facilityId': serializer.toJson<String>(facilityId),
      'code': serializer.toJson<String>(code),
      'zoneType': serializer.toJson<String>(zoneType),
      'isActive': serializer.toJson<bool>(isActive),
      'capacityUnits': serializer.toJson<int?>(capacityUnits),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  WarehouseLocationRow copyWith({
    String? id,
    String? facilityId,
    String? code,
    String? zoneType,
    bool? isActive,
    Value<int?> capacityUnits = const Value.absent(),
    DateTime? updatedAt,
    String? syncStatus,
  }) => WarehouseLocationRow(
    id: id ?? this.id,
    facilityId: facilityId ?? this.facilityId,
    code: code ?? this.code,
    zoneType: zoneType ?? this.zoneType,
    isActive: isActive ?? this.isActive,
    capacityUnits:
        capacityUnits.present ? capacityUnits.value : this.capacityUnits,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  WarehouseLocationRow copyWithCompanion(
    WarehouseLocationsTableCompanion data,
  ) {
    return WarehouseLocationRow(
      id: data.id.present ? data.id.value : this.id,
      facilityId:
          data.facilityId.present ? data.facilityId.value : this.facilityId,
      code: data.code.present ? data.code.value : this.code,
      zoneType: data.zoneType.present ? data.zoneType.value : this.zoneType,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      capacityUnits:
          data.capacityUnits.present
              ? data.capacityUnits.value
              : this.capacityUnits,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WarehouseLocationRow(')
          ..write('id: $id, ')
          ..write('facilityId: $facilityId, ')
          ..write('code: $code, ')
          ..write('zoneType: $zoneType, ')
          ..write('isActive: $isActive, ')
          ..write('capacityUnits: $capacityUnits, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    facilityId,
    code,
    zoneType,
    isActive,
    capacityUnits,
    updatedAt,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WarehouseLocationRow &&
          other.id == this.id &&
          other.facilityId == this.facilityId &&
          other.code == this.code &&
          other.zoneType == this.zoneType &&
          other.isActive == this.isActive &&
          other.capacityUnits == this.capacityUnits &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus);
}

class WarehouseLocationsTableCompanion
    extends UpdateCompanion<WarehouseLocationRow> {
  final Value<String> id;
  final Value<String> facilityId;
  final Value<String> code;
  final Value<String> zoneType;
  final Value<bool> isActive;
  final Value<int?> capacityUnits;
  final Value<DateTime> updatedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const WarehouseLocationsTableCompanion({
    this.id = const Value.absent(),
    this.facilityId = const Value.absent(),
    this.code = const Value.absent(),
    this.zoneType = const Value.absent(),
    this.isActive = const Value.absent(),
    this.capacityUnits = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WarehouseLocationsTableCompanion.insert({
    required String id,
    required String facilityId,
    required String code,
    required String zoneType,
    this.isActive = const Value.absent(),
    this.capacityUnits = const Value.absent(),
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       facilityId = Value(facilityId),
       code = Value(code),
       zoneType = Value(zoneType),
       updatedAt = Value(updatedAt);
  static Insertable<WarehouseLocationRow> custom({
    Expression<String>? id,
    Expression<String>? facilityId,
    Expression<String>? code,
    Expression<String>? zoneType,
    Expression<bool>? isActive,
    Expression<int>? capacityUnits,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (facilityId != null) 'facility_id': facilityId,
      if (code != null) 'code': code,
      if (zoneType != null) 'zone_type': zoneType,
      if (isActive != null) 'is_active': isActive,
      if (capacityUnits != null) 'capacity_units': capacityUnits,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WarehouseLocationsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? facilityId,
    Value<String>? code,
    Value<String>? zoneType,
    Value<bool>? isActive,
    Value<int?>? capacityUnits,
    Value<DateTime>? updatedAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return WarehouseLocationsTableCompanion(
      id: id ?? this.id,
      facilityId: facilityId ?? this.facilityId,
      code: code ?? this.code,
      zoneType: zoneType ?? this.zoneType,
      isActive: isActive ?? this.isActive,
      capacityUnits: capacityUnits ?? this.capacityUnits,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (facilityId.present) {
      map['facility_id'] = Variable<String>(facilityId.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (zoneType.present) {
      map['zone_type'] = Variable<String>(zoneType.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (capacityUnits.present) {
      map['capacity_units'] = Variable<int>(capacityUnits.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WarehouseLocationsTableCompanion(')
          ..write('id: $id, ')
          ..write('facilityId: $facilityId, ')
          ..write('code: $code, ')
          ..write('zoneType: $zoneType, ')
          ..write('isActive: $isActive, ')
          ..write('capacityUnits: $capacityUnits, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MaterialsTableTable extends MaterialsTable
    with TableInfo<$MaterialsTableTable, MaterialRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MaterialsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _materialCodeMeta = const VerificationMeta(
    'materialCode',
  );
  @override
  late final GeneratedColumn<String> materialCode = GeneratedColumn<String>(
    'material_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _specificationsMeta = const VerificationMeta(
    'specifications',
  );
  @override
  late final GeneratedColumn<String> specifications = GeneratedColumn<String>(
    'specifications',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitOfMeasurementMeta = const VerificationMeta(
    'unitOfMeasurement',
  );
  @override
  late final GeneratedColumn<String> unitOfMeasurement =
      GeneratedColumn<String>(
        'unit_of_measurement',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers_table (id)',
    ),
  );
  static const VerificationMeta _expectedQuantityMeta = const VerificationMeta(
    'expectedQuantity',
  );
  @override
  late final GeneratedColumn<int> expectedQuantity = GeneratedColumn<int>(
    'expected_quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qrIdentifierMeta = const VerificationMeta(
    'qrIdentifier',
  );
  @override
  late final GeneratedColumn<String> qrIdentifier = GeneratedColumn<String>(
    'qr_identifier',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _packingInstructionIdMeta =
      const VerificationMeta('packingInstructionId');
  @override
  late final GeneratedColumn<String> packingInstructionId =
      GeneratedColumn<String>(
        'packing_instruction_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _defaultLocationIdMeta = const VerificationMeta(
    'defaultLocationId',
  );
  @override
  late final GeneratedColumn<String> defaultLocationId =
      GeneratedColumn<String>(
        'default_location_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES warehouse_locations_table (id)',
        ),
      );
  static const VerificationMeta _facilityIdMeta = const VerificationMeta(
    'facilityId',
  );
  @override
  late final GeneratedColumn<String> facilityId = GeneratedColumn<String>(
    'facility_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    materialCode,
    name,
    category,
    description,
    specifications,
    unitOfMeasurement,
    supplierId,
    expectedQuantity,
    qrIdentifier,
    packingInstructionId,
    defaultLocationId,
    facilityId,
    version,
    updatedAt,
    syncStatus,
    lastSyncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'materials_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MaterialRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('material_code')) {
      context.handle(
        _materialCodeMeta,
        materialCode.isAcceptableOrUnknown(
          data['material_code']!,
          _materialCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_materialCodeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('specifications')) {
      context.handle(
        _specificationsMeta,
        specifications.isAcceptableOrUnknown(
          data['specifications']!,
          _specificationsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_specificationsMeta);
    }
    if (data.containsKey('unit_of_measurement')) {
      context.handle(
        _unitOfMeasurementMeta,
        unitOfMeasurement.isAcceptableOrUnknown(
          data['unit_of_measurement']!,
          _unitOfMeasurementMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitOfMeasurementMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('expected_quantity')) {
      context.handle(
        _expectedQuantityMeta,
        expectedQuantity.isAcceptableOrUnknown(
          data['expected_quantity']!,
          _expectedQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedQuantityMeta);
    }
    if (data.containsKey('qr_identifier')) {
      context.handle(
        _qrIdentifierMeta,
        qrIdentifier.isAcceptableOrUnknown(
          data['qr_identifier']!,
          _qrIdentifierMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_qrIdentifierMeta);
    }
    if (data.containsKey('packing_instruction_id')) {
      context.handle(
        _packingInstructionIdMeta,
        packingInstructionId.isAcceptableOrUnknown(
          data['packing_instruction_id']!,
          _packingInstructionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packingInstructionIdMeta);
    }
    if (data.containsKey('default_location_id')) {
      context.handle(
        _defaultLocationIdMeta,
        defaultLocationId.isAcceptableOrUnknown(
          data['default_location_id']!,
          _defaultLocationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_defaultLocationIdMeta);
    }
    if (data.containsKey('facility_id')) {
      context.handle(
        _facilityIdMeta,
        facilityId.isAcceptableOrUnknown(data['facility_id']!, _facilityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_facilityIdMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MaterialRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MaterialRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      materialCode:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}material_code'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      category:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}category'],
          )!,
      description:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}description'],
          )!,
      specifications:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}specifications'],
          )!,
      unitOfMeasurement:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}unit_of_measurement'],
          )!,
      supplierId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}supplier_id'],
          )!,
      expectedQuantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}expected_quantity'],
          )!,
      qrIdentifier:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}qr_identifier'],
          )!,
      packingInstructionId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}packing_instruction_id'],
          )!,
      defaultLocationId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}default_location_id'],
          )!,
      facilityId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}facility_id'],
          )!,
      version:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}version'],
          )!,
      updatedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}updated_at'],
          )!,
      syncStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_status'],
          )!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
      ),
    );
  }

  @override
  $MaterialsTableTable createAlias(String alias) {
    return $MaterialsTableTable(attachedDatabase, alias);
  }
}

class MaterialRow extends DataClass implements Insertable<MaterialRow> {
  final String id;
  final String materialCode;
  final String name;
  final String category;
  final String description;
  final String specifications;
  final String unitOfMeasurement;
  final String supplierId;
  final int expectedQuantity;
  final String qrIdentifier;
  final String packingInstructionId;
  final String defaultLocationId;
  final String facilityId;
  final int version;
  final DateTime updatedAt;
  final String syncStatus;
  final DateTime? lastSyncedAt;
  const MaterialRow({
    required this.id,
    required this.materialCode,
    required this.name,
    required this.category,
    required this.description,
    required this.specifications,
    required this.unitOfMeasurement,
    required this.supplierId,
    required this.expectedQuantity,
    required this.qrIdentifier,
    required this.packingInstructionId,
    required this.defaultLocationId,
    required this.facilityId,
    required this.version,
    required this.updatedAt,
    required this.syncStatus,
    this.lastSyncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['material_code'] = Variable<String>(materialCode);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['description'] = Variable<String>(description);
    map['specifications'] = Variable<String>(specifications);
    map['unit_of_measurement'] = Variable<String>(unitOfMeasurement);
    map['supplier_id'] = Variable<String>(supplierId);
    map['expected_quantity'] = Variable<int>(expectedQuantity);
    map['qr_identifier'] = Variable<String>(qrIdentifier);
    map['packing_instruction_id'] = Variable<String>(packingInstructionId);
    map['default_location_id'] = Variable<String>(defaultLocationId);
    map['facility_id'] = Variable<String>(facilityId);
    map['version'] = Variable<int>(version);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  MaterialsTableCompanion toCompanion(bool nullToAbsent) {
    return MaterialsTableCompanion(
      id: Value(id),
      materialCode: Value(materialCode),
      name: Value(name),
      category: Value(category),
      description: Value(description),
      specifications: Value(specifications),
      unitOfMeasurement: Value(unitOfMeasurement),
      supplierId: Value(supplierId),
      expectedQuantity: Value(expectedQuantity),
      qrIdentifier: Value(qrIdentifier),
      packingInstructionId: Value(packingInstructionId),
      defaultLocationId: Value(defaultLocationId),
      facilityId: Value(facilityId),
      version: Value(version),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      lastSyncedAt:
          lastSyncedAt == null && nullToAbsent
              ? const Value.absent()
              : Value(lastSyncedAt),
    );
  }

  factory MaterialRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MaterialRow(
      id: serializer.fromJson<String>(json['id']),
      materialCode: serializer.fromJson<String>(json['materialCode']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      description: serializer.fromJson<String>(json['description']),
      specifications: serializer.fromJson<String>(json['specifications']),
      unitOfMeasurement: serializer.fromJson<String>(json['unitOfMeasurement']),
      supplierId: serializer.fromJson<String>(json['supplierId']),
      expectedQuantity: serializer.fromJson<int>(json['expectedQuantity']),
      qrIdentifier: serializer.fromJson<String>(json['qrIdentifier']),
      packingInstructionId: serializer.fromJson<String>(
        json['packingInstructionId'],
      ),
      defaultLocationId: serializer.fromJson<String>(json['defaultLocationId']),
      facilityId: serializer.fromJson<String>(json['facilityId']),
      version: serializer.fromJson<int>(json['version']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'materialCode': serializer.toJson<String>(materialCode),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'description': serializer.toJson<String>(description),
      'specifications': serializer.toJson<String>(specifications),
      'unitOfMeasurement': serializer.toJson<String>(unitOfMeasurement),
      'supplierId': serializer.toJson<String>(supplierId),
      'expectedQuantity': serializer.toJson<int>(expectedQuantity),
      'qrIdentifier': serializer.toJson<String>(qrIdentifier),
      'packingInstructionId': serializer.toJson<String>(packingInstructionId),
      'defaultLocationId': serializer.toJson<String>(defaultLocationId),
      'facilityId': serializer.toJson<String>(facilityId),
      'version': serializer.toJson<int>(version),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  MaterialRow copyWith({
    String? id,
    String? materialCode,
    String? name,
    String? category,
    String? description,
    String? specifications,
    String? unitOfMeasurement,
    String? supplierId,
    int? expectedQuantity,
    String? qrIdentifier,
    String? packingInstructionId,
    String? defaultLocationId,
    String? facilityId,
    int? version,
    DateTime? updatedAt,
    String? syncStatus,
    Value<DateTime?> lastSyncedAt = const Value.absent(),
  }) => MaterialRow(
    id: id ?? this.id,
    materialCode: materialCode ?? this.materialCode,
    name: name ?? this.name,
    category: category ?? this.category,
    description: description ?? this.description,
    specifications: specifications ?? this.specifications,
    unitOfMeasurement: unitOfMeasurement ?? this.unitOfMeasurement,
    supplierId: supplierId ?? this.supplierId,
    expectedQuantity: expectedQuantity ?? this.expectedQuantity,
    qrIdentifier: qrIdentifier ?? this.qrIdentifier,
    packingInstructionId: packingInstructionId ?? this.packingInstructionId,
    defaultLocationId: defaultLocationId ?? this.defaultLocationId,
    facilityId: facilityId ?? this.facilityId,
    version: version ?? this.version,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
  );
  MaterialRow copyWithCompanion(MaterialsTableCompanion data) {
    return MaterialRow(
      id: data.id.present ? data.id.value : this.id,
      materialCode:
          data.materialCode.present
              ? data.materialCode.value
              : this.materialCode,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      description:
          data.description.present ? data.description.value : this.description,
      specifications:
          data.specifications.present
              ? data.specifications.value
              : this.specifications,
      unitOfMeasurement:
          data.unitOfMeasurement.present
              ? data.unitOfMeasurement.value
              : this.unitOfMeasurement,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      expectedQuantity:
          data.expectedQuantity.present
              ? data.expectedQuantity.value
              : this.expectedQuantity,
      qrIdentifier:
          data.qrIdentifier.present
              ? data.qrIdentifier.value
              : this.qrIdentifier,
      packingInstructionId:
          data.packingInstructionId.present
              ? data.packingInstructionId.value
              : this.packingInstructionId,
      defaultLocationId:
          data.defaultLocationId.present
              ? data.defaultLocationId.value
              : this.defaultLocationId,
      facilityId:
          data.facilityId.present ? data.facilityId.value : this.facilityId,
      version: data.version.present ? data.version.value : this.version,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      lastSyncedAt:
          data.lastSyncedAt.present
              ? data.lastSyncedAt.value
              : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MaterialRow(')
          ..write('id: $id, ')
          ..write('materialCode: $materialCode, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('specifications: $specifications, ')
          ..write('unitOfMeasurement: $unitOfMeasurement, ')
          ..write('supplierId: $supplierId, ')
          ..write('expectedQuantity: $expectedQuantity, ')
          ..write('qrIdentifier: $qrIdentifier, ')
          ..write('packingInstructionId: $packingInstructionId, ')
          ..write('defaultLocationId: $defaultLocationId, ')
          ..write('facilityId: $facilityId, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    materialCode,
    name,
    category,
    description,
    specifications,
    unitOfMeasurement,
    supplierId,
    expectedQuantity,
    qrIdentifier,
    packingInstructionId,
    defaultLocationId,
    facilityId,
    version,
    updatedAt,
    syncStatus,
    lastSyncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MaterialRow &&
          other.id == this.id &&
          other.materialCode == this.materialCode &&
          other.name == this.name &&
          other.category == this.category &&
          other.description == this.description &&
          other.specifications == this.specifications &&
          other.unitOfMeasurement == this.unitOfMeasurement &&
          other.supplierId == this.supplierId &&
          other.expectedQuantity == this.expectedQuantity &&
          other.qrIdentifier == this.qrIdentifier &&
          other.packingInstructionId == this.packingInstructionId &&
          other.defaultLocationId == this.defaultLocationId &&
          other.facilityId == this.facilityId &&
          other.version == this.version &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class MaterialsTableCompanion extends UpdateCompanion<MaterialRow> {
  final Value<String> id;
  final Value<String> materialCode;
  final Value<String> name;
  final Value<String> category;
  final Value<String> description;
  final Value<String> specifications;
  final Value<String> unitOfMeasurement;
  final Value<String> supplierId;
  final Value<int> expectedQuantity;
  final Value<String> qrIdentifier;
  final Value<String> packingInstructionId;
  final Value<String> defaultLocationId;
  final Value<String> facilityId;
  final Value<int> version;
  final Value<DateTime> updatedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const MaterialsTableCompanion({
    this.id = const Value.absent(),
    this.materialCode = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.description = const Value.absent(),
    this.specifications = const Value.absent(),
    this.unitOfMeasurement = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.expectedQuantity = const Value.absent(),
    this.qrIdentifier = const Value.absent(),
    this.packingInstructionId = const Value.absent(),
    this.defaultLocationId = const Value.absent(),
    this.facilityId = const Value.absent(),
    this.version = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MaterialsTableCompanion.insert({
    required String id,
    required String materialCode,
    required String name,
    required String category,
    required String description,
    required String specifications,
    required String unitOfMeasurement,
    required String supplierId,
    required int expectedQuantity,
    required String qrIdentifier,
    required String packingInstructionId,
    required String defaultLocationId,
    required String facilityId,
    this.version = const Value.absent(),
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       materialCode = Value(materialCode),
       name = Value(name),
       category = Value(category),
       description = Value(description),
       specifications = Value(specifications),
       unitOfMeasurement = Value(unitOfMeasurement),
       supplierId = Value(supplierId),
       expectedQuantity = Value(expectedQuantity),
       qrIdentifier = Value(qrIdentifier),
       packingInstructionId = Value(packingInstructionId),
       defaultLocationId = Value(defaultLocationId),
       facilityId = Value(facilityId),
       updatedAt = Value(updatedAt);
  static Insertable<MaterialRow> custom({
    Expression<String>? id,
    Expression<String>? materialCode,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? description,
    Expression<String>? specifications,
    Expression<String>? unitOfMeasurement,
    Expression<String>? supplierId,
    Expression<int>? expectedQuantity,
    Expression<String>? qrIdentifier,
    Expression<String>? packingInstructionId,
    Expression<String>? defaultLocationId,
    Expression<String>? facilityId,
    Expression<int>? version,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (materialCode != null) 'material_code': materialCode,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (description != null) 'description': description,
      if (specifications != null) 'specifications': specifications,
      if (unitOfMeasurement != null) 'unit_of_measurement': unitOfMeasurement,
      if (supplierId != null) 'supplier_id': supplierId,
      if (expectedQuantity != null) 'expected_quantity': expectedQuantity,
      if (qrIdentifier != null) 'qr_identifier': qrIdentifier,
      if (packingInstructionId != null)
        'packing_instruction_id': packingInstructionId,
      if (defaultLocationId != null) 'default_location_id': defaultLocationId,
      if (facilityId != null) 'facility_id': facilityId,
      if (version != null) 'version': version,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MaterialsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? materialCode,
    Value<String>? name,
    Value<String>? category,
    Value<String>? description,
    Value<String>? specifications,
    Value<String>? unitOfMeasurement,
    Value<String>? supplierId,
    Value<int>? expectedQuantity,
    Value<String>? qrIdentifier,
    Value<String>? packingInstructionId,
    Value<String>? defaultLocationId,
    Value<String>? facilityId,
    Value<int>? version,
    Value<DateTime>? updatedAt,
    Value<String>? syncStatus,
    Value<DateTime?>? lastSyncedAt,
    Value<int>? rowid,
  }) {
    return MaterialsTableCompanion(
      id: id ?? this.id,
      materialCode: materialCode ?? this.materialCode,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      specifications: specifications ?? this.specifications,
      unitOfMeasurement: unitOfMeasurement ?? this.unitOfMeasurement,
      supplierId: supplierId ?? this.supplierId,
      expectedQuantity: expectedQuantity ?? this.expectedQuantity,
      qrIdentifier: qrIdentifier ?? this.qrIdentifier,
      packingInstructionId: packingInstructionId ?? this.packingInstructionId,
      defaultLocationId: defaultLocationId ?? this.defaultLocationId,
      facilityId: facilityId ?? this.facilityId,
      version: version ?? this.version,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (materialCode.present) {
      map['material_code'] = Variable<String>(materialCode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (specifications.present) {
      map['specifications'] = Variable<String>(specifications.value);
    }
    if (unitOfMeasurement.present) {
      map['unit_of_measurement'] = Variable<String>(unitOfMeasurement.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (expectedQuantity.present) {
      map['expected_quantity'] = Variable<int>(expectedQuantity.value);
    }
    if (qrIdentifier.present) {
      map['qr_identifier'] = Variable<String>(qrIdentifier.value);
    }
    if (packingInstructionId.present) {
      map['packing_instruction_id'] = Variable<String>(
        packingInstructionId.value,
      );
    }
    if (defaultLocationId.present) {
      map['default_location_id'] = Variable<String>(defaultLocationId.value);
    }
    if (facilityId.present) {
      map['facility_id'] = Variable<String>(facilityId.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MaterialsTableCompanion(')
          ..write('id: $id, ')
          ..write('materialCode: $materialCode, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('specifications: $specifications, ')
          ..write('unitOfMeasurement: $unitOfMeasurement, ')
          ..write('supplierId: $supplierId, ')
          ..write('expectedQuantity: $expectedQuantity, ')
          ..write('qrIdentifier: $qrIdentifier, ')
          ..write('packingInstructionId: $packingInstructionId, ')
          ..write('defaultLocationId: $defaultLocationId, ')
          ..write('facilityId: $facilityId, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncOutboxTableTable extends SyncOutboxTable
    with TableInfo<$SyncOutboxTableTable, SyncOutboxRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncOutboxTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aggregateTypeMeta = const VerificationMeta(
    'aggregateType',
  );
  @override
  late final GeneratedColumn<String> aggregateType = GeneratedColumn<String>(
    'aggregate_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aggregateIdMeta = const VerificationMeta(
    'aggregateId',
  );
  @override
  late final GeneratedColumn<String> aggregateId = GeneratedColumn<String>(
    'aggregate_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationTypeMeta = const VerificationMeta(
    'operationType',
  );
  @override
  late final GeneratedColumn<String> operationType = GeneratedColumn<String>(
    'operation_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseVersionMeta = const VerificationMeta(
    'baseVersion',
  );
  @override
  late final GeneratedColumn<int> baseVersion = GeneratedColumn<int>(
    'base_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('queued'),
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nextAttemptAtMeta = const VerificationMeta(
    'nextAttemptAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextAttemptAt =
      GeneratedColumn<DateTime>(
        'next_attempt_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    eventId,
    aggregateType,
    aggregateId,
    operationType,
    payloadJson,
    baseVersion,
    status,
    retryCount,
    nextAttemptAt,
    lastError,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_outbox_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncOutboxRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('aggregate_type')) {
      context.handle(
        _aggregateTypeMeta,
        aggregateType.isAcceptableOrUnknown(
          data['aggregate_type']!,
          _aggregateTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_aggregateTypeMeta);
    }
    if (data.containsKey('aggregate_id')) {
      context.handle(
        _aggregateIdMeta,
        aggregateId.isAcceptableOrUnknown(
          data['aggregate_id']!,
          _aggregateIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_aggregateIdMeta);
    }
    if (data.containsKey('operation_type')) {
      context.handle(
        _operationTypeMeta,
        operationType.isAcceptableOrUnknown(
          data['operation_type']!,
          _operationTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_operationTypeMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('base_version')) {
      context.handle(
        _baseVersionMeta,
        baseVersion.isAcceptableOrUnknown(
          data['base_version']!,
          _baseVersionMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('next_attempt_at')) {
      context.handle(
        _nextAttemptAtMeta,
        nextAttemptAt.isAcceptableOrUnknown(
          data['next_attempt_at']!,
          _nextAttemptAtMeta,
        ),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {eventId};
  @override
  SyncOutboxRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncOutboxRow(
      eventId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}event_id'],
          )!,
      aggregateType:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}aggregate_type'],
          )!,
      aggregateId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}aggregate_id'],
          )!,
      operationType:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}operation_type'],
          )!,
      payloadJson:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}payload_json'],
          )!,
      baseVersion:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}base_version'],
          )!,
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}status'],
          )!,
      retryCount:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}retry_count'],
          )!,
      nextAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_attempt_at'],
      ),
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
    );
  }

  @override
  $SyncOutboxTableTable createAlias(String alias) {
    return $SyncOutboxTableTable(attachedDatabase, alias);
  }
}

class SyncOutboxRow extends DataClass implements Insertable<SyncOutboxRow> {
  final String eventId;
  final String aggregateType;
  final String aggregateId;
  final String operationType;
  final String payloadJson;
  final int baseVersion;
  final String status;
  final int retryCount;
  final DateTime? nextAttemptAt;
  final String? lastError;
  final DateTime createdAt;
  const SyncOutboxRow({
    required this.eventId,
    required this.aggregateType,
    required this.aggregateId,
    required this.operationType,
    required this.payloadJson,
    required this.baseVersion,
    required this.status,
    required this.retryCount,
    this.nextAttemptAt,
    this.lastError,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['event_id'] = Variable<String>(eventId);
    map['aggregate_type'] = Variable<String>(aggregateType);
    map['aggregate_id'] = Variable<String>(aggregateId);
    map['operation_type'] = Variable<String>(operationType);
    map['payload_json'] = Variable<String>(payloadJson);
    map['base_version'] = Variable<int>(baseVersion);
    map['status'] = Variable<String>(status);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || nextAttemptAt != null) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt);
    }
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SyncOutboxTableCompanion toCompanion(bool nullToAbsent) {
    return SyncOutboxTableCompanion(
      eventId: Value(eventId),
      aggregateType: Value(aggregateType),
      aggregateId: Value(aggregateId),
      operationType: Value(operationType),
      payloadJson: Value(payloadJson),
      baseVersion: Value(baseVersion),
      status: Value(status),
      retryCount: Value(retryCount),
      nextAttemptAt:
          nextAttemptAt == null && nullToAbsent
              ? const Value.absent()
              : Value(nextAttemptAt),
      lastError:
          lastError == null && nullToAbsent
              ? const Value.absent()
              : Value(lastError),
      createdAt: Value(createdAt),
    );
  }

  factory SyncOutboxRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncOutboxRow(
      eventId: serializer.fromJson<String>(json['eventId']),
      aggregateType: serializer.fromJson<String>(json['aggregateType']),
      aggregateId: serializer.fromJson<String>(json['aggregateId']),
      operationType: serializer.fromJson<String>(json['operationType']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      baseVersion: serializer.fromJson<int>(json['baseVersion']),
      status: serializer.fromJson<String>(json['status']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      nextAttemptAt: serializer.fromJson<DateTime?>(json['nextAttemptAt']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'eventId': serializer.toJson<String>(eventId),
      'aggregateType': serializer.toJson<String>(aggregateType),
      'aggregateId': serializer.toJson<String>(aggregateId),
      'operationType': serializer.toJson<String>(operationType),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'baseVersion': serializer.toJson<int>(baseVersion),
      'status': serializer.toJson<String>(status),
      'retryCount': serializer.toJson<int>(retryCount),
      'nextAttemptAt': serializer.toJson<DateTime?>(nextAttemptAt),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SyncOutboxRow copyWith({
    String? eventId,
    String? aggregateType,
    String? aggregateId,
    String? operationType,
    String? payloadJson,
    int? baseVersion,
    String? status,
    int? retryCount,
    Value<DateTime?> nextAttemptAt = const Value.absent(),
    Value<String?> lastError = const Value.absent(),
    DateTime? createdAt,
  }) => SyncOutboxRow(
    eventId: eventId ?? this.eventId,
    aggregateType: aggregateType ?? this.aggregateType,
    aggregateId: aggregateId ?? this.aggregateId,
    operationType: operationType ?? this.operationType,
    payloadJson: payloadJson ?? this.payloadJson,
    baseVersion: baseVersion ?? this.baseVersion,
    status: status ?? this.status,
    retryCount: retryCount ?? this.retryCount,
    nextAttemptAt:
        nextAttemptAt.present ? nextAttemptAt.value : this.nextAttemptAt,
    lastError: lastError.present ? lastError.value : this.lastError,
    createdAt: createdAt ?? this.createdAt,
  );
  SyncOutboxRow copyWithCompanion(SyncOutboxTableCompanion data) {
    return SyncOutboxRow(
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      aggregateType:
          data.aggregateType.present
              ? data.aggregateType.value
              : this.aggregateType,
      aggregateId:
          data.aggregateId.present ? data.aggregateId.value : this.aggregateId,
      operationType:
          data.operationType.present
              ? data.operationType.value
              : this.operationType,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      baseVersion:
          data.baseVersion.present ? data.baseVersion.value : this.baseVersion,
      status: data.status.present ? data.status.value : this.status,
      retryCount:
          data.retryCount.present ? data.retryCount.value : this.retryCount,
      nextAttemptAt:
          data.nextAttemptAt.present
              ? data.nextAttemptAt.value
              : this.nextAttemptAt,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxRow(')
          ..write('eventId: $eventId, ')
          ..write('aggregateType: $aggregateType, ')
          ..write('aggregateId: $aggregateId, ')
          ..write('operationType: $operationType, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('baseVersion: $baseVersion, ')
          ..write('status: $status, ')
          ..write('retryCount: $retryCount, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    eventId,
    aggregateType,
    aggregateId,
    operationType,
    payloadJson,
    baseVersion,
    status,
    retryCount,
    nextAttemptAt,
    lastError,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncOutboxRow &&
          other.eventId == this.eventId &&
          other.aggregateType == this.aggregateType &&
          other.aggregateId == this.aggregateId &&
          other.operationType == this.operationType &&
          other.payloadJson == this.payloadJson &&
          other.baseVersion == this.baseVersion &&
          other.status == this.status &&
          other.retryCount == this.retryCount &&
          other.nextAttemptAt == this.nextAttemptAt &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt);
}

class SyncOutboxTableCompanion extends UpdateCompanion<SyncOutboxRow> {
  final Value<String> eventId;
  final Value<String> aggregateType;
  final Value<String> aggregateId;
  final Value<String> operationType;
  final Value<String> payloadJson;
  final Value<int> baseVersion;
  final Value<String> status;
  final Value<int> retryCount;
  final Value<DateTime?> nextAttemptAt;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const SyncOutboxTableCompanion({
    this.eventId = const Value.absent(),
    this.aggregateType = const Value.absent(),
    this.aggregateId = const Value.absent(),
    this.operationType = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.baseVersion = const Value.absent(),
    this.status = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncOutboxTableCompanion.insert({
    required String eventId,
    required String aggregateType,
    required String aggregateId,
    required String operationType,
    required String payloadJson,
    this.baseVersion = const Value.absent(),
    this.status = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : eventId = Value(eventId),
       aggregateType = Value(aggregateType),
       aggregateId = Value(aggregateId),
       operationType = Value(operationType),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt);
  static Insertable<SyncOutboxRow> custom({
    Expression<String>? eventId,
    Expression<String>? aggregateType,
    Expression<String>? aggregateId,
    Expression<String>? operationType,
    Expression<String>? payloadJson,
    Expression<int>? baseVersion,
    Expression<String>? status,
    Expression<int>? retryCount,
    Expression<DateTime>? nextAttemptAt,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (eventId != null) 'event_id': eventId,
      if (aggregateType != null) 'aggregate_type': aggregateType,
      if (aggregateId != null) 'aggregate_id': aggregateId,
      if (operationType != null) 'operation_type': operationType,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (baseVersion != null) 'base_version': baseVersion,
      if (status != null) 'status': status,
      if (retryCount != null) 'retry_count': retryCount,
      if (nextAttemptAt != null) 'next_attempt_at': nextAttemptAt,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncOutboxTableCompanion copyWith({
    Value<String>? eventId,
    Value<String>? aggregateType,
    Value<String>? aggregateId,
    Value<String>? operationType,
    Value<String>? payloadJson,
    Value<int>? baseVersion,
    Value<String>? status,
    Value<int>? retryCount,
    Value<DateTime?>? nextAttemptAt,
    Value<String?>? lastError,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return SyncOutboxTableCompanion(
      eventId: eventId ?? this.eventId,
      aggregateType: aggregateType ?? this.aggregateType,
      aggregateId: aggregateId ?? this.aggregateId,
      operationType: operationType ?? this.operationType,
      payloadJson: payloadJson ?? this.payloadJson,
      baseVersion: baseVersion ?? this.baseVersion,
      status: status ?? this.status,
      retryCount: retryCount ?? this.retryCount,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (aggregateType.present) {
      map['aggregate_type'] = Variable<String>(aggregateType.value);
    }
    if (aggregateId.present) {
      map['aggregate_id'] = Variable<String>(aggregateId.value);
    }
    if (operationType.present) {
      map['operation_type'] = Variable<String>(operationType.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (baseVersion.present) {
      map['base_version'] = Variable<int>(baseVersion.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (nextAttemptAt.present) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxTableCompanion(')
          ..write('eventId: $eventId, ')
          ..write('aggregateType: $aggregateType, ')
          ..write('aggregateId: $aggregateId, ')
          ..write('operationType: $operationType, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('baseVersion: $baseVersion, ')
          ..write('status: $status, ')
          ..write('retryCount: $retryCount, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditEventsTableTable extends AuditEventsTable
    with TableInfo<$AuditEventsTableTable, AuditEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditEventsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actorUidMeta = const VerificationMeta(
    'actorUid',
  );
  @override
  late final GeneratedColumn<String> actorUid = GeneratedColumn<String>(
    'actor_uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actorNameMeta = const VerificationMeta(
    'actorName',
  );
  @override
  late final GeneratedColumn<String> actorName = GeneratedColumn<String>(
    'actor_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actorRoleMeta = const VerificationMeta(
    'actorRole',
  );
  @override
  late final GeneratedColumn<String> actorRole = GeneratedColumn<String>(
    'actor_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _facilityIdMeta = const VerificationMeta(
    'facilityId',
  );
  @override
  late final GeneratedColumn<String> facilityId = GeneratedColumn<String>(
    'facility_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityRefMeta = const VerificationMeta(
    'entityRef',
  );
  @override
  late final GeneratedColumn<String> entityRef = GeneratedColumn<String>(
    'entity_ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailsMeta = const VerificationMeta(
    'details',
  );
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
    'details',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_create'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    eventId,
    occurredAt,
    actorUid,
    actorName,
    actorRole,
    facilityId,
    supplierId,
    action,
    entityType,
    entityId,
    entityRef,
    details,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_events_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditEventRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    if (data.containsKey('actor_uid')) {
      context.handle(
        _actorUidMeta,
        actorUid.isAcceptableOrUnknown(data['actor_uid']!, _actorUidMeta),
      );
    } else if (isInserting) {
      context.missing(_actorUidMeta);
    }
    if (data.containsKey('actor_name')) {
      context.handle(
        _actorNameMeta,
        actorName.isAcceptableOrUnknown(data['actor_name']!, _actorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_actorNameMeta);
    }
    if (data.containsKey('actor_role')) {
      context.handle(
        _actorRoleMeta,
        actorRole.isAcceptableOrUnknown(data['actor_role']!, _actorRoleMeta),
      );
    } else if (isInserting) {
      context.missing(_actorRoleMeta);
    }
    if (data.containsKey('facility_id')) {
      context.handle(
        _facilityIdMeta,
        facilityId.isAcceptableOrUnknown(data['facility_id']!, _facilityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_facilityIdMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('entity_ref')) {
      context.handle(
        _entityRefMeta,
        entityRef.isAcceptableOrUnknown(data['entity_ref']!, _entityRefMeta),
      );
    } else if (isInserting) {
      context.missing(_entityRefMeta);
    }
    if (data.containsKey('details')) {
      context.handle(
        _detailsMeta,
        details.isAcceptableOrUnknown(data['details']!, _detailsMeta),
      );
    } else if (isInserting) {
      context.missing(_detailsMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditEventRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      eventId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}event_id'],
          )!,
      occurredAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}occurred_at'],
          )!,
      actorUid:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}actor_uid'],
          )!,
      actorName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}actor_name'],
          )!,
      actorRole:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}actor_role'],
          )!,
      facilityId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}facility_id'],
          )!,
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplier_id'],
      ),
      action:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}action'],
          )!,
      entityType:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}entity_type'],
          )!,
      entityId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}entity_id'],
          )!,
      entityRef:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}entity_ref'],
          )!,
      details:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}details'],
          )!,
      syncStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_status'],
          )!,
    );
  }

  @override
  $AuditEventsTableTable createAlias(String alias) {
    return $AuditEventsTableTable(attachedDatabase, alias);
  }
}

class AuditEventRow extends DataClass implements Insertable<AuditEventRow> {
  final String id;
  final String eventId;
  final DateTime occurredAt;
  final String actorUid;
  final String actorName;
  final String actorRole;
  final String facilityId;
  final String? supplierId;
  final String action;
  final String entityType;
  final String entityId;
  final String entityRef;
  final String details;
  final String syncStatus;
  const AuditEventRow({
    required this.id,
    required this.eventId,
    required this.occurredAt,
    required this.actorUid,
    required this.actorName,
    required this.actorRole,
    required this.facilityId,
    this.supplierId,
    required this.action,
    required this.entityType,
    required this.entityId,
    required this.entityRef,
    required this.details,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['event_id'] = Variable<String>(eventId);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    map['actor_uid'] = Variable<String>(actorUid);
    map['actor_name'] = Variable<String>(actorName);
    map['actor_role'] = Variable<String>(actorRole);
    map['facility_id'] = Variable<String>(facilityId);
    if (!nullToAbsent || supplierId != null) {
      map['supplier_id'] = Variable<String>(supplierId);
    }
    map['action'] = Variable<String>(action);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['entity_ref'] = Variable<String>(entityRef);
    map['details'] = Variable<String>(details);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  AuditEventsTableCompanion toCompanion(bool nullToAbsent) {
    return AuditEventsTableCompanion(
      id: Value(id),
      eventId: Value(eventId),
      occurredAt: Value(occurredAt),
      actorUid: Value(actorUid),
      actorName: Value(actorName),
      actorRole: Value(actorRole),
      facilityId: Value(facilityId),
      supplierId:
          supplierId == null && nullToAbsent
              ? const Value.absent()
              : Value(supplierId),
      action: Value(action),
      entityType: Value(entityType),
      entityId: Value(entityId),
      entityRef: Value(entityRef),
      details: Value(details),
      syncStatus: Value(syncStatus),
    );
  }

  factory AuditEventRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditEventRow(
      id: serializer.fromJson<String>(json['id']),
      eventId: serializer.fromJson<String>(json['eventId']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      actorUid: serializer.fromJson<String>(json['actorUid']),
      actorName: serializer.fromJson<String>(json['actorName']),
      actorRole: serializer.fromJson<String>(json['actorRole']),
      facilityId: serializer.fromJson<String>(json['facilityId']),
      supplierId: serializer.fromJson<String?>(json['supplierId']),
      action: serializer.fromJson<String>(json['action']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      entityRef: serializer.fromJson<String>(json['entityRef']),
      details: serializer.fromJson<String>(json['details']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'eventId': serializer.toJson<String>(eventId),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'actorUid': serializer.toJson<String>(actorUid),
      'actorName': serializer.toJson<String>(actorName),
      'actorRole': serializer.toJson<String>(actorRole),
      'facilityId': serializer.toJson<String>(facilityId),
      'supplierId': serializer.toJson<String?>(supplierId),
      'action': serializer.toJson<String>(action),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'entityRef': serializer.toJson<String>(entityRef),
      'details': serializer.toJson<String>(details),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  AuditEventRow copyWith({
    String? id,
    String? eventId,
    DateTime? occurredAt,
    String? actorUid,
    String? actorName,
    String? actorRole,
    String? facilityId,
    Value<String?> supplierId = const Value.absent(),
    String? action,
    String? entityType,
    String? entityId,
    String? entityRef,
    String? details,
    String? syncStatus,
  }) => AuditEventRow(
    id: id ?? this.id,
    eventId: eventId ?? this.eventId,
    occurredAt: occurredAt ?? this.occurredAt,
    actorUid: actorUid ?? this.actorUid,
    actorName: actorName ?? this.actorName,
    actorRole: actorRole ?? this.actorRole,
    facilityId: facilityId ?? this.facilityId,
    supplierId: supplierId.present ? supplierId.value : this.supplierId,
    action: action ?? this.action,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    entityRef: entityRef ?? this.entityRef,
    details: details ?? this.details,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  AuditEventRow copyWithCompanion(AuditEventsTableCompanion data) {
    return AuditEventRow(
      id: data.id.present ? data.id.value : this.id,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      occurredAt:
          data.occurredAt.present ? data.occurredAt.value : this.occurredAt,
      actorUid: data.actorUid.present ? data.actorUid.value : this.actorUid,
      actorName: data.actorName.present ? data.actorName.value : this.actorName,
      actorRole: data.actorRole.present ? data.actorRole.value : this.actorRole,
      facilityId:
          data.facilityId.present ? data.facilityId.value : this.facilityId,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      action: data.action.present ? data.action.value : this.action,
      entityType:
          data.entityType.present ? data.entityType.value : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      entityRef: data.entityRef.present ? data.entityRef.value : this.entityRef,
      details: data.details.present ? data.details.value : this.details,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditEventRow(')
          ..write('id: $id, ')
          ..write('eventId: $eventId, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('actorUid: $actorUid, ')
          ..write('actorName: $actorName, ')
          ..write('actorRole: $actorRole, ')
          ..write('facilityId: $facilityId, ')
          ..write('supplierId: $supplierId, ')
          ..write('action: $action, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('entityRef: $entityRef, ')
          ..write('details: $details, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    eventId,
    occurredAt,
    actorUid,
    actorName,
    actorRole,
    facilityId,
    supplierId,
    action,
    entityType,
    entityId,
    entityRef,
    details,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditEventRow &&
          other.id == this.id &&
          other.eventId == this.eventId &&
          other.occurredAt == this.occurredAt &&
          other.actorUid == this.actorUid &&
          other.actorName == this.actorName &&
          other.actorRole == this.actorRole &&
          other.facilityId == this.facilityId &&
          other.supplierId == this.supplierId &&
          other.action == this.action &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.entityRef == this.entityRef &&
          other.details == this.details &&
          other.syncStatus == this.syncStatus);
}

class AuditEventsTableCompanion extends UpdateCompanion<AuditEventRow> {
  final Value<String> id;
  final Value<String> eventId;
  final Value<DateTime> occurredAt;
  final Value<String> actorUid;
  final Value<String> actorName;
  final Value<String> actorRole;
  final Value<String> facilityId;
  final Value<String?> supplierId;
  final Value<String> action;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> entityRef;
  final Value<String> details;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const AuditEventsTableCompanion({
    this.id = const Value.absent(),
    this.eventId = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.actorUid = const Value.absent(),
    this.actorName = const Value.absent(),
    this.actorRole = const Value.absent(),
    this.facilityId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.action = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.entityRef = const Value.absent(),
    this.details = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditEventsTableCompanion.insert({
    required String id,
    required String eventId,
    required DateTime occurredAt,
    required String actorUid,
    required String actorName,
    required String actorRole,
    required String facilityId,
    this.supplierId = const Value.absent(),
    required String action,
    required String entityType,
    required String entityId,
    required String entityRef,
    required String details,
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       eventId = Value(eventId),
       occurredAt = Value(occurredAt),
       actorUid = Value(actorUid),
       actorName = Value(actorName),
       actorRole = Value(actorRole),
       facilityId = Value(facilityId),
       action = Value(action),
       entityType = Value(entityType),
       entityId = Value(entityId),
       entityRef = Value(entityRef),
       details = Value(details);
  static Insertable<AuditEventRow> custom({
    Expression<String>? id,
    Expression<String>? eventId,
    Expression<DateTime>? occurredAt,
    Expression<String>? actorUid,
    Expression<String>? actorName,
    Expression<String>? actorRole,
    Expression<String>? facilityId,
    Expression<String>? supplierId,
    Expression<String>? action,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? entityRef,
    Expression<String>? details,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (eventId != null) 'event_id': eventId,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (actorUid != null) 'actor_uid': actorUid,
      if (actorName != null) 'actor_name': actorName,
      if (actorRole != null) 'actor_role': actorRole,
      if (facilityId != null) 'facility_id': facilityId,
      if (supplierId != null) 'supplier_id': supplierId,
      if (action != null) 'action': action,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (entityRef != null) 'entity_ref': entityRef,
      if (details != null) 'details': details,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditEventsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? eventId,
    Value<DateTime>? occurredAt,
    Value<String>? actorUid,
    Value<String>? actorName,
    Value<String>? actorRole,
    Value<String>? facilityId,
    Value<String?>? supplierId,
    Value<String>? action,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? entityRef,
    Value<String>? details,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return AuditEventsTableCompanion(
      id: id ?? this.id,
      eventId: eventId ?? this.eventId,
      occurredAt: occurredAt ?? this.occurredAt,
      actorUid: actorUid ?? this.actorUid,
      actorName: actorName ?? this.actorName,
      actorRole: actorRole ?? this.actorRole,
      facilityId: facilityId ?? this.facilityId,
      supplierId: supplierId ?? this.supplierId,
      action: action ?? this.action,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      entityRef: entityRef ?? this.entityRef,
      details: details ?? this.details,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (actorUid.present) {
      map['actor_uid'] = Variable<String>(actorUid.value);
    }
    if (actorName.present) {
      map['actor_name'] = Variable<String>(actorName.value);
    }
    if (actorRole.present) {
      map['actor_role'] = Variable<String>(actorRole.value);
    }
    if (facilityId.present) {
      map['facility_id'] = Variable<String>(facilityId.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (entityRef.present) {
      map['entity_ref'] = Variable<String>(entityRef.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditEventsTableCompanion(')
          ..write('id: $id, ')
          ..write('eventId: $eventId, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('actorUid: $actorUid, ')
          ..write('actorName: $actorName, ')
          ..write('actorRole: $actorRole, ')
          ..write('facilityId: $facilityId, ')
          ..write('supplierId: $supplierId, ')
          ..write('action: $action, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('entityRef: $entityRef, ')
          ..write('details: $details, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PackingInstructionsTableTable extends PackingInstructionsTable
    with TableInfo<$PackingInstructionsTableTable, PackingInstructionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PackingInstructionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _materialIdMeta = const VerificationMeta(
    'materialId',
  );
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
    'material_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES materials_table (id)',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  @override
  late final GeneratedColumn<String> revision = GeneratedColumn<String>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effectiveDateMeta = const VerificationMeta(
    'effectiveDate',
  );
  @override
  late final GeneratedColumn<DateTime> effectiveDate =
      GeneratedColumn<DateTime>(
        'effective_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _stepsJsonMeta = const VerificationMeta(
    'stepsJson',
  );
  @override
  late final GeneratedColumn<String> stepsJson = GeneratedColumn<String>(
    'steps_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requiredMaterialsJsonMeta =
      const VerificationMeta('requiredMaterialsJson');
  @override
  late final GeneratedColumn<String> requiredMaterialsJson =
      GeneratedColumn<String>(
        'required_materials_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _handlingPrecautionsJsonMeta =
      const VerificationMeta('handlingPrecautionsJson');
  @override
  late final GeneratedColumn<String> handlingPrecautionsJson =
      GeneratedColumn<String>(
        'handling_precautions_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _stackingRestrictionsMeta =
      const VerificationMeta('stackingRestrictions');
  @override
  late final GeneratedColumn<String> stackingRestrictions =
      GeneratedColumn<String>(
        'stacking_restrictions',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _transportRequirementsMeta =
      const VerificationMeta('transportRequirements');
  @override
  late final GeneratedColumn<String> transportRequirements =
      GeneratedColumn<String>(
        'transport_requirements',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _documentRefMeta = const VerificationMeta(
    'documentRef',
  );
  @override
  late final GeneratedColumn<String> documentRef = GeneratedColumn<String>(
    'document_ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _photoCaptionMeta = const VerificationMeta(
    'photoCaption',
  );
  @override
  late final GeneratedColumn<String> photoCaption = GeneratedColumn<String>(
    'photo_caption',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    materialId,
    title,
    revision,
    effectiveDate,
    stepsJson,
    requiredMaterialsJson,
    handlingPrecautionsJson,
    stackingRestrictions,
    transportRequirements,
    documentRef,
    photoCaption,
    isActive,
    version,
    updatedAt,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'packing_instructions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PackingInstructionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
        _materialIdMeta,
        materialId.isAcceptableOrUnknown(data['material_id']!, _materialIdMeta),
      );
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionMeta);
    }
    if (data.containsKey('effective_date')) {
      context.handle(
        _effectiveDateMeta,
        effectiveDate.isAcceptableOrUnknown(
          data['effective_date']!,
          _effectiveDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveDateMeta);
    }
    if (data.containsKey('steps_json')) {
      context.handle(
        _stepsJsonMeta,
        stepsJson.isAcceptableOrUnknown(data['steps_json']!, _stepsJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_stepsJsonMeta);
    }
    if (data.containsKey('required_materials_json')) {
      context.handle(
        _requiredMaterialsJsonMeta,
        requiredMaterialsJson.isAcceptableOrUnknown(
          data['required_materials_json']!,
          _requiredMaterialsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requiredMaterialsJsonMeta);
    }
    if (data.containsKey('handling_precautions_json')) {
      context.handle(
        _handlingPrecautionsJsonMeta,
        handlingPrecautionsJson.isAcceptableOrUnknown(
          data['handling_precautions_json']!,
          _handlingPrecautionsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_handlingPrecautionsJsonMeta);
    }
    if (data.containsKey('stacking_restrictions')) {
      context.handle(
        _stackingRestrictionsMeta,
        stackingRestrictions.isAcceptableOrUnknown(
          data['stacking_restrictions']!,
          _stackingRestrictionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stackingRestrictionsMeta);
    }
    if (data.containsKey('transport_requirements')) {
      context.handle(
        _transportRequirementsMeta,
        transportRequirements.isAcceptableOrUnknown(
          data['transport_requirements']!,
          _transportRequirementsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transportRequirementsMeta);
    }
    if (data.containsKey('document_ref')) {
      context.handle(
        _documentRefMeta,
        documentRef.isAcceptableOrUnknown(
          data['document_ref']!,
          _documentRefMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_documentRefMeta);
    }
    if (data.containsKey('photo_caption')) {
      context.handle(
        _photoCaptionMeta,
        photoCaption.isAcceptableOrUnknown(
          data['photo_caption']!,
          _photoCaptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_photoCaptionMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PackingInstructionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PackingInstructionRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      code:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}code'],
          )!,
      materialId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}material_id'],
          )!,
      title:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}title'],
          )!,
      revision:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}revision'],
          )!,
      effectiveDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}effective_date'],
          )!,
      stepsJson:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}steps_json'],
          )!,
      requiredMaterialsJson:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}required_materials_json'],
          )!,
      handlingPrecautionsJson:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}handling_precautions_json'],
          )!,
      stackingRestrictions:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}stacking_restrictions'],
          )!,
      transportRequirements:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}transport_requirements'],
          )!,
      documentRef:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}document_ref'],
          )!,
      photoCaption:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}photo_caption'],
          )!,
      isActive:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_active'],
          )!,
      version:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}version'],
          )!,
      updatedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}updated_at'],
          )!,
      syncStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_status'],
          )!,
    );
  }

  @override
  $PackingInstructionsTableTable createAlias(String alias) {
    return $PackingInstructionsTableTable(attachedDatabase, alias);
  }
}

class PackingInstructionRow extends DataClass
    implements Insertable<PackingInstructionRow> {
  final String id;
  final String code;
  final String materialId;
  final String title;
  final String revision;
  final DateTime effectiveDate;
  final String stepsJson;
  final String requiredMaterialsJson;
  final String handlingPrecautionsJson;
  final String stackingRestrictions;
  final String transportRequirements;
  final String documentRef;
  final String photoCaption;
  final bool isActive;
  final int version;
  final DateTime updatedAt;
  final String syncStatus;
  const PackingInstructionRow({
    required this.id,
    required this.code,
    required this.materialId,
    required this.title,
    required this.revision,
    required this.effectiveDate,
    required this.stepsJson,
    required this.requiredMaterialsJson,
    required this.handlingPrecautionsJson,
    required this.stackingRestrictions,
    required this.transportRequirements,
    required this.documentRef,
    required this.photoCaption,
    required this.isActive,
    required this.version,
    required this.updatedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['code'] = Variable<String>(code);
    map['material_id'] = Variable<String>(materialId);
    map['title'] = Variable<String>(title);
    map['revision'] = Variable<String>(revision);
    map['effective_date'] = Variable<DateTime>(effectiveDate);
    map['steps_json'] = Variable<String>(stepsJson);
    map['required_materials_json'] = Variable<String>(requiredMaterialsJson);
    map['handling_precautions_json'] = Variable<String>(
      handlingPrecautionsJson,
    );
    map['stacking_restrictions'] = Variable<String>(stackingRestrictions);
    map['transport_requirements'] = Variable<String>(transportRequirements);
    map['document_ref'] = Variable<String>(documentRef);
    map['photo_caption'] = Variable<String>(photoCaption);
    map['is_active'] = Variable<bool>(isActive);
    map['version'] = Variable<int>(version);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  PackingInstructionsTableCompanion toCompanion(bool nullToAbsent) {
    return PackingInstructionsTableCompanion(
      id: Value(id),
      code: Value(code),
      materialId: Value(materialId),
      title: Value(title),
      revision: Value(revision),
      effectiveDate: Value(effectiveDate),
      stepsJson: Value(stepsJson),
      requiredMaterialsJson: Value(requiredMaterialsJson),
      handlingPrecautionsJson: Value(handlingPrecautionsJson),
      stackingRestrictions: Value(stackingRestrictions),
      transportRequirements: Value(transportRequirements),
      documentRef: Value(documentRef),
      photoCaption: Value(photoCaption),
      isActive: Value(isActive),
      version: Value(version),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory PackingInstructionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PackingInstructionRow(
      id: serializer.fromJson<String>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      materialId: serializer.fromJson<String>(json['materialId']),
      title: serializer.fromJson<String>(json['title']),
      revision: serializer.fromJson<String>(json['revision']),
      effectiveDate: serializer.fromJson<DateTime>(json['effectiveDate']),
      stepsJson: serializer.fromJson<String>(json['stepsJson']),
      requiredMaterialsJson: serializer.fromJson<String>(
        json['requiredMaterialsJson'],
      ),
      handlingPrecautionsJson: serializer.fromJson<String>(
        json['handlingPrecautionsJson'],
      ),
      stackingRestrictions: serializer.fromJson<String>(
        json['stackingRestrictions'],
      ),
      transportRequirements: serializer.fromJson<String>(
        json['transportRequirements'],
      ),
      documentRef: serializer.fromJson<String>(json['documentRef']),
      photoCaption: serializer.fromJson<String>(json['photoCaption']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      version: serializer.fromJson<int>(json['version']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'code': serializer.toJson<String>(code),
      'materialId': serializer.toJson<String>(materialId),
      'title': serializer.toJson<String>(title),
      'revision': serializer.toJson<String>(revision),
      'effectiveDate': serializer.toJson<DateTime>(effectiveDate),
      'stepsJson': serializer.toJson<String>(stepsJson),
      'requiredMaterialsJson': serializer.toJson<String>(requiredMaterialsJson),
      'handlingPrecautionsJson': serializer.toJson<String>(
        handlingPrecautionsJson,
      ),
      'stackingRestrictions': serializer.toJson<String>(stackingRestrictions),
      'transportRequirements': serializer.toJson<String>(transportRequirements),
      'documentRef': serializer.toJson<String>(documentRef),
      'photoCaption': serializer.toJson<String>(photoCaption),
      'isActive': serializer.toJson<bool>(isActive),
      'version': serializer.toJson<int>(version),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  PackingInstructionRow copyWith({
    String? id,
    String? code,
    String? materialId,
    String? title,
    String? revision,
    DateTime? effectiveDate,
    String? stepsJson,
    String? requiredMaterialsJson,
    String? handlingPrecautionsJson,
    String? stackingRestrictions,
    String? transportRequirements,
    String? documentRef,
    String? photoCaption,
    bool? isActive,
    int? version,
    DateTime? updatedAt,
    String? syncStatus,
  }) => PackingInstructionRow(
    id: id ?? this.id,
    code: code ?? this.code,
    materialId: materialId ?? this.materialId,
    title: title ?? this.title,
    revision: revision ?? this.revision,
    effectiveDate: effectiveDate ?? this.effectiveDate,
    stepsJson: stepsJson ?? this.stepsJson,
    requiredMaterialsJson: requiredMaterialsJson ?? this.requiredMaterialsJson,
    handlingPrecautionsJson:
        handlingPrecautionsJson ?? this.handlingPrecautionsJson,
    stackingRestrictions: stackingRestrictions ?? this.stackingRestrictions,
    transportRequirements: transportRequirements ?? this.transportRequirements,
    documentRef: documentRef ?? this.documentRef,
    photoCaption: photoCaption ?? this.photoCaption,
    isActive: isActive ?? this.isActive,
    version: version ?? this.version,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  PackingInstructionRow copyWithCompanion(
    PackingInstructionsTableCompanion data,
  ) {
    return PackingInstructionRow(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      title: data.title.present ? data.title.value : this.title,
      revision: data.revision.present ? data.revision.value : this.revision,
      effectiveDate:
          data.effectiveDate.present
              ? data.effectiveDate.value
              : this.effectiveDate,
      stepsJson: data.stepsJson.present ? data.stepsJson.value : this.stepsJson,
      requiredMaterialsJson:
          data.requiredMaterialsJson.present
              ? data.requiredMaterialsJson.value
              : this.requiredMaterialsJson,
      handlingPrecautionsJson:
          data.handlingPrecautionsJson.present
              ? data.handlingPrecautionsJson.value
              : this.handlingPrecautionsJson,
      stackingRestrictions:
          data.stackingRestrictions.present
              ? data.stackingRestrictions.value
              : this.stackingRestrictions,
      transportRequirements:
          data.transportRequirements.present
              ? data.transportRequirements.value
              : this.transportRequirements,
      documentRef:
          data.documentRef.present ? data.documentRef.value : this.documentRef,
      photoCaption:
          data.photoCaption.present
              ? data.photoCaption.value
              : this.photoCaption,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      version: data.version.present ? data.version.value : this.version,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PackingInstructionRow(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('materialId: $materialId, ')
          ..write('title: $title, ')
          ..write('revision: $revision, ')
          ..write('effectiveDate: $effectiveDate, ')
          ..write('stepsJson: $stepsJson, ')
          ..write('requiredMaterialsJson: $requiredMaterialsJson, ')
          ..write('handlingPrecautionsJson: $handlingPrecautionsJson, ')
          ..write('stackingRestrictions: $stackingRestrictions, ')
          ..write('transportRequirements: $transportRequirements, ')
          ..write('documentRef: $documentRef, ')
          ..write('photoCaption: $photoCaption, ')
          ..write('isActive: $isActive, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    code,
    materialId,
    title,
    revision,
    effectiveDate,
    stepsJson,
    requiredMaterialsJson,
    handlingPrecautionsJson,
    stackingRestrictions,
    transportRequirements,
    documentRef,
    photoCaption,
    isActive,
    version,
    updatedAt,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PackingInstructionRow &&
          other.id == this.id &&
          other.code == this.code &&
          other.materialId == this.materialId &&
          other.title == this.title &&
          other.revision == this.revision &&
          other.effectiveDate == this.effectiveDate &&
          other.stepsJson == this.stepsJson &&
          other.requiredMaterialsJson == this.requiredMaterialsJson &&
          other.handlingPrecautionsJson == this.handlingPrecautionsJson &&
          other.stackingRestrictions == this.stackingRestrictions &&
          other.transportRequirements == this.transportRequirements &&
          other.documentRef == this.documentRef &&
          other.photoCaption == this.photoCaption &&
          other.isActive == this.isActive &&
          other.version == this.version &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus);
}

class PackingInstructionsTableCompanion
    extends UpdateCompanion<PackingInstructionRow> {
  final Value<String> id;
  final Value<String> code;
  final Value<String> materialId;
  final Value<String> title;
  final Value<String> revision;
  final Value<DateTime> effectiveDate;
  final Value<String> stepsJson;
  final Value<String> requiredMaterialsJson;
  final Value<String> handlingPrecautionsJson;
  final Value<String> stackingRestrictions;
  final Value<String> transportRequirements;
  final Value<String> documentRef;
  final Value<String> photoCaption;
  final Value<bool> isActive;
  final Value<int> version;
  final Value<DateTime> updatedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const PackingInstructionsTableCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.materialId = const Value.absent(),
    this.title = const Value.absent(),
    this.revision = const Value.absent(),
    this.effectiveDate = const Value.absent(),
    this.stepsJson = const Value.absent(),
    this.requiredMaterialsJson = const Value.absent(),
    this.handlingPrecautionsJson = const Value.absent(),
    this.stackingRestrictions = const Value.absent(),
    this.transportRequirements = const Value.absent(),
    this.documentRef = const Value.absent(),
    this.photoCaption = const Value.absent(),
    this.isActive = const Value.absent(),
    this.version = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PackingInstructionsTableCompanion.insert({
    required String id,
    required String code,
    required String materialId,
    required String title,
    required String revision,
    required DateTime effectiveDate,
    required String stepsJson,
    required String requiredMaterialsJson,
    required String handlingPrecautionsJson,
    required String stackingRestrictions,
    required String transportRequirements,
    required String documentRef,
    required String photoCaption,
    this.isActive = const Value.absent(),
    this.version = const Value.absent(),
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       code = Value(code),
       materialId = Value(materialId),
       title = Value(title),
       revision = Value(revision),
       effectiveDate = Value(effectiveDate),
       stepsJson = Value(stepsJson),
       requiredMaterialsJson = Value(requiredMaterialsJson),
       handlingPrecautionsJson = Value(handlingPrecautionsJson),
       stackingRestrictions = Value(stackingRestrictions),
       transportRequirements = Value(transportRequirements),
       documentRef = Value(documentRef),
       photoCaption = Value(photoCaption),
       updatedAt = Value(updatedAt);
  static Insertable<PackingInstructionRow> custom({
    Expression<String>? id,
    Expression<String>? code,
    Expression<String>? materialId,
    Expression<String>? title,
    Expression<String>? revision,
    Expression<DateTime>? effectiveDate,
    Expression<String>? stepsJson,
    Expression<String>? requiredMaterialsJson,
    Expression<String>? handlingPrecautionsJson,
    Expression<String>? stackingRestrictions,
    Expression<String>? transportRequirements,
    Expression<String>? documentRef,
    Expression<String>? photoCaption,
    Expression<bool>? isActive,
    Expression<int>? version,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (materialId != null) 'material_id': materialId,
      if (title != null) 'title': title,
      if (revision != null) 'revision': revision,
      if (effectiveDate != null) 'effective_date': effectiveDate,
      if (stepsJson != null) 'steps_json': stepsJson,
      if (requiredMaterialsJson != null)
        'required_materials_json': requiredMaterialsJson,
      if (handlingPrecautionsJson != null)
        'handling_precautions_json': handlingPrecautionsJson,
      if (stackingRestrictions != null)
        'stacking_restrictions': stackingRestrictions,
      if (transportRequirements != null)
        'transport_requirements': transportRequirements,
      if (documentRef != null) 'document_ref': documentRef,
      if (photoCaption != null) 'photo_caption': photoCaption,
      if (isActive != null) 'is_active': isActive,
      if (version != null) 'version': version,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PackingInstructionsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? code,
    Value<String>? materialId,
    Value<String>? title,
    Value<String>? revision,
    Value<DateTime>? effectiveDate,
    Value<String>? stepsJson,
    Value<String>? requiredMaterialsJson,
    Value<String>? handlingPrecautionsJson,
    Value<String>? stackingRestrictions,
    Value<String>? transportRequirements,
    Value<String>? documentRef,
    Value<String>? photoCaption,
    Value<bool>? isActive,
    Value<int>? version,
    Value<DateTime>? updatedAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return PackingInstructionsTableCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      materialId: materialId ?? this.materialId,
      title: title ?? this.title,
      revision: revision ?? this.revision,
      effectiveDate: effectiveDate ?? this.effectiveDate,
      stepsJson: stepsJson ?? this.stepsJson,
      requiredMaterialsJson:
          requiredMaterialsJson ?? this.requiredMaterialsJson,
      handlingPrecautionsJson:
          handlingPrecautionsJson ?? this.handlingPrecautionsJson,
      stackingRestrictions: stackingRestrictions ?? this.stackingRestrictions,
      transportRequirements:
          transportRequirements ?? this.transportRequirements,
      documentRef: documentRef ?? this.documentRef,
      photoCaption: photoCaption ?? this.photoCaption,
      isActive: isActive ?? this.isActive,
      version: version ?? this.version,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (revision.present) {
      map['revision'] = Variable<String>(revision.value);
    }
    if (effectiveDate.present) {
      map['effective_date'] = Variable<DateTime>(effectiveDate.value);
    }
    if (stepsJson.present) {
      map['steps_json'] = Variable<String>(stepsJson.value);
    }
    if (requiredMaterialsJson.present) {
      map['required_materials_json'] = Variable<String>(
        requiredMaterialsJson.value,
      );
    }
    if (handlingPrecautionsJson.present) {
      map['handling_precautions_json'] = Variable<String>(
        handlingPrecautionsJson.value,
      );
    }
    if (stackingRestrictions.present) {
      map['stacking_restrictions'] = Variable<String>(
        stackingRestrictions.value,
      );
    }
    if (transportRequirements.present) {
      map['transport_requirements'] = Variable<String>(
        transportRequirements.value,
      );
    }
    if (documentRef.present) {
      map['document_ref'] = Variable<String>(documentRef.value);
    }
    if (photoCaption.present) {
      map['photo_caption'] = Variable<String>(photoCaption.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PackingInstructionsTableCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('materialId: $materialId, ')
          ..write('title: $title, ')
          ..write('revision: $revision, ')
          ..write('effectiveDate: $effectiveDate, ')
          ..write('stepsJson: $stepsJson, ')
          ..write('requiredMaterialsJson: $requiredMaterialsJson, ')
          ..write('handlingPrecautionsJson: $handlingPrecautionsJson, ')
          ..write('stackingRestrictions: $stackingRestrictions, ')
          ..write('transportRequirements: $transportRequirements, ')
          ..write('documentRef: $documentRef, ')
          ..write('photoCaption: $photoCaption, ')
          ..write('isActive: $isActive, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PurchaseOrdersTableTable extends PurchaseOrdersTable
    with TableInfo<$PurchaseOrdersTableTable, PurchaseOrderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PurchaseOrdersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _poNumberMeta = const VerificationMeta(
    'poNumber',
  );
  @override
  late final GeneratedColumn<String> poNumber = GeneratedColumn<String>(
    'po_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers_table (id)',
    ),
  );
  static const VerificationMeta _facilityIdMeta = const VerificationMeta(
    'facilityId',
  );
  @override
  late final GeneratedColumn<String> facilityId = GeneratedColumn<String>(
    'facility_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _facilityNameMeta = const VerificationMeta(
    'facilityName',
  );
  @override
  late final GeneratedColumn<String> facilityName = GeneratedColumn<String>(
    'facility_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _materialIdMeta = const VerificationMeta(
    'materialId',
  );
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
    'material_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES materials_table (id)',
    ),
  );
  static const VerificationMeta _orderedQuantityMeta = const VerificationMeta(
    'orderedQuantity',
  );
  @override
  late final GeneratedColumn<int> orderedQuantity = GeneratedColumn<int>(
    'ordered_quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requiredByDateMeta = const VerificationMeta(
    'requiredByDate',
  );
  @override
  late final GeneratedColumn<DateTime> requiredByDate =
      GeneratedColumn<DateTime>(
        'required_by_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _issuedDateMeta = const VerificationMeta(
    'issuedDate',
  );
  @override
  late final GeneratedColumn<DateTime> issuedDate = GeneratedColumn<DateTime>(
    'issued_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packingInstructionIdMeta =
      const VerificationMeta('packingInstructionId');
  @override
  late final GeneratedColumn<String> packingInstructionId =
      GeneratedColumn<String>(
        'packing_instruction_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES packing_instructions_table (id)',
        ),
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('open'),
  );
  static const VerificationMeta _isUrgentMeta = const VerificationMeta(
    'isUrgent',
  );
  @override
  late final GeneratedColumn<bool> isUrgent = GeneratedColumn<bool>(
    'is_urgent',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_urgent" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    poNumber,
    supplierId,
    facilityId,
    facilityName,
    materialId,
    orderedQuantity,
    unit,
    requiredByDate,
    issuedDate,
    packingInstructionId,
    status,
    isUrgent,
    version,
    updatedAt,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'purchase_orders_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PurchaseOrderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('po_number')) {
      context.handle(
        _poNumberMeta,
        poNumber.isAcceptableOrUnknown(data['po_number']!, _poNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_poNumberMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('facility_id')) {
      context.handle(
        _facilityIdMeta,
        facilityId.isAcceptableOrUnknown(data['facility_id']!, _facilityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_facilityIdMeta);
    }
    if (data.containsKey('facility_name')) {
      context.handle(
        _facilityNameMeta,
        facilityName.isAcceptableOrUnknown(
          data['facility_name']!,
          _facilityNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_facilityNameMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
        _materialIdMeta,
        materialId.isAcceptableOrUnknown(data['material_id']!, _materialIdMeta),
      );
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('ordered_quantity')) {
      context.handle(
        _orderedQuantityMeta,
        orderedQuantity.isAcceptableOrUnknown(
          data['ordered_quantity']!,
          _orderedQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_orderedQuantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('required_by_date')) {
      context.handle(
        _requiredByDateMeta,
        requiredByDate.isAcceptableOrUnknown(
          data['required_by_date']!,
          _requiredByDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requiredByDateMeta);
    }
    if (data.containsKey('issued_date')) {
      context.handle(
        _issuedDateMeta,
        issuedDate.isAcceptableOrUnknown(data['issued_date']!, _issuedDateMeta),
      );
    } else if (isInserting) {
      context.missing(_issuedDateMeta);
    }
    if (data.containsKey('packing_instruction_id')) {
      context.handle(
        _packingInstructionIdMeta,
        packingInstructionId.isAcceptableOrUnknown(
          data['packing_instruction_id']!,
          _packingInstructionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packingInstructionIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('is_urgent')) {
      context.handle(
        _isUrgentMeta,
        isUrgent.isAcceptableOrUnknown(data['is_urgent']!, _isUrgentMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PurchaseOrderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PurchaseOrderRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      poNumber:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}po_number'],
          )!,
      supplierId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}supplier_id'],
          )!,
      facilityId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}facility_id'],
          )!,
      facilityName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}facility_name'],
          )!,
      materialId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}material_id'],
          )!,
      orderedQuantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}ordered_quantity'],
          )!,
      unit:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}unit'],
          )!,
      requiredByDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}required_by_date'],
          )!,
      issuedDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}issued_date'],
          )!,
      packingInstructionId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}packing_instruction_id'],
          )!,
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}status'],
          )!,
      isUrgent:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_urgent'],
          )!,
      version:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}version'],
          )!,
      updatedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}updated_at'],
          )!,
      syncStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_status'],
          )!,
    );
  }

  @override
  $PurchaseOrdersTableTable createAlias(String alias) {
    return $PurchaseOrdersTableTable(attachedDatabase, alias);
  }
}

class PurchaseOrderRow extends DataClass
    implements Insertable<PurchaseOrderRow> {
  final String id;
  final String poNumber;
  final String supplierId;
  final String facilityId;
  final String facilityName;
  final String materialId;
  final int orderedQuantity;
  final String unit;
  final DateTime requiredByDate;
  final DateTime issuedDate;
  final String packingInstructionId;
  final String status;
  final bool isUrgent;
  final int version;
  final DateTime updatedAt;
  final String syncStatus;
  const PurchaseOrderRow({
    required this.id,
    required this.poNumber,
    required this.supplierId,
    required this.facilityId,
    required this.facilityName,
    required this.materialId,
    required this.orderedQuantity,
    required this.unit,
    required this.requiredByDate,
    required this.issuedDate,
    required this.packingInstructionId,
    required this.status,
    required this.isUrgent,
    required this.version,
    required this.updatedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['po_number'] = Variable<String>(poNumber);
    map['supplier_id'] = Variable<String>(supplierId);
    map['facility_id'] = Variable<String>(facilityId);
    map['facility_name'] = Variable<String>(facilityName);
    map['material_id'] = Variable<String>(materialId);
    map['ordered_quantity'] = Variable<int>(orderedQuantity);
    map['unit'] = Variable<String>(unit);
    map['required_by_date'] = Variable<DateTime>(requiredByDate);
    map['issued_date'] = Variable<DateTime>(issuedDate);
    map['packing_instruction_id'] = Variable<String>(packingInstructionId);
    map['status'] = Variable<String>(status);
    map['is_urgent'] = Variable<bool>(isUrgent);
    map['version'] = Variable<int>(version);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  PurchaseOrdersTableCompanion toCompanion(bool nullToAbsent) {
    return PurchaseOrdersTableCompanion(
      id: Value(id),
      poNumber: Value(poNumber),
      supplierId: Value(supplierId),
      facilityId: Value(facilityId),
      facilityName: Value(facilityName),
      materialId: Value(materialId),
      orderedQuantity: Value(orderedQuantity),
      unit: Value(unit),
      requiredByDate: Value(requiredByDate),
      issuedDate: Value(issuedDate),
      packingInstructionId: Value(packingInstructionId),
      status: Value(status),
      isUrgent: Value(isUrgent),
      version: Value(version),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory PurchaseOrderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PurchaseOrderRow(
      id: serializer.fromJson<String>(json['id']),
      poNumber: serializer.fromJson<String>(json['poNumber']),
      supplierId: serializer.fromJson<String>(json['supplierId']),
      facilityId: serializer.fromJson<String>(json['facilityId']),
      facilityName: serializer.fromJson<String>(json['facilityName']),
      materialId: serializer.fromJson<String>(json['materialId']),
      orderedQuantity: serializer.fromJson<int>(json['orderedQuantity']),
      unit: serializer.fromJson<String>(json['unit']),
      requiredByDate: serializer.fromJson<DateTime>(json['requiredByDate']),
      issuedDate: serializer.fromJson<DateTime>(json['issuedDate']),
      packingInstructionId: serializer.fromJson<String>(
        json['packingInstructionId'],
      ),
      status: serializer.fromJson<String>(json['status']),
      isUrgent: serializer.fromJson<bool>(json['isUrgent']),
      version: serializer.fromJson<int>(json['version']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'poNumber': serializer.toJson<String>(poNumber),
      'supplierId': serializer.toJson<String>(supplierId),
      'facilityId': serializer.toJson<String>(facilityId),
      'facilityName': serializer.toJson<String>(facilityName),
      'materialId': serializer.toJson<String>(materialId),
      'orderedQuantity': serializer.toJson<int>(orderedQuantity),
      'unit': serializer.toJson<String>(unit),
      'requiredByDate': serializer.toJson<DateTime>(requiredByDate),
      'issuedDate': serializer.toJson<DateTime>(issuedDate),
      'packingInstructionId': serializer.toJson<String>(packingInstructionId),
      'status': serializer.toJson<String>(status),
      'isUrgent': serializer.toJson<bool>(isUrgent),
      'version': serializer.toJson<int>(version),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  PurchaseOrderRow copyWith({
    String? id,
    String? poNumber,
    String? supplierId,
    String? facilityId,
    String? facilityName,
    String? materialId,
    int? orderedQuantity,
    String? unit,
    DateTime? requiredByDate,
    DateTime? issuedDate,
    String? packingInstructionId,
    String? status,
    bool? isUrgent,
    int? version,
    DateTime? updatedAt,
    String? syncStatus,
  }) => PurchaseOrderRow(
    id: id ?? this.id,
    poNumber: poNumber ?? this.poNumber,
    supplierId: supplierId ?? this.supplierId,
    facilityId: facilityId ?? this.facilityId,
    facilityName: facilityName ?? this.facilityName,
    materialId: materialId ?? this.materialId,
    orderedQuantity: orderedQuantity ?? this.orderedQuantity,
    unit: unit ?? this.unit,
    requiredByDate: requiredByDate ?? this.requiredByDate,
    issuedDate: issuedDate ?? this.issuedDate,
    packingInstructionId: packingInstructionId ?? this.packingInstructionId,
    status: status ?? this.status,
    isUrgent: isUrgent ?? this.isUrgent,
    version: version ?? this.version,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  PurchaseOrderRow copyWithCompanion(PurchaseOrdersTableCompanion data) {
    return PurchaseOrderRow(
      id: data.id.present ? data.id.value : this.id,
      poNumber: data.poNumber.present ? data.poNumber.value : this.poNumber,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      facilityId:
          data.facilityId.present ? data.facilityId.value : this.facilityId,
      facilityName:
          data.facilityName.present
              ? data.facilityName.value
              : this.facilityName,
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      orderedQuantity:
          data.orderedQuantity.present
              ? data.orderedQuantity.value
              : this.orderedQuantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      requiredByDate:
          data.requiredByDate.present
              ? data.requiredByDate.value
              : this.requiredByDate,
      issuedDate:
          data.issuedDate.present ? data.issuedDate.value : this.issuedDate,
      packingInstructionId:
          data.packingInstructionId.present
              ? data.packingInstructionId.value
              : this.packingInstructionId,
      status: data.status.present ? data.status.value : this.status,
      isUrgent: data.isUrgent.present ? data.isUrgent.value : this.isUrgent,
      version: data.version.present ? data.version.value : this.version,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseOrderRow(')
          ..write('id: $id, ')
          ..write('poNumber: $poNumber, ')
          ..write('supplierId: $supplierId, ')
          ..write('facilityId: $facilityId, ')
          ..write('facilityName: $facilityName, ')
          ..write('materialId: $materialId, ')
          ..write('orderedQuantity: $orderedQuantity, ')
          ..write('unit: $unit, ')
          ..write('requiredByDate: $requiredByDate, ')
          ..write('issuedDate: $issuedDate, ')
          ..write('packingInstructionId: $packingInstructionId, ')
          ..write('status: $status, ')
          ..write('isUrgent: $isUrgent, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    poNumber,
    supplierId,
    facilityId,
    facilityName,
    materialId,
    orderedQuantity,
    unit,
    requiredByDate,
    issuedDate,
    packingInstructionId,
    status,
    isUrgent,
    version,
    updatedAt,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PurchaseOrderRow &&
          other.id == this.id &&
          other.poNumber == this.poNumber &&
          other.supplierId == this.supplierId &&
          other.facilityId == this.facilityId &&
          other.facilityName == this.facilityName &&
          other.materialId == this.materialId &&
          other.orderedQuantity == this.orderedQuantity &&
          other.unit == this.unit &&
          other.requiredByDate == this.requiredByDate &&
          other.issuedDate == this.issuedDate &&
          other.packingInstructionId == this.packingInstructionId &&
          other.status == this.status &&
          other.isUrgent == this.isUrgent &&
          other.version == this.version &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus);
}

class PurchaseOrdersTableCompanion extends UpdateCompanion<PurchaseOrderRow> {
  final Value<String> id;
  final Value<String> poNumber;
  final Value<String> supplierId;
  final Value<String> facilityId;
  final Value<String> facilityName;
  final Value<String> materialId;
  final Value<int> orderedQuantity;
  final Value<String> unit;
  final Value<DateTime> requiredByDate;
  final Value<DateTime> issuedDate;
  final Value<String> packingInstructionId;
  final Value<String> status;
  final Value<bool> isUrgent;
  final Value<int> version;
  final Value<DateTime> updatedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const PurchaseOrdersTableCompanion({
    this.id = const Value.absent(),
    this.poNumber = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.facilityId = const Value.absent(),
    this.facilityName = const Value.absent(),
    this.materialId = const Value.absent(),
    this.orderedQuantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.requiredByDate = const Value.absent(),
    this.issuedDate = const Value.absent(),
    this.packingInstructionId = const Value.absent(),
    this.status = const Value.absent(),
    this.isUrgent = const Value.absent(),
    this.version = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PurchaseOrdersTableCompanion.insert({
    required String id,
    required String poNumber,
    required String supplierId,
    required String facilityId,
    required String facilityName,
    required String materialId,
    required int orderedQuantity,
    required String unit,
    required DateTime requiredByDate,
    required DateTime issuedDate,
    required String packingInstructionId,
    this.status = const Value.absent(),
    this.isUrgent = const Value.absent(),
    this.version = const Value.absent(),
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       poNumber = Value(poNumber),
       supplierId = Value(supplierId),
       facilityId = Value(facilityId),
       facilityName = Value(facilityName),
       materialId = Value(materialId),
       orderedQuantity = Value(orderedQuantity),
       unit = Value(unit),
       requiredByDate = Value(requiredByDate),
       issuedDate = Value(issuedDate),
       packingInstructionId = Value(packingInstructionId),
       updatedAt = Value(updatedAt);
  static Insertable<PurchaseOrderRow> custom({
    Expression<String>? id,
    Expression<String>? poNumber,
    Expression<String>? supplierId,
    Expression<String>? facilityId,
    Expression<String>? facilityName,
    Expression<String>? materialId,
    Expression<int>? orderedQuantity,
    Expression<String>? unit,
    Expression<DateTime>? requiredByDate,
    Expression<DateTime>? issuedDate,
    Expression<String>? packingInstructionId,
    Expression<String>? status,
    Expression<bool>? isUrgent,
    Expression<int>? version,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (poNumber != null) 'po_number': poNumber,
      if (supplierId != null) 'supplier_id': supplierId,
      if (facilityId != null) 'facility_id': facilityId,
      if (facilityName != null) 'facility_name': facilityName,
      if (materialId != null) 'material_id': materialId,
      if (orderedQuantity != null) 'ordered_quantity': orderedQuantity,
      if (unit != null) 'unit': unit,
      if (requiredByDate != null) 'required_by_date': requiredByDate,
      if (issuedDate != null) 'issued_date': issuedDate,
      if (packingInstructionId != null)
        'packing_instruction_id': packingInstructionId,
      if (status != null) 'status': status,
      if (isUrgent != null) 'is_urgent': isUrgent,
      if (version != null) 'version': version,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PurchaseOrdersTableCompanion copyWith({
    Value<String>? id,
    Value<String>? poNumber,
    Value<String>? supplierId,
    Value<String>? facilityId,
    Value<String>? facilityName,
    Value<String>? materialId,
    Value<int>? orderedQuantity,
    Value<String>? unit,
    Value<DateTime>? requiredByDate,
    Value<DateTime>? issuedDate,
    Value<String>? packingInstructionId,
    Value<String>? status,
    Value<bool>? isUrgent,
    Value<int>? version,
    Value<DateTime>? updatedAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return PurchaseOrdersTableCompanion(
      id: id ?? this.id,
      poNumber: poNumber ?? this.poNumber,
      supplierId: supplierId ?? this.supplierId,
      facilityId: facilityId ?? this.facilityId,
      facilityName: facilityName ?? this.facilityName,
      materialId: materialId ?? this.materialId,
      orderedQuantity: orderedQuantity ?? this.orderedQuantity,
      unit: unit ?? this.unit,
      requiredByDate: requiredByDate ?? this.requiredByDate,
      issuedDate: issuedDate ?? this.issuedDate,
      packingInstructionId: packingInstructionId ?? this.packingInstructionId,
      status: status ?? this.status,
      isUrgent: isUrgent ?? this.isUrgent,
      version: version ?? this.version,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (poNumber.present) {
      map['po_number'] = Variable<String>(poNumber.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (facilityId.present) {
      map['facility_id'] = Variable<String>(facilityId.value);
    }
    if (facilityName.present) {
      map['facility_name'] = Variable<String>(facilityName.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (orderedQuantity.present) {
      map['ordered_quantity'] = Variable<int>(orderedQuantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (requiredByDate.present) {
      map['required_by_date'] = Variable<DateTime>(requiredByDate.value);
    }
    if (issuedDate.present) {
      map['issued_date'] = Variable<DateTime>(issuedDate.value);
    }
    if (packingInstructionId.present) {
      map['packing_instruction_id'] = Variable<String>(
        packingInstructionId.value,
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isUrgent.present) {
      map['is_urgent'] = Variable<bool>(isUrgent.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseOrdersTableCompanion(')
          ..write('id: $id, ')
          ..write('poNumber: $poNumber, ')
          ..write('supplierId: $supplierId, ')
          ..write('facilityId: $facilityId, ')
          ..write('facilityName: $facilityName, ')
          ..write('materialId: $materialId, ')
          ..write('orderedQuantity: $orderedQuantity, ')
          ..write('unit: $unit, ')
          ..write('requiredByDate: $requiredByDate, ')
          ..write('issuedDate: $issuedDate, ')
          ..write('packingInstructionId: $packingInstructionId, ')
          ..write('status: $status, ')
          ..write('isUrgent: $isUrgent, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PackingAcknowledgementsTableTable extends PackingAcknowledgementsTable
    with
        TableInfo<
          $PackingAcknowledgementsTableTable,
          PackingAcknowledgementRow
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PackingAcknowledgementsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _instructionIdMeta = const VerificationMeta(
    'instructionId',
  );
  @override
  late final GeneratedColumn<String> instructionId = GeneratedColumn<String>(
    'instruction_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES packing_instructions_table (id)',
    ),
  );
  static const VerificationMeta _poIdMeta = const VerificationMeta('poId');
  @override
  late final GeneratedColumn<String> poId = GeneratedColumn<String>(
    'po_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES purchase_orders_table (id)',
    ),
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers_table (id)',
    ),
  );
  static const VerificationMeta _acknowledgedByMeta = const VerificationMeta(
    'acknowledgedBy',
  );
  @override
  late final GeneratedColumn<String> acknowledgedBy = GeneratedColumn<String>(
    'acknowledged_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acknowledgedAtMeta = const VerificationMeta(
    'acknowledgedAt',
  );
  @override
  late final GeneratedColumn<DateTime> acknowledgedAt =
      GeneratedColumn<DateTime>(
        'acknowledged_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _revisionAcknowledgedMeta =
      const VerificationMeta('revisionAcknowledged');
  @override
  late final GeneratedColumn<String> revisionAcknowledged =
      GeneratedColumn<String>(
        'revision_acknowledged',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_create'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    eventId,
    instructionId,
    poId,
    supplierId,
    acknowledgedBy,
    acknowledgedAt,
    revisionAcknowledged,
    notes,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'packing_acknowledgements_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PackingAcknowledgementRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('instruction_id')) {
      context.handle(
        _instructionIdMeta,
        instructionId.isAcceptableOrUnknown(
          data['instruction_id']!,
          _instructionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instructionIdMeta);
    }
    if (data.containsKey('po_id')) {
      context.handle(
        _poIdMeta,
        poId.isAcceptableOrUnknown(data['po_id']!, _poIdMeta),
      );
    } else if (isInserting) {
      context.missing(_poIdMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('acknowledged_by')) {
      context.handle(
        _acknowledgedByMeta,
        acknowledgedBy.isAcceptableOrUnknown(
          data['acknowledged_by']!,
          _acknowledgedByMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acknowledgedByMeta);
    }
    if (data.containsKey('acknowledged_at')) {
      context.handle(
        _acknowledgedAtMeta,
        acknowledgedAt.isAcceptableOrUnknown(
          data['acknowledged_at']!,
          _acknowledgedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acknowledgedAtMeta);
    }
    if (data.containsKey('revision_acknowledged')) {
      context.handle(
        _revisionAcknowledgedMeta,
        revisionAcknowledged.isAcceptableOrUnknown(
          data['revision_acknowledged']!,
          _revisionAcknowledgedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_revisionAcknowledgedMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {poId, instructionId, revisionAcknowledged},
  ];
  @override
  PackingAcknowledgementRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PackingAcknowledgementRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      eventId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}event_id'],
          )!,
      instructionId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}instruction_id'],
          )!,
      poId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}po_id'],
          )!,
      supplierId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}supplier_id'],
          )!,
      acknowledgedBy:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}acknowledged_by'],
          )!,
      acknowledgedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}acknowledged_at'],
          )!,
      revisionAcknowledged:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}revision_acknowledged'],
          )!,
      notes:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}notes'],
          )!,
      syncStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_status'],
          )!,
    );
  }

  @override
  $PackingAcknowledgementsTableTable createAlias(String alias) {
    return $PackingAcknowledgementsTableTable(attachedDatabase, alias);
  }
}

class PackingAcknowledgementRow extends DataClass
    implements Insertable<PackingAcknowledgementRow> {
  final String id;
  final String eventId;
  final String instructionId;
  final String poId;
  final String supplierId;
  final String acknowledgedBy;
  final DateTime acknowledgedAt;
  final String revisionAcknowledged;
  final String notes;
  final String syncStatus;
  const PackingAcknowledgementRow({
    required this.id,
    required this.eventId,
    required this.instructionId,
    required this.poId,
    required this.supplierId,
    required this.acknowledgedBy,
    required this.acknowledgedAt,
    required this.revisionAcknowledged,
    required this.notes,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['event_id'] = Variable<String>(eventId);
    map['instruction_id'] = Variable<String>(instructionId);
    map['po_id'] = Variable<String>(poId);
    map['supplier_id'] = Variable<String>(supplierId);
    map['acknowledged_by'] = Variable<String>(acknowledgedBy);
    map['acknowledged_at'] = Variable<DateTime>(acknowledgedAt);
    map['revision_acknowledged'] = Variable<String>(revisionAcknowledged);
    map['notes'] = Variable<String>(notes);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  PackingAcknowledgementsTableCompanion toCompanion(bool nullToAbsent) {
    return PackingAcknowledgementsTableCompanion(
      id: Value(id),
      eventId: Value(eventId),
      instructionId: Value(instructionId),
      poId: Value(poId),
      supplierId: Value(supplierId),
      acknowledgedBy: Value(acknowledgedBy),
      acknowledgedAt: Value(acknowledgedAt),
      revisionAcknowledged: Value(revisionAcknowledged),
      notes: Value(notes),
      syncStatus: Value(syncStatus),
    );
  }

  factory PackingAcknowledgementRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PackingAcknowledgementRow(
      id: serializer.fromJson<String>(json['id']),
      eventId: serializer.fromJson<String>(json['eventId']),
      instructionId: serializer.fromJson<String>(json['instructionId']),
      poId: serializer.fromJson<String>(json['poId']),
      supplierId: serializer.fromJson<String>(json['supplierId']),
      acknowledgedBy: serializer.fromJson<String>(json['acknowledgedBy']),
      acknowledgedAt: serializer.fromJson<DateTime>(json['acknowledgedAt']),
      revisionAcknowledged: serializer.fromJson<String>(
        json['revisionAcknowledged'],
      ),
      notes: serializer.fromJson<String>(json['notes']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'eventId': serializer.toJson<String>(eventId),
      'instructionId': serializer.toJson<String>(instructionId),
      'poId': serializer.toJson<String>(poId),
      'supplierId': serializer.toJson<String>(supplierId),
      'acknowledgedBy': serializer.toJson<String>(acknowledgedBy),
      'acknowledgedAt': serializer.toJson<DateTime>(acknowledgedAt),
      'revisionAcknowledged': serializer.toJson<String>(revisionAcknowledged),
      'notes': serializer.toJson<String>(notes),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  PackingAcknowledgementRow copyWith({
    String? id,
    String? eventId,
    String? instructionId,
    String? poId,
    String? supplierId,
    String? acknowledgedBy,
    DateTime? acknowledgedAt,
    String? revisionAcknowledged,
    String? notes,
    String? syncStatus,
  }) => PackingAcknowledgementRow(
    id: id ?? this.id,
    eventId: eventId ?? this.eventId,
    instructionId: instructionId ?? this.instructionId,
    poId: poId ?? this.poId,
    supplierId: supplierId ?? this.supplierId,
    acknowledgedBy: acknowledgedBy ?? this.acknowledgedBy,
    acknowledgedAt: acknowledgedAt ?? this.acknowledgedAt,
    revisionAcknowledged: revisionAcknowledged ?? this.revisionAcknowledged,
    notes: notes ?? this.notes,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  PackingAcknowledgementRow copyWithCompanion(
    PackingAcknowledgementsTableCompanion data,
  ) {
    return PackingAcknowledgementRow(
      id: data.id.present ? data.id.value : this.id,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      instructionId:
          data.instructionId.present
              ? data.instructionId.value
              : this.instructionId,
      poId: data.poId.present ? data.poId.value : this.poId,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      acknowledgedBy:
          data.acknowledgedBy.present
              ? data.acknowledgedBy.value
              : this.acknowledgedBy,
      acknowledgedAt:
          data.acknowledgedAt.present
              ? data.acknowledgedAt.value
              : this.acknowledgedAt,
      revisionAcknowledged:
          data.revisionAcknowledged.present
              ? data.revisionAcknowledged.value
              : this.revisionAcknowledged,
      notes: data.notes.present ? data.notes.value : this.notes,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PackingAcknowledgementRow(')
          ..write('id: $id, ')
          ..write('eventId: $eventId, ')
          ..write('instructionId: $instructionId, ')
          ..write('poId: $poId, ')
          ..write('supplierId: $supplierId, ')
          ..write('acknowledgedBy: $acknowledgedBy, ')
          ..write('acknowledgedAt: $acknowledgedAt, ')
          ..write('revisionAcknowledged: $revisionAcknowledged, ')
          ..write('notes: $notes, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    eventId,
    instructionId,
    poId,
    supplierId,
    acknowledgedBy,
    acknowledgedAt,
    revisionAcknowledged,
    notes,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PackingAcknowledgementRow &&
          other.id == this.id &&
          other.eventId == this.eventId &&
          other.instructionId == this.instructionId &&
          other.poId == this.poId &&
          other.supplierId == this.supplierId &&
          other.acknowledgedBy == this.acknowledgedBy &&
          other.acknowledgedAt == this.acknowledgedAt &&
          other.revisionAcknowledged == this.revisionAcknowledged &&
          other.notes == this.notes &&
          other.syncStatus == this.syncStatus);
}

class PackingAcknowledgementsTableCompanion
    extends UpdateCompanion<PackingAcknowledgementRow> {
  final Value<String> id;
  final Value<String> eventId;
  final Value<String> instructionId;
  final Value<String> poId;
  final Value<String> supplierId;
  final Value<String> acknowledgedBy;
  final Value<DateTime> acknowledgedAt;
  final Value<String> revisionAcknowledged;
  final Value<String> notes;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const PackingAcknowledgementsTableCompanion({
    this.id = const Value.absent(),
    this.eventId = const Value.absent(),
    this.instructionId = const Value.absent(),
    this.poId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.acknowledgedBy = const Value.absent(),
    this.acknowledgedAt = const Value.absent(),
    this.revisionAcknowledged = const Value.absent(),
    this.notes = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PackingAcknowledgementsTableCompanion.insert({
    required String id,
    required String eventId,
    required String instructionId,
    required String poId,
    required String supplierId,
    required String acknowledgedBy,
    required DateTime acknowledgedAt,
    required String revisionAcknowledged,
    this.notes = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       eventId = Value(eventId),
       instructionId = Value(instructionId),
       poId = Value(poId),
       supplierId = Value(supplierId),
       acknowledgedBy = Value(acknowledgedBy),
       acknowledgedAt = Value(acknowledgedAt),
       revisionAcknowledged = Value(revisionAcknowledged);
  static Insertable<PackingAcknowledgementRow> custom({
    Expression<String>? id,
    Expression<String>? eventId,
    Expression<String>? instructionId,
    Expression<String>? poId,
    Expression<String>? supplierId,
    Expression<String>? acknowledgedBy,
    Expression<DateTime>? acknowledgedAt,
    Expression<String>? revisionAcknowledged,
    Expression<String>? notes,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (eventId != null) 'event_id': eventId,
      if (instructionId != null) 'instruction_id': instructionId,
      if (poId != null) 'po_id': poId,
      if (supplierId != null) 'supplier_id': supplierId,
      if (acknowledgedBy != null) 'acknowledged_by': acknowledgedBy,
      if (acknowledgedAt != null) 'acknowledged_at': acknowledgedAt,
      if (revisionAcknowledged != null)
        'revision_acknowledged': revisionAcknowledged,
      if (notes != null) 'notes': notes,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PackingAcknowledgementsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? eventId,
    Value<String>? instructionId,
    Value<String>? poId,
    Value<String>? supplierId,
    Value<String>? acknowledgedBy,
    Value<DateTime>? acknowledgedAt,
    Value<String>? revisionAcknowledged,
    Value<String>? notes,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return PackingAcknowledgementsTableCompanion(
      id: id ?? this.id,
      eventId: eventId ?? this.eventId,
      instructionId: instructionId ?? this.instructionId,
      poId: poId ?? this.poId,
      supplierId: supplierId ?? this.supplierId,
      acknowledgedBy: acknowledgedBy ?? this.acknowledgedBy,
      acknowledgedAt: acknowledgedAt ?? this.acknowledgedAt,
      revisionAcknowledged: revisionAcknowledged ?? this.revisionAcknowledged,
      notes: notes ?? this.notes,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (instructionId.present) {
      map['instruction_id'] = Variable<String>(instructionId.value);
    }
    if (poId.present) {
      map['po_id'] = Variable<String>(poId.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (acknowledgedBy.present) {
      map['acknowledged_by'] = Variable<String>(acknowledgedBy.value);
    }
    if (acknowledgedAt.present) {
      map['acknowledged_at'] = Variable<DateTime>(acknowledgedAt.value);
    }
    if (revisionAcknowledged.present) {
      map['revision_acknowledged'] = Variable<String>(
        revisionAcknowledged.value,
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PackingAcknowledgementsTableCompanion(')
          ..write('id: $id, ')
          ..write('eventId: $eventId, ')
          ..write('instructionId: $instructionId, ')
          ..write('poId: $poId, ')
          ..write('supplierId: $supplierId, ')
          ..write('acknowledgedBy: $acknowledgedBy, ')
          ..write('acknowledgedAt: $acknowledgedAt, ')
          ..write('revisionAcknowledged: $revisionAcknowledged, ')
          ..write('notes: $notes, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShipmentsTableTable extends ShipmentsTable
    with TableInfo<$ShipmentsTableTable, ShipmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShipmentsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shipmentRefMeta = const VerificationMeta(
    'shipmentRef',
  );
  @override
  late final GeneratedColumn<String> shipmentRef = GeneratedColumn<String>(
    'shipment_ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _poIdMeta = const VerificationMeta('poId');
  @override
  late final GeneratedColumn<String> poId = GeneratedColumn<String>(
    'po_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES purchase_orders_table (id)',
    ),
  );
  static const VerificationMeta _poNumberMeta = const VerificationMeta(
    'poNumber',
  );
  @override
  late final GeneratedColumn<String> poNumber = GeneratedColumn<String>(
    'po_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers_table (id)',
    ),
  );
  static const VerificationMeta _facilityIdMeta = const VerificationMeta(
    'facilityId',
  );
  @override
  late final GeneratedColumn<String> facilityId = GeneratedColumn<String>(
    'facility_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _destinationFacilityMeta =
      const VerificationMeta('destinationFacility');
  @override
  late final GeneratedColumn<String> destinationFacility =
      GeneratedColumn<String>(
        'destination_facility',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _stageMeta = const VerificationMeta('stage');
  @override
  late final GeneratedColumn<String> stage = GeneratedColumn<String>(
    'stage',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('dispatched'),
  );
  static const VerificationMeta _dispatchDateMeta = const VerificationMeta(
    'dispatchDate',
  );
  @override
  late final GeneratedColumn<DateTime> dispatchDate = GeneratedColumn<DateTime>(
    'dispatch_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedDeliveryDateMeta =
      const VerificationMeta('expectedDeliveryDate');
  @override
  late final GeneratedColumn<DateTime> expectedDeliveryDate =
      GeneratedColumn<DateTime>(
        'expected_delivery_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _actualArrivalDateMeta = const VerificationMeta(
    'actualArrivalDate',
  );
  @override
  late final GeneratedColumn<DateTime> actualArrivalDate =
      GeneratedColumn<DateTime>(
        'actual_arrival_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _carrierNameMeta = const VerificationMeta(
    'carrierName',
  );
  @override
  late final GeneratedColumn<String> carrierName = GeneratedColumn<String>(
    'carrier_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleNumberMeta = const VerificationMeta(
    'vehicleNumber',
  );
  @override
  late final GeneratedColumn<String> vehicleNumber = GeneratedColumn<String>(
    'vehicle_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _driverNameMeta = const VerificationMeta(
    'driverName',
  );
  @override
  late final GeneratedColumn<String> driverName = GeneratedColumn<String>(
    'driver_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _driverPhoneMeta = const VerificationMeta(
    'driverPhone',
  );
  @override
  late final GeneratedColumn<String> driverPhone = GeneratedColumn<String>(
    'driver_phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dockBayMeta = const VerificationMeta(
    'dockBay',
  );
  @override
  late final GeneratedColumn<String> dockBay = GeneratedColumn<String>(
    'dock_bay',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proofOfDeliveryRefMeta =
      const VerificationMeta('proofOfDeliveryRef');
  @override
  late final GeneratedColumn<String> proofOfDeliveryRef =
      GeneratedColumn<String>(
        'proof_of_delivery_ref',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _proofOfDeliveryNoteMeta =
      const VerificationMeta('proofOfDeliveryNote');
  @override
  late final GeneratedColumn<String> proofOfDeliveryNote =
      GeneratedColumn<String>(
        'proof_of_delivery_note',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isDelayedMeta = const VerificationMeta(
    'isDelayed',
  );
  @override
  late final GeneratedColumn<bool> isDelayed = GeneratedColumn<bool>(
    'is_delayed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_delayed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _delayReasonMeta = const VerificationMeta(
    'delayReason',
  );
  @override
  late final GeneratedColumn<String> delayReason = GeneratedColumn<String>(
    'delay_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _materialIdMeta = const VerificationMeta(
    'materialId',
  );
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
    'material_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES materials_table (id)',
    ),
  );
  static const VerificationMeta _expectedQuantityMeta = const VerificationMeta(
    'expectedQuantity',
  );
  @override
  late final GeneratedColumn<int> expectedQuantity = GeneratedColumn<int>(
    'expected_quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dispatchedQuantityMeta =
      const VerificationMeta('dispatchedQuantity');
  @override
  late final GeneratedColumn<int> dispatchedQuantity = GeneratedColumn<int>(
    'dispatched_quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acceptedQuantityMeta = const VerificationMeta(
    'acceptedQuantity',
  );
  @override
  late final GeneratedColumn<int> acceptedQuantity = GeneratedColumn<int>(
    'accepted_quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _rejectedQuantityMeta = const VerificationMeta(
    'rejectedQuantity',
  );
  @override
  late final GeneratedColumn<int> rejectedQuantity = GeneratedColumn<int>(
    'rejected_quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packageCountMeta = const VerificationMeta(
    'packageCount',
  );
  @override
  late final GeneratedColumn<int> packageCount = GeneratedColumn<int>(
    'package_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qrIdentifierMeta = const VerificationMeta(
    'qrIdentifier',
  );
  @override
  late final GeneratedColumn<String> qrIdentifier = GeneratedColumn<String>(
    'qr_identifier',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    shipmentRef,
    poId,
    poNumber,
    supplierId,
    facilityId,
    destinationFacility,
    stage,
    dispatchDate,
    expectedDeliveryDate,
    actualArrivalDate,
    carrierName,
    vehicleNumber,
    driverName,
    driverPhone,
    dockBay,
    proofOfDeliveryRef,
    proofOfDeliveryNote,
    isDelayed,
    delayReason,
    materialId,
    expectedQuantity,
    dispatchedQuantity,
    acceptedQuantity,
    rejectedQuantity,
    unit,
    packageCount,
    qrIdentifier,
    version,
    updatedAt,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shipments_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShipmentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('shipment_ref')) {
      context.handle(
        _shipmentRefMeta,
        shipmentRef.isAcceptableOrUnknown(
          data['shipment_ref']!,
          _shipmentRefMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shipmentRefMeta);
    }
    if (data.containsKey('po_id')) {
      context.handle(
        _poIdMeta,
        poId.isAcceptableOrUnknown(data['po_id']!, _poIdMeta),
      );
    } else if (isInserting) {
      context.missing(_poIdMeta);
    }
    if (data.containsKey('po_number')) {
      context.handle(
        _poNumberMeta,
        poNumber.isAcceptableOrUnknown(data['po_number']!, _poNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_poNumberMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('facility_id')) {
      context.handle(
        _facilityIdMeta,
        facilityId.isAcceptableOrUnknown(data['facility_id']!, _facilityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_facilityIdMeta);
    }
    if (data.containsKey('destination_facility')) {
      context.handle(
        _destinationFacilityMeta,
        destinationFacility.isAcceptableOrUnknown(
          data['destination_facility']!,
          _destinationFacilityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_destinationFacilityMeta);
    }
    if (data.containsKey('stage')) {
      context.handle(
        _stageMeta,
        stage.isAcceptableOrUnknown(data['stage']!, _stageMeta),
      );
    }
    if (data.containsKey('dispatch_date')) {
      context.handle(
        _dispatchDateMeta,
        dispatchDate.isAcceptableOrUnknown(
          data['dispatch_date']!,
          _dispatchDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dispatchDateMeta);
    }
    if (data.containsKey('expected_delivery_date')) {
      context.handle(
        _expectedDeliveryDateMeta,
        expectedDeliveryDate.isAcceptableOrUnknown(
          data['expected_delivery_date']!,
          _expectedDeliveryDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedDeliveryDateMeta);
    }
    if (data.containsKey('actual_arrival_date')) {
      context.handle(
        _actualArrivalDateMeta,
        actualArrivalDate.isAcceptableOrUnknown(
          data['actual_arrival_date']!,
          _actualArrivalDateMeta,
        ),
      );
    }
    if (data.containsKey('carrier_name')) {
      context.handle(
        _carrierNameMeta,
        carrierName.isAcceptableOrUnknown(
          data['carrier_name']!,
          _carrierNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_carrierNameMeta);
    }
    if (data.containsKey('vehicle_number')) {
      context.handle(
        _vehicleNumberMeta,
        vehicleNumber.isAcceptableOrUnknown(
          data['vehicle_number']!,
          _vehicleNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_vehicleNumberMeta);
    }
    if (data.containsKey('driver_name')) {
      context.handle(
        _driverNameMeta,
        driverName.isAcceptableOrUnknown(data['driver_name']!, _driverNameMeta),
      );
    } else if (isInserting) {
      context.missing(_driverNameMeta);
    }
    if (data.containsKey('driver_phone')) {
      context.handle(
        _driverPhoneMeta,
        driverPhone.isAcceptableOrUnknown(
          data['driver_phone']!,
          _driverPhoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_driverPhoneMeta);
    }
    if (data.containsKey('dock_bay')) {
      context.handle(
        _dockBayMeta,
        dockBay.isAcceptableOrUnknown(data['dock_bay']!, _dockBayMeta),
      );
    }
    if (data.containsKey('proof_of_delivery_ref')) {
      context.handle(
        _proofOfDeliveryRefMeta,
        proofOfDeliveryRef.isAcceptableOrUnknown(
          data['proof_of_delivery_ref']!,
          _proofOfDeliveryRefMeta,
        ),
      );
    }
    if (data.containsKey('proof_of_delivery_note')) {
      context.handle(
        _proofOfDeliveryNoteMeta,
        proofOfDeliveryNote.isAcceptableOrUnknown(
          data['proof_of_delivery_note']!,
          _proofOfDeliveryNoteMeta,
        ),
      );
    }
    if (data.containsKey('is_delayed')) {
      context.handle(
        _isDelayedMeta,
        isDelayed.isAcceptableOrUnknown(data['is_delayed']!, _isDelayedMeta),
      );
    }
    if (data.containsKey('delay_reason')) {
      context.handle(
        _delayReasonMeta,
        delayReason.isAcceptableOrUnknown(
          data['delay_reason']!,
          _delayReasonMeta,
        ),
      );
    }
    if (data.containsKey('material_id')) {
      context.handle(
        _materialIdMeta,
        materialId.isAcceptableOrUnknown(data['material_id']!, _materialIdMeta),
      );
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('expected_quantity')) {
      context.handle(
        _expectedQuantityMeta,
        expectedQuantity.isAcceptableOrUnknown(
          data['expected_quantity']!,
          _expectedQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedQuantityMeta);
    }
    if (data.containsKey('dispatched_quantity')) {
      context.handle(
        _dispatchedQuantityMeta,
        dispatchedQuantity.isAcceptableOrUnknown(
          data['dispatched_quantity']!,
          _dispatchedQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dispatchedQuantityMeta);
    }
    if (data.containsKey('accepted_quantity')) {
      context.handle(
        _acceptedQuantityMeta,
        acceptedQuantity.isAcceptableOrUnknown(
          data['accepted_quantity']!,
          _acceptedQuantityMeta,
        ),
      );
    }
    if (data.containsKey('rejected_quantity')) {
      context.handle(
        _rejectedQuantityMeta,
        rejectedQuantity.isAcceptableOrUnknown(
          data['rejected_quantity']!,
          _rejectedQuantityMeta,
        ),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('package_count')) {
      context.handle(
        _packageCountMeta,
        packageCount.isAcceptableOrUnknown(
          data['package_count']!,
          _packageCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageCountMeta);
    }
    if (data.containsKey('qr_identifier')) {
      context.handle(
        _qrIdentifierMeta,
        qrIdentifier.isAcceptableOrUnknown(
          data['qr_identifier']!,
          _qrIdentifierMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_qrIdentifierMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShipmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShipmentRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      shipmentRef:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}shipment_ref'],
          )!,
      poId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}po_id'],
          )!,
      poNumber:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}po_number'],
          )!,
      supplierId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}supplier_id'],
          )!,
      facilityId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}facility_id'],
          )!,
      destinationFacility:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}destination_facility'],
          )!,
      stage:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}stage'],
          )!,
      dispatchDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}dispatch_date'],
          )!,
      expectedDeliveryDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}expected_delivery_date'],
          )!,
      actualArrivalDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actual_arrival_date'],
      ),
      carrierName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}carrier_name'],
          )!,
      vehicleNumber:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}vehicle_number'],
          )!,
      driverName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}driver_name'],
          )!,
      driverPhone:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}driver_phone'],
          )!,
      dockBay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dock_bay'],
      ),
      proofOfDeliveryRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}proof_of_delivery_ref'],
      ),
      proofOfDeliveryNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}proof_of_delivery_note'],
      ),
      isDelayed:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_delayed'],
          )!,
      delayReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delay_reason'],
      ),
      materialId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}material_id'],
          )!,
      expectedQuantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}expected_quantity'],
          )!,
      dispatchedQuantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}dispatched_quantity'],
          )!,
      acceptedQuantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}accepted_quantity'],
          )!,
      rejectedQuantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}rejected_quantity'],
          )!,
      unit:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}unit'],
          )!,
      packageCount:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}package_count'],
          )!,
      qrIdentifier:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}qr_identifier'],
          )!,
      version:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}version'],
          )!,
      updatedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}updated_at'],
          )!,
      syncStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_status'],
          )!,
    );
  }

  @override
  $ShipmentsTableTable createAlias(String alias) {
    return $ShipmentsTableTable(attachedDatabase, alias);
  }
}

class ShipmentRow extends DataClass implements Insertable<ShipmentRow> {
  final String id;
  final String shipmentRef;
  final String poId;
  final String poNumber;
  final String supplierId;
  final String facilityId;
  final String destinationFacility;
  final String stage;
  final DateTime dispatchDate;
  final DateTime expectedDeliveryDate;
  final DateTime? actualArrivalDate;
  final String carrierName;
  final String vehicleNumber;
  final String driverName;
  final String driverPhone;
  final String? dockBay;
  final String? proofOfDeliveryRef;
  final String? proofOfDeliveryNote;
  final bool isDelayed;
  final String? delayReason;
  final String materialId;
  final int expectedQuantity;
  final int dispatchedQuantity;
  final int acceptedQuantity;
  final int rejectedQuantity;
  final String unit;
  final int packageCount;
  final String qrIdentifier;
  final int version;
  final DateTime updatedAt;
  final String syncStatus;
  const ShipmentRow({
    required this.id,
    required this.shipmentRef,
    required this.poId,
    required this.poNumber,
    required this.supplierId,
    required this.facilityId,
    required this.destinationFacility,
    required this.stage,
    required this.dispatchDate,
    required this.expectedDeliveryDate,
    this.actualArrivalDate,
    required this.carrierName,
    required this.vehicleNumber,
    required this.driverName,
    required this.driverPhone,
    this.dockBay,
    this.proofOfDeliveryRef,
    this.proofOfDeliveryNote,
    required this.isDelayed,
    this.delayReason,
    required this.materialId,
    required this.expectedQuantity,
    required this.dispatchedQuantity,
    required this.acceptedQuantity,
    required this.rejectedQuantity,
    required this.unit,
    required this.packageCount,
    required this.qrIdentifier,
    required this.version,
    required this.updatedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['shipment_ref'] = Variable<String>(shipmentRef);
    map['po_id'] = Variable<String>(poId);
    map['po_number'] = Variable<String>(poNumber);
    map['supplier_id'] = Variable<String>(supplierId);
    map['facility_id'] = Variable<String>(facilityId);
    map['destination_facility'] = Variable<String>(destinationFacility);
    map['stage'] = Variable<String>(stage);
    map['dispatch_date'] = Variable<DateTime>(dispatchDate);
    map['expected_delivery_date'] = Variable<DateTime>(expectedDeliveryDate);
    if (!nullToAbsent || actualArrivalDate != null) {
      map['actual_arrival_date'] = Variable<DateTime>(actualArrivalDate);
    }
    map['carrier_name'] = Variable<String>(carrierName);
    map['vehicle_number'] = Variable<String>(vehicleNumber);
    map['driver_name'] = Variable<String>(driverName);
    map['driver_phone'] = Variable<String>(driverPhone);
    if (!nullToAbsent || dockBay != null) {
      map['dock_bay'] = Variable<String>(dockBay);
    }
    if (!nullToAbsent || proofOfDeliveryRef != null) {
      map['proof_of_delivery_ref'] = Variable<String>(proofOfDeliveryRef);
    }
    if (!nullToAbsent || proofOfDeliveryNote != null) {
      map['proof_of_delivery_note'] = Variable<String>(proofOfDeliveryNote);
    }
    map['is_delayed'] = Variable<bool>(isDelayed);
    if (!nullToAbsent || delayReason != null) {
      map['delay_reason'] = Variable<String>(delayReason);
    }
    map['material_id'] = Variable<String>(materialId);
    map['expected_quantity'] = Variable<int>(expectedQuantity);
    map['dispatched_quantity'] = Variable<int>(dispatchedQuantity);
    map['accepted_quantity'] = Variable<int>(acceptedQuantity);
    map['rejected_quantity'] = Variable<int>(rejectedQuantity);
    map['unit'] = Variable<String>(unit);
    map['package_count'] = Variable<int>(packageCount);
    map['qr_identifier'] = Variable<String>(qrIdentifier);
    map['version'] = Variable<int>(version);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  ShipmentsTableCompanion toCompanion(bool nullToAbsent) {
    return ShipmentsTableCompanion(
      id: Value(id),
      shipmentRef: Value(shipmentRef),
      poId: Value(poId),
      poNumber: Value(poNumber),
      supplierId: Value(supplierId),
      facilityId: Value(facilityId),
      destinationFacility: Value(destinationFacility),
      stage: Value(stage),
      dispatchDate: Value(dispatchDate),
      expectedDeliveryDate: Value(expectedDeliveryDate),
      actualArrivalDate:
          actualArrivalDate == null && nullToAbsent
              ? const Value.absent()
              : Value(actualArrivalDate),
      carrierName: Value(carrierName),
      vehicleNumber: Value(vehicleNumber),
      driverName: Value(driverName),
      driverPhone: Value(driverPhone),
      dockBay:
          dockBay == null && nullToAbsent
              ? const Value.absent()
              : Value(dockBay),
      proofOfDeliveryRef:
          proofOfDeliveryRef == null && nullToAbsent
              ? const Value.absent()
              : Value(proofOfDeliveryRef),
      proofOfDeliveryNote:
          proofOfDeliveryNote == null && nullToAbsent
              ? const Value.absent()
              : Value(proofOfDeliveryNote),
      isDelayed: Value(isDelayed),
      delayReason:
          delayReason == null && nullToAbsent
              ? const Value.absent()
              : Value(delayReason),
      materialId: Value(materialId),
      expectedQuantity: Value(expectedQuantity),
      dispatchedQuantity: Value(dispatchedQuantity),
      acceptedQuantity: Value(acceptedQuantity),
      rejectedQuantity: Value(rejectedQuantity),
      unit: Value(unit),
      packageCount: Value(packageCount),
      qrIdentifier: Value(qrIdentifier),
      version: Value(version),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory ShipmentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShipmentRow(
      id: serializer.fromJson<String>(json['id']),
      shipmentRef: serializer.fromJson<String>(json['shipmentRef']),
      poId: serializer.fromJson<String>(json['poId']),
      poNumber: serializer.fromJson<String>(json['poNumber']),
      supplierId: serializer.fromJson<String>(json['supplierId']),
      facilityId: serializer.fromJson<String>(json['facilityId']),
      destinationFacility: serializer.fromJson<String>(
        json['destinationFacility'],
      ),
      stage: serializer.fromJson<String>(json['stage']),
      dispatchDate: serializer.fromJson<DateTime>(json['dispatchDate']),
      expectedDeliveryDate: serializer.fromJson<DateTime>(
        json['expectedDeliveryDate'],
      ),
      actualArrivalDate: serializer.fromJson<DateTime?>(
        json['actualArrivalDate'],
      ),
      carrierName: serializer.fromJson<String>(json['carrierName']),
      vehicleNumber: serializer.fromJson<String>(json['vehicleNumber']),
      driverName: serializer.fromJson<String>(json['driverName']),
      driverPhone: serializer.fromJson<String>(json['driverPhone']),
      dockBay: serializer.fromJson<String?>(json['dockBay']),
      proofOfDeliveryRef: serializer.fromJson<String?>(
        json['proofOfDeliveryRef'],
      ),
      proofOfDeliveryNote: serializer.fromJson<String?>(
        json['proofOfDeliveryNote'],
      ),
      isDelayed: serializer.fromJson<bool>(json['isDelayed']),
      delayReason: serializer.fromJson<String?>(json['delayReason']),
      materialId: serializer.fromJson<String>(json['materialId']),
      expectedQuantity: serializer.fromJson<int>(json['expectedQuantity']),
      dispatchedQuantity: serializer.fromJson<int>(json['dispatchedQuantity']),
      acceptedQuantity: serializer.fromJson<int>(json['acceptedQuantity']),
      rejectedQuantity: serializer.fromJson<int>(json['rejectedQuantity']),
      unit: serializer.fromJson<String>(json['unit']),
      packageCount: serializer.fromJson<int>(json['packageCount']),
      qrIdentifier: serializer.fromJson<String>(json['qrIdentifier']),
      version: serializer.fromJson<int>(json['version']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'shipmentRef': serializer.toJson<String>(shipmentRef),
      'poId': serializer.toJson<String>(poId),
      'poNumber': serializer.toJson<String>(poNumber),
      'supplierId': serializer.toJson<String>(supplierId),
      'facilityId': serializer.toJson<String>(facilityId),
      'destinationFacility': serializer.toJson<String>(destinationFacility),
      'stage': serializer.toJson<String>(stage),
      'dispatchDate': serializer.toJson<DateTime>(dispatchDate),
      'expectedDeliveryDate': serializer.toJson<DateTime>(expectedDeliveryDate),
      'actualArrivalDate': serializer.toJson<DateTime?>(actualArrivalDate),
      'carrierName': serializer.toJson<String>(carrierName),
      'vehicleNumber': serializer.toJson<String>(vehicleNumber),
      'driverName': serializer.toJson<String>(driverName),
      'driverPhone': serializer.toJson<String>(driverPhone),
      'dockBay': serializer.toJson<String?>(dockBay),
      'proofOfDeliveryRef': serializer.toJson<String?>(proofOfDeliveryRef),
      'proofOfDeliveryNote': serializer.toJson<String?>(proofOfDeliveryNote),
      'isDelayed': serializer.toJson<bool>(isDelayed),
      'delayReason': serializer.toJson<String?>(delayReason),
      'materialId': serializer.toJson<String>(materialId),
      'expectedQuantity': serializer.toJson<int>(expectedQuantity),
      'dispatchedQuantity': serializer.toJson<int>(dispatchedQuantity),
      'acceptedQuantity': serializer.toJson<int>(acceptedQuantity),
      'rejectedQuantity': serializer.toJson<int>(rejectedQuantity),
      'unit': serializer.toJson<String>(unit),
      'packageCount': serializer.toJson<int>(packageCount),
      'qrIdentifier': serializer.toJson<String>(qrIdentifier),
      'version': serializer.toJson<int>(version),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  ShipmentRow copyWith({
    String? id,
    String? shipmentRef,
    String? poId,
    String? poNumber,
    String? supplierId,
    String? facilityId,
    String? destinationFacility,
    String? stage,
    DateTime? dispatchDate,
    DateTime? expectedDeliveryDate,
    Value<DateTime?> actualArrivalDate = const Value.absent(),
    String? carrierName,
    String? vehicleNumber,
    String? driverName,
    String? driverPhone,
    Value<String?> dockBay = const Value.absent(),
    Value<String?> proofOfDeliveryRef = const Value.absent(),
    Value<String?> proofOfDeliveryNote = const Value.absent(),
    bool? isDelayed,
    Value<String?> delayReason = const Value.absent(),
    String? materialId,
    int? expectedQuantity,
    int? dispatchedQuantity,
    int? acceptedQuantity,
    int? rejectedQuantity,
    String? unit,
    int? packageCount,
    String? qrIdentifier,
    int? version,
    DateTime? updatedAt,
    String? syncStatus,
  }) => ShipmentRow(
    id: id ?? this.id,
    shipmentRef: shipmentRef ?? this.shipmentRef,
    poId: poId ?? this.poId,
    poNumber: poNumber ?? this.poNumber,
    supplierId: supplierId ?? this.supplierId,
    facilityId: facilityId ?? this.facilityId,
    destinationFacility: destinationFacility ?? this.destinationFacility,
    stage: stage ?? this.stage,
    dispatchDate: dispatchDate ?? this.dispatchDate,
    expectedDeliveryDate: expectedDeliveryDate ?? this.expectedDeliveryDate,
    actualArrivalDate:
        actualArrivalDate.present
            ? actualArrivalDate.value
            : this.actualArrivalDate,
    carrierName: carrierName ?? this.carrierName,
    vehicleNumber: vehicleNumber ?? this.vehicleNumber,
    driverName: driverName ?? this.driverName,
    driverPhone: driverPhone ?? this.driverPhone,
    dockBay: dockBay.present ? dockBay.value : this.dockBay,
    proofOfDeliveryRef:
        proofOfDeliveryRef.present
            ? proofOfDeliveryRef.value
            : this.proofOfDeliveryRef,
    proofOfDeliveryNote:
        proofOfDeliveryNote.present
            ? proofOfDeliveryNote.value
            : this.proofOfDeliveryNote,
    isDelayed: isDelayed ?? this.isDelayed,
    delayReason: delayReason.present ? delayReason.value : this.delayReason,
    materialId: materialId ?? this.materialId,
    expectedQuantity: expectedQuantity ?? this.expectedQuantity,
    dispatchedQuantity: dispatchedQuantity ?? this.dispatchedQuantity,
    acceptedQuantity: acceptedQuantity ?? this.acceptedQuantity,
    rejectedQuantity: rejectedQuantity ?? this.rejectedQuantity,
    unit: unit ?? this.unit,
    packageCount: packageCount ?? this.packageCount,
    qrIdentifier: qrIdentifier ?? this.qrIdentifier,
    version: version ?? this.version,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  ShipmentRow copyWithCompanion(ShipmentsTableCompanion data) {
    return ShipmentRow(
      id: data.id.present ? data.id.value : this.id,
      shipmentRef:
          data.shipmentRef.present ? data.shipmentRef.value : this.shipmentRef,
      poId: data.poId.present ? data.poId.value : this.poId,
      poNumber: data.poNumber.present ? data.poNumber.value : this.poNumber,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      facilityId:
          data.facilityId.present ? data.facilityId.value : this.facilityId,
      destinationFacility:
          data.destinationFacility.present
              ? data.destinationFacility.value
              : this.destinationFacility,
      stage: data.stage.present ? data.stage.value : this.stage,
      dispatchDate:
          data.dispatchDate.present
              ? data.dispatchDate.value
              : this.dispatchDate,
      expectedDeliveryDate:
          data.expectedDeliveryDate.present
              ? data.expectedDeliveryDate.value
              : this.expectedDeliveryDate,
      actualArrivalDate:
          data.actualArrivalDate.present
              ? data.actualArrivalDate.value
              : this.actualArrivalDate,
      carrierName:
          data.carrierName.present ? data.carrierName.value : this.carrierName,
      vehicleNumber:
          data.vehicleNumber.present
              ? data.vehicleNumber.value
              : this.vehicleNumber,
      driverName:
          data.driverName.present ? data.driverName.value : this.driverName,
      driverPhone:
          data.driverPhone.present ? data.driverPhone.value : this.driverPhone,
      dockBay: data.dockBay.present ? data.dockBay.value : this.dockBay,
      proofOfDeliveryRef:
          data.proofOfDeliveryRef.present
              ? data.proofOfDeliveryRef.value
              : this.proofOfDeliveryRef,
      proofOfDeliveryNote:
          data.proofOfDeliveryNote.present
              ? data.proofOfDeliveryNote.value
              : this.proofOfDeliveryNote,
      isDelayed: data.isDelayed.present ? data.isDelayed.value : this.isDelayed,
      delayReason:
          data.delayReason.present ? data.delayReason.value : this.delayReason,
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      expectedQuantity:
          data.expectedQuantity.present
              ? data.expectedQuantity.value
              : this.expectedQuantity,
      dispatchedQuantity:
          data.dispatchedQuantity.present
              ? data.dispatchedQuantity.value
              : this.dispatchedQuantity,
      acceptedQuantity:
          data.acceptedQuantity.present
              ? data.acceptedQuantity.value
              : this.acceptedQuantity,
      rejectedQuantity:
          data.rejectedQuantity.present
              ? data.rejectedQuantity.value
              : this.rejectedQuantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      packageCount:
          data.packageCount.present
              ? data.packageCount.value
              : this.packageCount,
      qrIdentifier:
          data.qrIdentifier.present
              ? data.qrIdentifier.value
              : this.qrIdentifier,
      version: data.version.present ? data.version.value : this.version,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShipmentRow(')
          ..write('id: $id, ')
          ..write('shipmentRef: $shipmentRef, ')
          ..write('poId: $poId, ')
          ..write('poNumber: $poNumber, ')
          ..write('supplierId: $supplierId, ')
          ..write('facilityId: $facilityId, ')
          ..write('destinationFacility: $destinationFacility, ')
          ..write('stage: $stage, ')
          ..write('dispatchDate: $dispatchDate, ')
          ..write('expectedDeliveryDate: $expectedDeliveryDate, ')
          ..write('actualArrivalDate: $actualArrivalDate, ')
          ..write('carrierName: $carrierName, ')
          ..write('vehicleNumber: $vehicleNumber, ')
          ..write('driverName: $driverName, ')
          ..write('driverPhone: $driverPhone, ')
          ..write('dockBay: $dockBay, ')
          ..write('proofOfDeliveryRef: $proofOfDeliveryRef, ')
          ..write('proofOfDeliveryNote: $proofOfDeliveryNote, ')
          ..write('isDelayed: $isDelayed, ')
          ..write('delayReason: $delayReason, ')
          ..write('materialId: $materialId, ')
          ..write('expectedQuantity: $expectedQuantity, ')
          ..write('dispatchedQuantity: $dispatchedQuantity, ')
          ..write('acceptedQuantity: $acceptedQuantity, ')
          ..write('rejectedQuantity: $rejectedQuantity, ')
          ..write('unit: $unit, ')
          ..write('packageCount: $packageCount, ')
          ..write('qrIdentifier: $qrIdentifier, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    shipmentRef,
    poId,
    poNumber,
    supplierId,
    facilityId,
    destinationFacility,
    stage,
    dispatchDate,
    expectedDeliveryDate,
    actualArrivalDate,
    carrierName,
    vehicleNumber,
    driverName,
    driverPhone,
    dockBay,
    proofOfDeliveryRef,
    proofOfDeliveryNote,
    isDelayed,
    delayReason,
    materialId,
    expectedQuantity,
    dispatchedQuantity,
    acceptedQuantity,
    rejectedQuantity,
    unit,
    packageCount,
    qrIdentifier,
    version,
    updatedAt,
    syncStatus,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShipmentRow &&
          other.id == this.id &&
          other.shipmentRef == this.shipmentRef &&
          other.poId == this.poId &&
          other.poNumber == this.poNumber &&
          other.supplierId == this.supplierId &&
          other.facilityId == this.facilityId &&
          other.destinationFacility == this.destinationFacility &&
          other.stage == this.stage &&
          other.dispatchDate == this.dispatchDate &&
          other.expectedDeliveryDate == this.expectedDeliveryDate &&
          other.actualArrivalDate == this.actualArrivalDate &&
          other.carrierName == this.carrierName &&
          other.vehicleNumber == this.vehicleNumber &&
          other.driverName == this.driverName &&
          other.driverPhone == this.driverPhone &&
          other.dockBay == this.dockBay &&
          other.proofOfDeliveryRef == this.proofOfDeliveryRef &&
          other.proofOfDeliveryNote == this.proofOfDeliveryNote &&
          other.isDelayed == this.isDelayed &&
          other.delayReason == this.delayReason &&
          other.materialId == this.materialId &&
          other.expectedQuantity == this.expectedQuantity &&
          other.dispatchedQuantity == this.dispatchedQuantity &&
          other.acceptedQuantity == this.acceptedQuantity &&
          other.rejectedQuantity == this.rejectedQuantity &&
          other.unit == this.unit &&
          other.packageCount == this.packageCount &&
          other.qrIdentifier == this.qrIdentifier &&
          other.version == this.version &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus);
}

class ShipmentsTableCompanion extends UpdateCompanion<ShipmentRow> {
  final Value<String> id;
  final Value<String> shipmentRef;
  final Value<String> poId;
  final Value<String> poNumber;
  final Value<String> supplierId;
  final Value<String> facilityId;
  final Value<String> destinationFacility;
  final Value<String> stage;
  final Value<DateTime> dispatchDate;
  final Value<DateTime> expectedDeliveryDate;
  final Value<DateTime?> actualArrivalDate;
  final Value<String> carrierName;
  final Value<String> vehicleNumber;
  final Value<String> driverName;
  final Value<String> driverPhone;
  final Value<String?> dockBay;
  final Value<String?> proofOfDeliveryRef;
  final Value<String?> proofOfDeliveryNote;
  final Value<bool> isDelayed;
  final Value<String?> delayReason;
  final Value<String> materialId;
  final Value<int> expectedQuantity;
  final Value<int> dispatchedQuantity;
  final Value<int> acceptedQuantity;
  final Value<int> rejectedQuantity;
  final Value<String> unit;
  final Value<int> packageCount;
  final Value<String> qrIdentifier;
  final Value<int> version;
  final Value<DateTime> updatedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const ShipmentsTableCompanion({
    this.id = const Value.absent(),
    this.shipmentRef = const Value.absent(),
    this.poId = const Value.absent(),
    this.poNumber = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.facilityId = const Value.absent(),
    this.destinationFacility = const Value.absent(),
    this.stage = const Value.absent(),
    this.dispatchDate = const Value.absent(),
    this.expectedDeliveryDate = const Value.absent(),
    this.actualArrivalDate = const Value.absent(),
    this.carrierName = const Value.absent(),
    this.vehicleNumber = const Value.absent(),
    this.driverName = const Value.absent(),
    this.driverPhone = const Value.absent(),
    this.dockBay = const Value.absent(),
    this.proofOfDeliveryRef = const Value.absent(),
    this.proofOfDeliveryNote = const Value.absent(),
    this.isDelayed = const Value.absent(),
    this.delayReason = const Value.absent(),
    this.materialId = const Value.absent(),
    this.expectedQuantity = const Value.absent(),
    this.dispatchedQuantity = const Value.absent(),
    this.acceptedQuantity = const Value.absent(),
    this.rejectedQuantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.packageCount = const Value.absent(),
    this.qrIdentifier = const Value.absent(),
    this.version = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShipmentsTableCompanion.insert({
    required String id,
    required String shipmentRef,
    required String poId,
    required String poNumber,
    required String supplierId,
    required String facilityId,
    required String destinationFacility,
    this.stage = const Value.absent(),
    required DateTime dispatchDate,
    required DateTime expectedDeliveryDate,
    this.actualArrivalDate = const Value.absent(),
    required String carrierName,
    required String vehicleNumber,
    required String driverName,
    required String driverPhone,
    this.dockBay = const Value.absent(),
    this.proofOfDeliveryRef = const Value.absent(),
    this.proofOfDeliveryNote = const Value.absent(),
    this.isDelayed = const Value.absent(),
    this.delayReason = const Value.absent(),
    required String materialId,
    required int expectedQuantity,
    required int dispatchedQuantity,
    this.acceptedQuantity = const Value.absent(),
    this.rejectedQuantity = const Value.absent(),
    required String unit,
    required int packageCount,
    required String qrIdentifier,
    this.version = const Value.absent(),
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       shipmentRef = Value(shipmentRef),
       poId = Value(poId),
       poNumber = Value(poNumber),
       supplierId = Value(supplierId),
       facilityId = Value(facilityId),
       destinationFacility = Value(destinationFacility),
       dispatchDate = Value(dispatchDate),
       expectedDeliveryDate = Value(expectedDeliveryDate),
       carrierName = Value(carrierName),
       vehicleNumber = Value(vehicleNumber),
       driverName = Value(driverName),
       driverPhone = Value(driverPhone),
       materialId = Value(materialId),
       expectedQuantity = Value(expectedQuantity),
       dispatchedQuantity = Value(dispatchedQuantity),
       unit = Value(unit),
       packageCount = Value(packageCount),
       qrIdentifier = Value(qrIdentifier),
       updatedAt = Value(updatedAt);
  static Insertable<ShipmentRow> custom({
    Expression<String>? id,
    Expression<String>? shipmentRef,
    Expression<String>? poId,
    Expression<String>? poNumber,
    Expression<String>? supplierId,
    Expression<String>? facilityId,
    Expression<String>? destinationFacility,
    Expression<String>? stage,
    Expression<DateTime>? dispatchDate,
    Expression<DateTime>? expectedDeliveryDate,
    Expression<DateTime>? actualArrivalDate,
    Expression<String>? carrierName,
    Expression<String>? vehicleNumber,
    Expression<String>? driverName,
    Expression<String>? driverPhone,
    Expression<String>? dockBay,
    Expression<String>? proofOfDeliveryRef,
    Expression<String>? proofOfDeliveryNote,
    Expression<bool>? isDelayed,
    Expression<String>? delayReason,
    Expression<String>? materialId,
    Expression<int>? expectedQuantity,
    Expression<int>? dispatchedQuantity,
    Expression<int>? acceptedQuantity,
    Expression<int>? rejectedQuantity,
    Expression<String>? unit,
    Expression<int>? packageCount,
    Expression<String>? qrIdentifier,
    Expression<int>? version,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (shipmentRef != null) 'shipment_ref': shipmentRef,
      if (poId != null) 'po_id': poId,
      if (poNumber != null) 'po_number': poNumber,
      if (supplierId != null) 'supplier_id': supplierId,
      if (facilityId != null) 'facility_id': facilityId,
      if (destinationFacility != null)
        'destination_facility': destinationFacility,
      if (stage != null) 'stage': stage,
      if (dispatchDate != null) 'dispatch_date': dispatchDate,
      if (expectedDeliveryDate != null)
        'expected_delivery_date': expectedDeliveryDate,
      if (actualArrivalDate != null) 'actual_arrival_date': actualArrivalDate,
      if (carrierName != null) 'carrier_name': carrierName,
      if (vehicleNumber != null) 'vehicle_number': vehicleNumber,
      if (driverName != null) 'driver_name': driverName,
      if (driverPhone != null) 'driver_phone': driverPhone,
      if (dockBay != null) 'dock_bay': dockBay,
      if (proofOfDeliveryRef != null)
        'proof_of_delivery_ref': proofOfDeliveryRef,
      if (proofOfDeliveryNote != null)
        'proof_of_delivery_note': proofOfDeliveryNote,
      if (isDelayed != null) 'is_delayed': isDelayed,
      if (delayReason != null) 'delay_reason': delayReason,
      if (materialId != null) 'material_id': materialId,
      if (expectedQuantity != null) 'expected_quantity': expectedQuantity,
      if (dispatchedQuantity != null) 'dispatched_quantity': dispatchedQuantity,
      if (acceptedQuantity != null) 'accepted_quantity': acceptedQuantity,
      if (rejectedQuantity != null) 'rejected_quantity': rejectedQuantity,
      if (unit != null) 'unit': unit,
      if (packageCount != null) 'package_count': packageCount,
      if (qrIdentifier != null) 'qr_identifier': qrIdentifier,
      if (version != null) 'version': version,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShipmentsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? shipmentRef,
    Value<String>? poId,
    Value<String>? poNumber,
    Value<String>? supplierId,
    Value<String>? facilityId,
    Value<String>? destinationFacility,
    Value<String>? stage,
    Value<DateTime>? dispatchDate,
    Value<DateTime>? expectedDeliveryDate,
    Value<DateTime?>? actualArrivalDate,
    Value<String>? carrierName,
    Value<String>? vehicleNumber,
    Value<String>? driverName,
    Value<String>? driverPhone,
    Value<String?>? dockBay,
    Value<String?>? proofOfDeliveryRef,
    Value<String?>? proofOfDeliveryNote,
    Value<bool>? isDelayed,
    Value<String?>? delayReason,
    Value<String>? materialId,
    Value<int>? expectedQuantity,
    Value<int>? dispatchedQuantity,
    Value<int>? acceptedQuantity,
    Value<int>? rejectedQuantity,
    Value<String>? unit,
    Value<int>? packageCount,
    Value<String>? qrIdentifier,
    Value<int>? version,
    Value<DateTime>? updatedAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return ShipmentsTableCompanion(
      id: id ?? this.id,
      shipmentRef: shipmentRef ?? this.shipmentRef,
      poId: poId ?? this.poId,
      poNumber: poNumber ?? this.poNumber,
      supplierId: supplierId ?? this.supplierId,
      facilityId: facilityId ?? this.facilityId,
      destinationFacility: destinationFacility ?? this.destinationFacility,
      stage: stage ?? this.stage,
      dispatchDate: dispatchDate ?? this.dispatchDate,
      expectedDeliveryDate: expectedDeliveryDate ?? this.expectedDeliveryDate,
      actualArrivalDate: actualArrivalDate ?? this.actualArrivalDate,
      carrierName: carrierName ?? this.carrierName,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      driverName: driverName ?? this.driverName,
      driverPhone: driverPhone ?? this.driverPhone,
      dockBay: dockBay ?? this.dockBay,
      proofOfDeliveryRef: proofOfDeliveryRef ?? this.proofOfDeliveryRef,
      proofOfDeliveryNote: proofOfDeliveryNote ?? this.proofOfDeliveryNote,
      isDelayed: isDelayed ?? this.isDelayed,
      delayReason: delayReason ?? this.delayReason,
      materialId: materialId ?? this.materialId,
      expectedQuantity: expectedQuantity ?? this.expectedQuantity,
      dispatchedQuantity: dispatchedQuantity ?? this.dispatchedQuantity,
      acceptedQuantity: acceptedQuantity ?? this.acceptedQuantity,
      rejectedQuantity: rejectedQuantity ?? this.rejectedQuantity,
      unit: unit ?? this.unit,
      packageCount: packageCount ?? this.packageCount,
      qrIdentifier: qrIdentifier ?? this.qrIdentifier,
      version: version ?? this.version,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (shipmentRef.present) {
      map['shipment_ref'] = Variable<String>(shipmentRef.value);
    }
    if (poId.present) {
      map['po_id'] = Variable<String>(poId.value);
    }
    if (poNumber.present) {
      map['po_number'] = Variable<String>(poNumber.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (facilityId.present) {
      map['facility_id'] = Variable<String>(facilityId.value);
    }
    if (destinationFacility.present) {
      map['destination_facility'] = Variable<String>(destinationFacility.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(stage.value);
    }
    if (dispatchDate.present) {
      map['dispatch_date'] = Variable<DateTime>(dispatchDate.value);
    }
    if (expectedDeliveryDate.present) {
      map['expected_delivery_date'] = Variable<DateTime>(
        expectedDeliveryDate.value,
      );
    }
    if (actualArrivalDate.present) {
      map['actual_arrival_date'] = Variable<DateTime>(actualArrivalDate.value);
    }
    if (carrierName.present) {
      map['carrier_name'] = Variable<String>(carrierName.value);
    }
    if (vehicleNumber.present) {
      map['vehicle_number'] = Variable<String>(vehicleNumber.value);
    }
    if (driverName.present) {
      map['driver_name'] = Variable<String>(driverName.value);
    }
    if (driverPhone.present) {
      map['driver_phone'] = Variable<String>(driverPhone.value);
    }
    if (dockBay.present) {
      map['dock_bay'] = Variable<String>(dockBay.value);
    }
    if (proofOfDeliveryRef.present) {
      map['proof_of_delivery_ref'] = Variable<String>(proofOfDeliveryRef.value);
    }
    if (proofOfDeliveryNote.present) {
      map['proof_of_delivery_note'] = Variable<String>(
        proofOfDeliveryNote.value,
      );
    }
    if (isDelayed.present) {
      map['is_delayed'] = Variable<bool>(isDelayed.value);
    }
    if (delayReason.present) {
      map['delay_reason'] = Variable<String>(delayReason.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (expectedQuantity.present) {
      map['expected_quantity'] = Variable<int>(expectedQuantity.value);
    }
    if (dispatchedQuantity.present) {
      map['dispatched_quantity'] = Variable<int>(dispatchedQuantity.value);
    }
    if (acceptedQuantity.present) {
      map['accepted_quantity'] = Variable<int>(acceptedQuantity.value);
    }
    if (rejectedQuantity.present) {
      map['rejected_quantity'] = Variable<int>(rejectedQuantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (packageCount.present) {
      map['package_count'] = Variable<int>(packageCount.value);
    }
    if (qrIdentifier.present) {
      map['qr_identifier'] = Variable<String>(qrIdentifier.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShipmentsTableCompanion(')
          ..write('id: $id, ')
          ..write('shipmentRef: $shipmentRef, ')
          ..write('poId: $poId, ')
          ..write('poNumber: $poNumber, ')
          ..write('supplierId: $supplierId, ')
          ..write('facilityId: $facilityId, ')
          ..write('destinationFacility: $destinationFacility, ')
          ..write('stage: $stage, ')
          ..write('dispatchDate: $dispatchDate, ')
          ..write('expectedDeliveryDate: $expectedDeliveryDate, ')
          ..write('actualArrivalDate: $actualArrivalDate, ')
          ..write('carrierName: $carrierName, ')
          ..write('vehicleNumber: $vehicleNumber, ')
          ..write('driverName: $driverName, ')
          ..write('driverPhone: $driverPhone, ')
          ..write('dockBay: $dockBay, ')
          ..write('proofOfDeliveryRef: $proofOfDeliveryRef, ')
          ..write('proofOfDeliveryNote: $proofOfDeliveryNote, ')
          ..write('isDelayed: $isDelayed, ')
          ..write('delayReason: $delayReason, ')
          ..write('materialId: $materialId, ')
          ..write('expectedQuantity: $expectedQuantity, ')
          ..write('dispatchedQuantity: $dispatchedQuantity, ')
          ..write('acceptedQuantity: $acceptedQuantity, ')
          ..write('rejectedQuantity: $rejectedQuantity, ')
          ..write('unit: $unit, ')
          ..write('packageCount: $packageCount, ')
          ..write('qrIdentifier: $qrIdentifier, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShipmentCheckpointsTableTable extends ShipmentCheckpointsTable
    with TableInfo<$ShipmentCheckpointsTableTable, ShipmentCheckpointRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShipmentCheckpointsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shipmentIdMeta = const VerificationMeta(
    'shipmentId',
  );
  @override
  late final GeneratedColumn<String> shipmentId = GeneratedColumn<String>(
    'shipment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES shipments_table (id)',
    ),
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers_table (id)',
    ),
  );
  static const VerificationMeta _stageMeta = const VerificationMeta('stage');
  @override
  late final GeneratedColumn<String> stage = GeneratedColumn<String>(
    'stage',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actorNameMeta = const VerificationMeta(
    'actorName',
  );
  @override
  late final GeneratedColumn<String> actorName = GeneratedColumn<String>(
    'actor_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDelayEventMeta = const VerificationMeta(
    'isDelayEvent',
  );
  @override
  late final GeneratedColumn<bool> isDelayEvent = GeneratedColumn<bool>(
    'is_delay_event',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_delay_event" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    eventId,
    shipmentId,
    supplierId,
    stage,
    occurredAt,
    actorName,
    note,
    isDelayEvent,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shipment_checkpoints_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShipmentCheckpointRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('shipment_id')) {
      context.handle(
        _shipmentIdMeta,
        shipmentId.isAcceptableOrUnknown(data['shipment_id']!, _shipmentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_shipmentIdMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('stage')) {
      context.handle(
        _stageMeta,
        stage.isAcceptableOrUnknown(data['stage']!, _stageMeta),
      );
    } else if (isInserting) {
      context.missing(_stageMeta);
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    if (data.containsKey('actor_name')) {
      context.handle(
        _actorNameMeta,
        actorName.isAcceptableOrUnknown(data['actor_name']!, _actorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_actorNameMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    } else if (isInserting) {
      context.missing(_noteMeta);
    }
    if (data.containsKey('is_delay_event')) {
      context.handle(
        _isDelayEventMeta,
        isDelayEvent.isAcceptableOrUnknown(
          data['is_delay_event']!,
          _isDelayEventMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {eventId};
  @override
  ShipmentCheckpointRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShipmentCheckpointRow(
      eventId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}event_id'],
          )!,
      shipmentId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}shipment_id'],
          )!,
      supplierId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}supplier_id'],
          )!,
      stage:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}stage'],
          )!,
      occurredAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}occurred_at'],
          )!,
      actorName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}actor_name'],
          )!,
      note:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}note'],
          )!,
      isDelayEvent:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_delay_event'],
          )!,
    );
  }

  @override
  $ShipmentCheckpointsTableTable createAlias(String alias) {
    return $ShipmentCheckpointsTableTable(attachedDatabase, alias);
  }
}

class ShipmentCheckpointRow extends DataClass
    implements Insertable<ShipmentCheckpointRow> {
  final String eventId;
  final String shipmentId;
  final String supplierId;
  final String stage;
  final DateTime occurredAt;
  final String actorName;
  final String note;
  final bool isDelayEvent;
  const ShipmentCheckpointRow({
    required this.eventId,
    required this.shipmentId,
    required this.supplierId,
    required this.stage,
    required this.occurredAt,
    required this.actorName,
    required this.note,
    required this.isDelayEvent,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['event_id'] = Variable<String>(eventId);
    map['shipment_id'] = Variable<String>(shipmentId);
    map['supplier_id'] = Variable<String>(supplierId);
    map['stage'] = Variable<String>(stage);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    map['actor_name'] = Variable<String>(actorName);
    map['note'] = Variable<String>(note);
    map['is_delay_event'] = Variable<bool>(isDelayEvent);
    return map;
  }

  ShipmentCheckpointsTableCompanion toCompanion(bool nullToAbsent) {
    return ShipmentCheckpointsTableCompanion(
      eventId: Value(eventId),
      shipmentId: Value(shipmentId),
      supplierId: Value(supplierId),
      stage: Value(stage),
      occurredAt: Value(occurredAt),
      actorName: Value(actorName),
      note: Value(note),
      isDelayEvent: Value(isDelayEvent),
    );
  }

  factory ShipmentCheckpointRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShipmentCheckpointRow(
      eventId: serializer.fromJson<String>(json['eventId']),
      shipmentId: serializer.fromJson<String>(json['shipmentId']),
      supplierId: serializer.fromJson<String>(json['supplierId']),
      stage: serializer.fromJson<String>(json['stage']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      actorName: serializer.fromJson<String>(json['actorName']),
      note: serializer.fromJson<String>(json['note']),
      isDelayEvent: serializer.fromJson<bool>(json['isDelayEvent']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'eventId': serializer.toJson<String>(eventId),
      'shipmentId': serializer.toJson<String>(shipmentId),
      'supplierId': serializer.toJson<String>(supplierId),
      'stage': serializer.toJson<String>(stage),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'actorName': serializer.toJson<String>(actorName),
      'note': serializer.toJson<String>(note),
      'isDelayEvent': serializer.toJson<bool>(isDelayEvent),
    };
  }

  ShipmentCheckpointRow copyWith({
    String? eventId,
    String? shipmentId,
    String? supplierId,
    String? stage,
    DateTime? occurredAt,
    String? actorName,
    String? note,
    bool? isDelayEvent,
  }) => ShipmentCheckpointRow(
    eventId: eventId ?? this.eventId,
    shipmentId: shipmentId ?? this.shipmentId,
    supplierId: supplierId ?? this.supplierId,
    stage: stage ?? this.stage,
    occurredAt: occurredAt ?? this.occurredAt,
    actorName: actorName ?? this.actorName,
    note: note ?? this.note,
    isDelayEvent: isDelayEvent ?? this.isDelayEvent,
  );
  ShipmentCheckpointRow copyWithCompanion(
    ShipmentCheckpointsTableCompanion data,
  ) {
    return ShipmentCheckpointRow(
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      shipmentId:
          data.shipmentId.present ? data.shipmentId.value : this.shipmentId,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      stage: data.stage.present ? data.stage.value : this.stage,
      occurredAt:
          data.occurredAt.present ? data.occurredAt.value : this.occurredAt,
      actorName: data.actorName.present ? data.actorName.value : this.actorName,
      note: data.note.present ? data.note.value : this.note,
      isDelayEvent:
          data.isDelayEvent.present
              ? data.isDelayEvent.value
              : this.isDelayEvent,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShipmentCheckpointRow(')
          ..write('eventId: $eventId, ')
          ..write('shipmentId: $shipmentId, ')
          ..write('supplierId: $supplierId, ')
          ..write('stage: $stage, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('actorName: $actorName, ')
          ..write('note: $note, ')
          ..write('isDelayEvent: $isDelayEvent')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    eventId,
    shipmentId,
    supplierId,
    stage,
    occurredAt,
    actorName,
    note,
    isDelayEvent,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShipmentCheckpointRow &&
          other.eventId == this.eventId &&
          other.shipmentId == this.shipmentId &&
          other.supplierId == this.supplierId &&
          other.stage == this.stage &&
          other.occurredAt == this.occurredAt &&
          other.actorName == this.actorName &&
          other.note == this.note &&
          other.isDelayEvent == this.isDelayEvent);
}

class ShipmentCheckpointsTableCompanion
    extends UpdateCompanion<ShipmentCheckpointRow> {
  final Value<String> eventId;
  final Value<String> shipmentId;
  final Value<String> supplierId;
  final Value<String> stage;
  final Value<DateTime> occurredAt;
  final Value<String> actorName;
  final Value<String> note;
  final Value<bool> isDelayEvent;
  final Value<int> rowid;
  const ShipmentCheckpointsTableCompanion({
    this.eventId = const Value.absent(),
    this.shipmentId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.stage = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.actorName = const Value.absent(),
    this.note = const Value.absent(),
    this.isDelayEvent = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShipmentCheckpointsTableCompanion.insert({
    required String eventId,
    required String shipmentId,
    required String supplierId,
    required String stage,
    required DateTime occurredAt,
    required String actorName,
    required String note,
    this.isDelayEvent = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : eventId = Value(eventId),
       shipmentId = Value(shipmentId),
       supplierId = Value(supplierId),
       stage = Value(stage),
       occurredAt = Value(occurredAt),
       actorName = Value(actorName),
       note = Value(note);
  static Insertable<ShipmentCheckpointRow> custom({
    Expression<String>? eventId,
    Expression<String>? shipmentId,
    Expression<String>? supplierId,
    Expression<String>? stage,
    Expression<DateTime>? occurredAt,
    Expression<String>? actorName,
    Expression<String>? note,
    Expression<bool>? isDelayEvent,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (eventId != null) 'event_id': eventId,
      if (shipmentId != null) 'shipment_id': shipmentId,
      if (supplierId != null) 'supplier_id': supplierId,
      if (stage != null) 'stage': stage,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (actorName != null) 'actor_name': actorName,
      if (note != null) 'note': note,
      if (isDelayEvent != null) 'is_delay_event': isDelayEvent,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShipmentCheckpointsTableCompanion copyWith({
    Value<String>? eventId,
    Value<String>? shipmentId,
    Value<String>? supplierId,
    Value<String>? stage,
    Value<DateTime>? occurredAt,
    Value<String>? actorName,
    Value<String>? note,
    Value<bool>? isDelayEvent,
    Value<int>? rowid,
  }) {
    return ShipmentCheckpointsTableCompanion(
      eventId: eventId ?? this.eventId,
      shipmentId: shipmentId ?? this.shipmentId,
      supplierId: supplierId ?? this.supplierId,
      stage: stage ?? this.stage,
      occurredAt: occurredAt ?? this.occurredAt,
      actorName: actorName ?? this.actorName,
      note: note ?? this.note,
      isDelayEvent: isDelayEvent ?? this.isDelayEvent,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (shipmentId.present) {
      map['shipment_id'] = Variable<String>(shipmentId.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(stage.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (actorName.present) {
      map['actor_name'] = Variable<String>(actorName.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (isDelayEvent.present) {
      map['is_delay_event'] = Variable<bool>(isDelayEvent.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShipmentCheckpointsTableCompanion(')
          ..write('eventId: $eventId, ')
          ..write('shipmentId: $shipmentId, ')
          ..write('supplierId: $supplierId, ')
          ..write('stage: $stage, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('actorName: $actorName, ')
          ..write('note: $note, ')
          ..write('isDelayEvent: $isDelayEvent, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VehicleArrivalsTableTable extends VehicleArrivalsTable
    with TableInfo<$VehicleArrivalsTableTable, VehicleArrivalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehicleArrivalsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shipmentIdMeta = const VerificationMeta(
    'shipmentId',
  );
  @override
  late final GeneratedColumn<String> shipmentId = GeneratedColumn<String>(
    'shipment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES shipments_table (id)',
    ),
  );
  static const VerificationMeta _poIdMeta = const VerificationMeta('poId');
  @override
  late final GeneratedColumn<String> poId = GeneratedColumn<String>(
    'po_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES purchase_orders_table (id)',
    ),
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers_table (id)',
    ),
  );
  static const VerificationMeta _facilityIdMeta = const VerificationMeta(
    'facilityId',
  );
  @override
  late final GeneratedColumn<String> facilityId = GeneratedColumn<String>(
    'facility_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleNumberMeta = const VerificationMeta(
    'vehicleNumber',
  );
  @override
  late final GeneratedColumn<String> vehicleNumber = GeneratedColumn<String>(
    'vehicle_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _driverNameMeta = const VerificationMeta(
    'driverName',
  );
  @override
  late final GeneratedColumn<String> driverName = GeneratedColumn<String>(
    'driver_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _driverPhoneMeta = const VerificationMeta(
    'driverPhone',
  );
  @override
  late final GeneratedColumn<String> driverPhone = GeneratedColumn<String>(
    'driver_phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dockBayMeta = const VerificationMeta(
    'dockBay',
  );
  @override
  late final GeneratedColumn<String> dockBay = GeneratedColumn<String>(
    'dock_bay',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gateInAtMeta = const VerificationMeta(
    'gateInAt',
  );
  @override
  late final GeneratedColumn<DateTime> gateInAt = GeneratedColumn<DateTime>(
    'gate_in_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _verificationStartedAtMeta =
      const VerificationMeta('verificationStartedAt');
  @override
  late final GeneratedColumn<DateTime> verificationStartedAt =
      GeneratedColumn<DateTime>(
        'verification_started_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _verificationCompletedAtMeta =
      const VerificationMeta('verificationCompletedAt');
  @override
  late final GeneratedColumn<DateTime> verificationCompletedAt =
      GeneratedColumn<DateTime>(
        'verification_completed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _gateExitAtMeta = const VerificationMeta(
    'gateExitAt',
  );
  @override
  late final GeneratedColumn<DateTime> gateExitAt = GeneratedColumn<DateTime>(
    'gate_exit_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _turnaroundMinutesMeta = const VerificationMeta(
    'turnaroundMinutes',
  );
  @override
  late final GeneratedColumn<int> turnaroundMinutes = GeneratedColumn<int>(
    'turnaround_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _podRefMeta = const VerificationMeta('podRef');
  @override
  late final GeneratedColumn<String> podRef = GeneratedColumn<String>(
    'pod_ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _recordedByMeta = const VerificationMeta(
    'recordedBy',
  );
  @override
  late final GeneratedColumn<String> recordedBy = GeneratedColumn<String>(
    'recorded_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_create'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    shipmentId,
    poId,
    supplierId,
    facilityId,
    vehicleNumber,
    driverName,
    driverPhone,
    dockBay,
    gateInAt,
    verificationStartedAt,
    verificationCompletedAt,
    gateExitAt,
    turnaroundMinutes,
    podRef,
    notes,
    recordedBy,
    version,
    updatedAt,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicle_arrivals_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleArrivalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('shipment_id')) {
      context.handle(
        _shipmentIdMeta,
        shipmentId.isAcceptableOrUnknown(data['shipment_id']!, _shipmentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_shipmentIdMeta);
    }
    if (data.containsKey('po_id')) {
      context.handle(
        _poIdMeta,
        poId.isAcceptableOrUnknown(data['po_id']!, _poIdMeta),
      );
    } else if (isInserting) {
      context.missing(_poIdMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('facility_id')) {
      context.handle(
        _facilityIdMeta,
        facilityId.isAcceptableOrUnknown(data['facility_id']!, _facilityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_facilityIdMeta);
    }
    if (data.containsKey('vehicle_number')) {
      context.handle(
        _vehicleNumberMeta,
        vehicleNumber.isAcceptableOrUnknown(
          data['vehicle_number']!,
          _vehicleNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_vehicleNumberMeta);
    }
    if (data.containsKey('driver_name')) {
      context.handle(
        _driverNameMeta,
        driverName.isAcceptableOrUnknown(data['driver_name']!, _driverNameMeta),
      );
    } else if (isInserting) {
      context.missing(_driverNameMeta);
    }
    if (data.containsKey('driver_phone')) {
      context.handle(
        _driverPhoneMeta,
        driverPhone.isAcceptableOrUnknown(
          data['driver_phone']!,
          _driverPhoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_driverPhoneMeta);
    }
    if (data.containsKey('dock_bay')) {
      context.handle(
        _dockBayMeta,
        dockBay.isAcceptableOrUnknown(data['dock_bay']!, _dockBayMeta),
      );
    } else if (isInserting) {
      context.missing(_dockBayMeta);
    }
    if (data.containsKey('gate_in_at')) {
      context.handle(
        _gateInAtMeta,
        gateInAt.isAcceptableOrUnknown(data['gate_in_at']!, _gateInAtMeta),
      );
    } else if (isInserting) {
      context.missing(_gateInAtMeta);
    }
    if (data.containsKey('verification_started_at')) {
      context.handle(
        _verificationStartedAtMeta,
        verificationStartedAt.isAcceptableOrUnknown(
          data['verification_started_at']!,
          _verificationStartedAtMeta,
        ),
      );
    }
    if (data.containsKey('verification_completed_at')) {
      context.handle(
        _verificationCompletedAtMeta,
        verificationCompletedAt.isAcceptableOrUnknown(
          data['verification_completed_at']!,
          _verificationCompletedAtMeta,
        ),
      );
    }
    if (data.containsKey('gate_exit_at')) {
      context.handle(
        _gateExitAtMeta,
        gateExitAt.isAcceptableOrUnknown(
          data['gate_exit_at']!,
          _gateExitAtMeta,
        ),
      );
    }
    if (data.containsKey('turnaround_minutes')) {
      context.handle(
        _turnaroundMinutesMeta,
        turnaroundMinutes.isAcceptableOrUnknown(
          data['turnaround_minutes']!,
          _turnaroundMinutesMeta,
        ),
      );
    }
    if (data.containsKey('pod_ref')) {
      context.handle(
        _podRefMeta,
        podRef.isAcceptableOrUnknown(data['pod_ref']!, _podRefMeta),
      );
    } else if (isInserting) {
      context.missing(_podRefMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('recorded_by')) {
      context.handle(
        _recordedByMeta,
        recordedBy.isAcceptableOrUnknown(data['recorded_by']!, _recordedByMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedByMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleArrivalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleArrivalRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      shipmentId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}shipment_id'],
          )!,
      poId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}po_id'],
          )!,
      supplierId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}supplier_id'],
          )!,
      facilityId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}facility_id'],
          )!,
      vehicleNumber:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}vehicle_number'],
          )!,
      driverName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}driver_name'],
          )!,
      driverPhone:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}driver_phone'],
          )!,
      dockBay:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}dock_bay'],
          )!,
      gateInAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}gate_in_at'],
          )!,
      verificationStartedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}verification_started_at'],
      ),
      verificationCompletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}verification_completed_at'],
      ),
      gateExitAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}gate_exit_at'],
      ),
      turnaroundMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}turnaround_minutes'],
      ),
      podRef:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}pod_ref'],
          )!,
      notes:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}notes'],
          )!,
      recordedBy:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}recorded_by'],
          )!,
      version:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}version'],
          )!,
      updatedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}updated_at'],
          )!,
      syncStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_status'],
          )!,
    );
  }

  @override
  $VehicleArrivalsTableTable createAlias(String alias) {
    return $VehicleArrivalsTableTable(attachedDatabase, alias);
  }
}

class VehicleArrivalRow extends DataClass
    implements Insertable<VehicleArrivalRow> {
  final String id;
  final String shipmentId;
  final String poId;
  final String supplierId;
  final String facilityId;
  final String vehicleNumber;
  final String driverName;
  final String driverPhone;
  final String dockBay;
  final DateTime gateInAt;
  final DateTime? verificationStartedAt;
  final DateTime? verificationCompletedAt;
  final DateTime? gateExitAt;
  final int? turnaroundMinutes;
  final String podRef;
  final String notes;
  final String recordedBy;
  final int version;
  final DateTime updatedAt;
  final String syncStatus;
  const VehicleArrivalRow({
    required this.id,
    required this.shipmentId,
    required this.poId,
    required this.supplierId,
    required this.facilityId,
    required this.vehicleNumber,
    required this.driverName,
    required this.driverPhone,
    required this.dockBay,
    required this.gateInAt,
    this.verificationStartedAt,
    this.verificationCompletedAt,
    this.gateExitAt,
    this.turnaroundMinutes,
    required this.podRef,
    required this.notes,
    required this.recordedBy,
    required this.version,
    required this.updatedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['shipment_id'] = Variable<String>(shipmentId);
    map['po_id'] = Variable<String>(poId);
    map['supplier_id'] = Variable<String>(supplierId);
    map['facility_id'] = Variable<String>(facilityId);
    map['vehicle_number'] = Variable<String>(vehicleNumber);
    map['driver_name'] = Variable<String>(driverName);
    map['driver_phone'] = Variable<String>(driverPhone);
    map['dock_bay'] = Variable<String>(dockBay);
    map['gate_in_at'] = Variable<DateTime>(gateInAt);
    if (!nullToAbsent || verificationStartedAt != null) {
      map['verification_started_at'] = Variable<DateTime>(
        verificationStartedAt,
      );
    }
    if (!nullToAbsent || verificationCompletedAt != null) {
      map['verification_completed_at'] = Variable<DateTime>(
        verificationCompletedAt,
      );
    }
    if (!nullToAbsent || gateExitAt != null) {
      map['gate_exit_at'] = Variable<DateTime>(gateExitAt);
    }
    if (!nullToAbsent || turnaroundMinutes != null) {
      map['turnaround_minutes'] = Variable<int>(turnaroundMinutes);
    }
    map['pod_ref'] = Variable<String>(podRef);
    map['notes'] = Variable<String>(notes);
    map['recorded_by'] = Variable<String>(recordedBy);
    map['version'] = Variable<int>(version);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  VehicleArrivalsTableCompanion toCompanion(bool nullToAbsent) {
    return VehicleArrivalsTableCompanion(
      id: Value(id),
      shipmentId: Value(shipmentId),
      poId: Value(poId),
      supplierId: Value(supplierId),
      facilityId: Value(facilityId),
      vehicleNumber: Value(vehicleNumber),
      driverName: Value(driverName),
      driverPhone: Value(driverPhone),
      dockBay: Value(dockBay),
      gateInAt: Value(gateInAt),
      verificationStartedAt:
          verificationStartedAt == null && nullToAbsent
              ? const Value.absent()
              : Value(verificationStartedAt),
      verificationCompletedAt:
          verificationCompletedAt == null && nullToAbsent
              ? const Value.absent()
              : Value(verificationCompletedAt),
      gateExitAt:
          gateExitAt == null && nullToAbsent
              ? const Value.absent()
              : Value(gateExitAt),
      turnaroundMinutes:
          turnaroundMinutes == null && nullToAbsent
              ? const Value.absent()
              : Value(turnaroundMinutes),
      podRef: Value(podRef),
      notes: Value(notes),
      recordedBy: Value(recordedBy),
      version: Value(version),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory VehicleArrivalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleArrivalRow(
      id: serializer.fromJson<String>(json['id']),
      shipmentId: serializer.fromJson<String>(json['shipmentId']),
      poId: serializer.fromJson<String>(json['poId']),
      supplierId: serializer.fromJson<String>(json['supplierId']),
      facilityId: serializer.fromJson<String>(json['facilityId']),
      vehicleNumber: serializer.fromJson<String>(json['vehicleNumber']),
      driverName: serializer.fromJson<String>(json['driverName']),
      driverPhone: serializer.fromJson<String>(json['driverPhone']),
      dockBay: serializer.fromJson<String>(json['dockBay']),
      gateInAt: serializer.fromJson<DateTime>(json['gateInAt']),
      verificationStartedAt: serializer.fromJson<DateTime?>(
        json['verificationStartedAt'],
      ),
      verificationCompletedAt: serializer.fromJson<DateTime?>(
        json['verificationCompletedAt'],
      ),
      gateExitAt: serializer.fromJson<DateTime?>(json['gateExitAt']),
      turnaroundMinutes: serializer.fromJson<int?>(json['turnaroundMinutes']),
      podRef: serializer.fromJson<String>(json['podRef']),
      notes: serializer.fromJson<String>(json['notes']),
      recordedBy: serializer.fromJson<String>(json['recordedBy']),
      version: serializer.fromJson<int>(json['version']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'shipmentId': serializer.toJson<String>(shipmentId),
      'poId': serializer.toJson<String>(poId),
      'supplierId': serializer.toJson<String>(supplierId),
      'facilityId': serializer.toJson<String>(facilityId),
      'vehicleNumber': serializer.toJson<String>(vehicleNumber),
      'driverName': serializer.toJson<String>(driverName),
      'driverPhone': serializer.toJson<String>(driverPhone),
      'dockBay': serializer.toJson<String>(dockBay),
      'gateInAt': serializer.toJson<DateTime>(gateInAt),
      'verificationStartedAt': serializer.toJson<DateTime?>(
        verificationStartedAt,
      ),
      'verificationCompletedAt': serializer.toJson<DateTime?>(
        verificationCompletedAt,
      ),
      'gateExitAt': serializer.toJson<DateTime?>(gateExitAt),
      'turnaroundMinutes': serializer.toJson<int?>(turnaroundMinutes),
      'podRef': serializer.toJson<String>(podRef),
      'notes': serializer.toJson<String>(notes),
      'recordedBy': serializer.toJson<String>(recordedBy),
      'version': serializer.toJson<int>(version),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  VehicleArrivalRow copyWith({
    String? id,
    String? shipmentId,
    String? poId,
    String? supplierId,
    String? facilityId,
    String? vehicleNumber,
    String? driverName,
    String? driverPhone,
    String? dockBay,
    DateTime? gateInAt,
    Value<DateTime?> verificationStartedAt = const Value.absent(),
    Value<DateTime?> verificationCompletedAt = const Value.absent(),
    Value<DateTime?> gateExitAt = const Value.absent(),
    Value<int?> turnaroundMinutes = const Value.absent(),
    String? podRef,
    String? notes,
    String? recordedBy,
    int? version,
    DateTime? updatedAt,
    String? syncStatus,
  }) => VehicleArrivalRow(
    id: id ?? this.id,
    shipmentId: shipmentId ?? this.shipmentId,
    poId: poId ?? this.poId,
    supplierId: supplierId ?? this.supplierId,
    facilityId: facilityId ?? this.facilityId,
    vehicleNumber: vehicleNumber ?? this.vehicleNumber,
    driverName: driverName ?? this.driverName,
    driverPhone: driverPhone ?? this.driverPhone,
    dockBay: dockBay ?? this.dockBay,
    gateInAt: gateInAt ?? this.gateInAt,
    verificationStartedAt:
        verificationStartedAt.present
            ? verificationStartedAt.value
            : this.verificationStartedAt,
    verificationCompletedAt:
        verificationCompletedAt.present
            ? verificationCompletedAt.value
            : this.verificationCompletedAt,
    gateExitAt: gateExitAt.present ? gateExitAt.value : this.gateExitAt,
    turnaroundMinutes:
        turnaroundMinutes.present
            ? turnaroundMinutes.value
            : this.turnaroundMinutes,
    podRef: podRef ?? this.podRef,
    notes: notes ?? this.notes,
    recordedBy: recordedBy ?? this.recordedBy,
    version: version ?? this.version,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  VehicleArrivalRow copyWithCompanion(VehicleArrivalsTableCompanion data) {
    return VehicleArrivalRow(
      id: data.id.present ? data.id.value : this.id,
      shipmentId:
          data.shipmentId.present ? data.shipmentId.value : this.shipmentId,
      poId: data.poId.present ? data.poId.value : this.poId,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      facilityId:
          data.facilityId.present ? data.facilityId.value : this.facilityId,
      vehicleNumber:
          data.vehicleNumber.present
              ? data.vehicleNumber.value
              : this.vehicleNumber,
      driverName:
          data.driverName.present ? data.driverName.value : this.driverName,
      driverPhone:
          data.driverPhone.present ? data.driverPhone.value : this.driverPhone,
      dockBay: data.dockBay.present ? data.dockBay.value : this.dockBay,
      gateInAt: data.gateInAt.present ? data.gateInAt.value : this.gateInAt,
      verificationStartedAt:
          data.verificationStartedAt.present
              ? data.verificationStartedAt.value
              : this.verificationStartedAt,
      verificationCompletedAt:
          data.verificationCompletedAt.present
              ? data.verificationCompletedAt.value
              : this.verificationCompletedAt,
      gateExitAt:
          data.gateExitAt.present ? data.gateExitAt.value : this.gateExitAt,
      turnaroundMinutes:
          data.turnaroundMinutes.present
              ? data.turnaroundMinutes.value
              : this.turnaroundMinutes,
      podRef: data.podRef.present ? data.podRef.value : this.podRef,
      notes: data.notes.present ? data.notes.value : this.notes,
      recordedBy:
          data.recordedBy.present ? data.recordedBy.value : this.recordedBy,
      version: data.version.present ? data.version.value : this.version,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleArrivalRow(')
          ..write('id: $id, ')
          ..write('shipmentId: $shipmentId, ')
          ..write('poId: $poId, ')
          ..write('supplierId: $supplierId, ')
          ..write('facilityId: $facilityId, ')
          ..write('vehicleNumber: $vehicleNumber, ')
          ..write('driverName: $driverName, ')
          ..write('driverPhone: $driverPhone, ')
          ..write('dockBay: $dockBay, ')
          ..write('gateInAt: $gateInAt, ')
          ..write('verificationStartedAt: $verificationStartedAt, ')
          ..write('verificationCompletedAt: $verificationCompletedAt, ')
          ..write('gateExitAt: $gateExitAt, ')
          ..write('turnaroundMinutes: $turnaroundMinutes, ')
          ..write('podRef: $podRef, ')
          ..write('notes: $notes, ')
          ..write('recordedBy: $recordedBy, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    shipmentId,
    poId,
    supplierId,
    facilityId,
    vehicleNumber,
    driverName,
    driverPhone,
    dockBay,
    gateInAt,
    verificationStartedAt,
    verificationCompletedAt,
    gateExitAt,
    turnaroundMinutes,
    podRef,
    notes,
    recordedBy,
    version,
    updatedAt,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleArrivalRow &&
          other.id == this.id &&
          other.shipmentId == this.shipmentId &&
          other.poId == this.poId &&
          other.supplierId == this.supplierId &&
          other.facilityId == this.facilityId &&
          other.vehicleNumber == this.vehicleNumber &&
          other.driverName == this.driverName &&
          other.driverPhone == this.driverPhone &&
          other.dockBay == this.dockBay &&
          other.gateInAt == this.gateInAt &&
          other.verificationStartedAt == this.verificationStartedAt &&
          other.verificationCompletedAt == this.verificationCompletedAt &&
          other.gateExitAt == this.gateExitAt &&
          other.turnaroundMinutes == this.turnaroundMinutes &&
          other.podRef == this.podRef &&
          other.notes == this.notes &&
          other.recordedBy == this.recordedBy &&
          other.version == this.version &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus);
}

class VehicleArrivalsTableCompanion extends UpdateCompanion<VehicleArrivalRow> {
  final Value<String> id;
  final Value<String> shipmentId;
  final Value<String> poId;
  final Value<String> supplierId;
  final Value<String> facilityId;
  final Value<String> vehicleNumber;
  final Value<String> driverName;
  final Value<String> driverPhone;
  final Value<String> dockBay;
  final Value<DateTime> gateInAt;
  final Value<DateTime?> verificationStartedAt;
  final Value<DateTime?> verificationCompletedAt;
  final Value<DateTime?> gateExitAt;
  final Value<int?> turnaroundMinutes;
  final Value<String> podRef;
  final Value<String> notes;
  final Value<String> recordedBy;
  final Value<int> version;
  final Value<DateTime> updatedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const VehicleArrivalsTableCompanion({
    this.id = const Value.absent(),
    this.shipmentId = const Value.absent(),
    this.poId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.facilityId = const Value.absent(),
    this.vehicleNumber = const Value.absent(),
    this.driverName = const Value.absent(),
    this.driverPhone = const Value.absent(),
    this.dockBay = const Value.absent(),
    this.gateInAt = const Value.absent(),
    this.verificationStartedAt = const Value.absent(),
    this.verificationCompletedAt = const Value.absent(),
    this.gateExitAt = const Value.absent(),
    this.turnaroundMinutes = const Value.absent(),
    this.podRef = const Value.absent(),
    this.notes = const Value.absent(),
    this.recordedBy = const Value.absent(),
    this.version = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehicleArrivalsTableCompanion.insert({
    required String id,
    required String shipmentId,
    required String poId,
    required String supplierId,
    required String facilityId,
    required String vehicleNumber,
    required String driverName,
    required String driverPhone,
    required String dockBay,
    required DateTime gateInAt,
    this.verificationStartedAt = const Value.absent(),
    this.verificationCompletedAt = const Value.absent(),
    this.gateExitAt = const Value.absent(),
    this.turnaroundMinutes = const Value.absent(),
    required String podRef,
    this.notes = const Value.absent(),
    required String recordedBy,
    this.version = const Value.absent(),
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       shipmentId = Value(shipmentId),
       poId = Value(poId),
       supplierId = Value(supplierId),
       facilityId = Value(facilityId),
       vehicleNumber = Value(vehicleNumber),
       driverName = Value(driverName),
       driverPhone = Value(driverPhone),
       dockBay = Value(dockBay),
       gateInAt = Value(gateInAt),
       podRef = Value(podRef),
       recordedBy = Value(recordedBy),
       updatedAt = Value(updatedAt);
  static Insertable<VehicleArrivalRow> custom({
    Expression<String>? id,
    Expression<String>? shipmentId,
    Expression<String>? poId,
    Expression<String>? supplierId,
    Expression<String>? facilityId,
    Expression<String>? vehicleNumber,
    Expression<String>? driverName,
    Expression<String>? driverPhone,
    Expression<String>? dockBay,
    Expression<DateTime>? gateInAt,
    Expression<DateTime>? verificationStartedAt,
    Expression<DateTime>? verificationCompletedAt,
    Expression<DateTime>? gateExitAt,
    Expression<int>? turnaroundMinutes,
    Expression<String>? podRef,
    Expression<String>? notes,
    Expression<String>? recordedBy,
    Expression<int>? version,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (shipmentId != null) 'shipment_id': shipmentId,
      if (poId != null) 'po_id': poId,
      if (supplierId != null) 'supplier_id': supplierId,
      if (facilityId != null) 'facility_id': facilityId,
      if (vehicleNumber != null) 'vehicle_number': vehicleNumber,
      if (driverName != null) 'driver_name': driverName,
      if (driverPhone != null) 'driver_phone': driverPhone,
      if (dockBay != null) 'dock_bay': dockBay,
      if (gateInAt != null) 'gate_in_at': gateInAt,
      if (verificationStartedAt != null)
        'verification_started_at': verificationStartedAt,
      if (verificationCompletedAt != null)
        'verification_completed_at': verificationCompletedAt,
      if (gateExitAt != null) 'gate_exit_at': gateExitAt,
      if (turnaroundMinutes != null) 'turnaround_minutes': turnaroundMinutes,
      if (podRef != null) 'pod_ref': podRef,
      if (notes != null) 'notes': notes,
      if (recordedBy != null) 'recorded_by': recordedBy,
      if (version != null) 'version': version,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehicleArrivalsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? shipmentId,
    Value<String>? poId,
    Value<String>? supplierId,
    Value<String>? facilityId,
    Value<String>? vehicleNumber,
    Value<String>? driverName,
    Value<String>? driverPhone,
    Value<String>? dockBay,
    Value<DateTime>? gateInAt,
    Value<DateTime?>? verificationStartedAt,
    Value<DateTime?>? verificationCompletedAt,
    Value<DateTime?>? gateExitAt,
    Value<int?>? turnaroundMinutes,
    Value<String>? podRef,
    Value<String>? notes,
    Value<String>? recordedBy,
    Value<int>? version,
    Value<DateTime>? updatedAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return VehicleArrivalsTableCompanion(
      id: id ?? this.id,
      shipmentId: shipmentId ?? this.shipmentId,
      poId: poId ?? this.poId,
      supplierId: supplierId ?? this.supplierId,
      facilityId: facilityId ?? this.facilityId,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      driverName: driverName ?? this.driverName,
      driverPhone: driverPhone ?? this.driverPhone,
      dockBay: dockBay ?? this.dockBay,
      gateInAt: gateInAt ?? this.gateInAt,
      verificationStartedAt:
          verificationStartedAt ?? this.verificationStartedAt,
      verificationCompletedAt:
          verificationCompletedAt ?? this.verificationCompletedAt,
      gateExitAt: gateExitAt ?? this.gateExitAt,
      turnaroundMinutes: turnaroundMinutes ?? this.turnaroundMinutes,
      podRef: podRef ?? this.podRef,
      notes: notes ?? this.notes,
      recordedBy: recordedBy ?? this.recordedBy,
      version: version ?? this.version,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (shipmentId.present) {
      map['shipment_id'] = Variable<String>(shipmentId.value);
    }
    if (poId.present) {
      map['po_id'] = Variable<String>(poId.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (facilityId.present) {
      map['facility_id'] = Variable<String>(facilityId.value);
    }
    if (vehicleNumber.present) {
      map['vehicle_number'] = Variable<String>(vehicleNumber.value);
    }
    if (driverName.present) {
      map['driver_name'] = Variable<String>(driverName.value);
    }
    if (driverPhone.present) {
      map['driver_phone'] = Variable<String>(driverPhone.value);
    }
    if (dockBay.present) {
      map['dock_bay'] = Variable<String>(dockBay.value);
    }
    if (gateInAt.present) {
      map['gate_in_at'] = Variable<DateTime>(gateInAt.value);
    }
    if (verificationStartedAt.present) {
      map['verification_started_at'] = Variable<DateTime>(
        verificationStartedAt.value,
      );
    }
    if (verificationCompletedAt.present) {
      map['verification_completed_at'] = Variable<DateTime>(
        verificationCompletedAt.value,
      );
    }
    if (gateExitAt.present) {
      map['gate_exit_at'] = Variable<DateTime>(gateExitAt.value);
    }
    if (turnaroundMinutes.present) {
      map['turnaround_minutes'] = Variable<int>(turnaroundMinutes.value);
    }
    if (podRef.present) {
      map['pod_ref'] = Variable<String>(podRef.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (recordedBy.present) {
      map['recorded_by'] = Variable<String>(recordedBy.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehicleArrivalsTableCompanion(')
          ..write('id: $id, ')
          ..write('shipmentId: $shipmentId, ')
          ..write('poId: $poId, ')
          ..write('supplierId: $supplierId, ')
          ..write('facilityId: $facilityId, ')
          ..write('vehicleNumber: $vehicleNumber, ')
          ..write('driverName: $driverName, ')
          ..write('driverPhone: $driverPhone, ')
          ..write('dockBay: $dockBay, ')
          ..write('gateInAt: $gateInAt, ')
          ..write('verificationStartedAt: $verificationStartedAt, ')
          ..write('verificationCompletedAt: $verificationCompletedAt, ')
          ..write('gateExitAt: $gateExitAt, ')
          ..write('turnaroundMinutes: $turnaroundMinutes, ')
          ..write('podRef: $podRef, ')
          ..write('notes: $notes, ')
          ..write('recordedBy: $recordedBy, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ScanHistoryTableTable extends ScanHistoryTable
    with TableInfo<$ScanHistoryTableTable, ScanHistoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScanHistoryTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _rawValueMeta = const VerificationMeta(
    'rawValue',
  );
  @override
  late final GeneratedColumn<String> rawValue = GeneratedColumn<String>(
    'raw_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _formatMeta = const VerificationMeta('format');
  @override
  late final GeneratedColumn<String> format = GeneratedColumn<String>(
    'format',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outcomeMeta = const VerificationMeta(
    'outcome',
  );
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
    'outcome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _matchedEntityTypeMeta = const VerificationMeta(
    'matchedEntityType',
  );
  @override
  late final GeneratedColumn<String> matchedEntityType =
      GeneratedColumn<String>(
        'matched_entity_type',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _matchedEntityIdMeta = const VerificationMeta(
    'matchedEntityId',
  );
  @override
  late final GeneratedColumn<String> matchedEntityId = GeneratedColumn<String>(
    'matched_entity_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _matchedEntityRefMeta = const VerificationMeta(
    'matchedEntityRef',
  );
  @override
  late final GeneratedColumn<String> matchedEntityRef = GeneratedColumn<String>(
    'matched_entity_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actorUidMeta = const VerificationMeta(
    'actorUid',
  );
  @override
  late final GeneratedColumn<String> actorUid = GeneratedColumn<String>(
    'actor_uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actorNameMeta = const VerificationMeta(
    'actorName',
  );
  @override
  late final GeneratedColumn<String> actorName = GeneratedColumn<String>(
    'actor_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _facilityIdMeta = const VerificationMeta(
    'facilityId',
  );
  @override
  late final GeneratedColumn<String> facilityId = GeneratedColumn<String>(
    'facility_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scannedAtMeta = const VerificationMeta(
    'scannedAt',
  );
  @override
  late final GeneratedColumn<DateTime> scannedAt = GeneratedColumn<DateTime>(
    'scanned_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    eventId,
    rawValue,
    format,
    source,
    outcome,
    matchedEntityType,
    matchedEntityId,
    matchedEntityRef,
    actorUid,
    actorName,
    facilityId,
    supplierId,
    scannedAt,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scan_history_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScanHistoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('raw_value')) {
      context.handle(
        _rawValueMeta,
        rawValue.isAcceptableOrUnknown(data['raw_value']!, _rawValueMeta),
      );
    } else if (isInserting) {
      context.missing(_rawValueMeta);
    }
    if (data.containsKey('format')) {
      context.handle(
        _formatMeta,
        format.isAcceptableOrUnknown(data['format']!, _formatMeta),
      );
    } else if (isInserting) {
      context.missing(_formatMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('outcome')) {
      context.handle(
        _outcomeMeta,
        outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta),
      );
    } else if (isInserting) {
      context.missing(_outcomeMeta);
    }
    if (data.containsKey('matched_entity_type')) {
      context.handle(
        _matchedEntityTypeMeta,
        matchedEntityType.isAcceptableOrUnknown(
          data['matched_entity_type']!,
          _matchedEntityTypeMeta,
        ),
      );
    }
    if (data.containsKey('matched_entity_id')) {
      context.handle(
        _matchedEntityIdMeta,
        matchedEntityId.isAcceptableOrUnknown(
          data['matched_entity_id']!,
          _matchedEntityIdMeta,
        ),
      );
    }
    if (data.containsKey('matched_entity_ref')) {
      context.handle(
        _matchedEntityRefMeta,
        matchedEntityRef.isAcceptableOrUnknown(
          data['matched_entity_ref']!,
          _matchedEntityRefMeta,
        ),
      );
    }
    if (data.containsKey('actor_uid')) {
      context.handle(
        _actorUidMeta,
        actorUid.isAcceptableOrUnknown(data['actor_uid']!, _actorUidMeta),
      );
    } else if (isInserting) {
      context.missing(_actorUidMeta);
    }
    if (data.containsKey('actor_name')) {
      context.handle(
        _actorNameMeta,
        actorName.isAcceptableOrUnknown(data['actor_name']!, _actorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_actorNameMeta);
    }
    if (data.containsKey('facility_id')) {
      context.handle(
        _facilityIdMeta,
        facilityId.isAcceptableOrUnknown(data['facility_id']!, _facilityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_facilityIdMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    }
    if (data.containsKey('scanned_at')) {
      context.handle(
        _scannedAtMeta,
        scannedAt.isAcceptableOrUnknown(data['scanned_at']!, _scannedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_scannedAtMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ScanHistoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScanHistoryRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      eventId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}event_id'],
          )!,
      rawValue:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}raw_value'],
          )!,
      format:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}format'],
          )!,
      source:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}source'],
          )!,
      outcome:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}outcome'],
          )!,
      matchedEntityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}matched_entity_type'],
      ),
      matchedEntityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}matched_entity_id'],
      ),
      matchedEntityRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}matched_entity_ref'],
      ),
      actorUid:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}actor_uid'],
          )!,
      actorName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}actor_name'],
          )!,
      facilityId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}facility_id'],
          )!,
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplier_id'],
      ),
      scannedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}scanned_at'],
          )!,
      notes:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}notes'],
          )!,
    );
  }

  @override
  $ScanHistoryTableTable createAlias(String alias) {
    return $ScanHistoryTableTable(attachedDatabase, alias);
  }
}

class ScanHistoryRow extends DataClass implements Insertable<ScanHistoryRow> {
  final String id;
  final String eventId;
  final String rawValue;
  final String format;
  final String source;
  final String outcome;
  final String? matchedEntityType;
  final String? matchedEntityId;
  final String? matchedEntityRef;
  final String actorUid;
  final String actorName;
  final String facilityId;
  final String? supplierId;
  final DateTime scannedAt;
  final String notes;
  const ScanHistoryRow({
    required this.id,
    required this.eventId,
    required this.rawValue,
    required this.format,
    required this.source,
    required this.outcome,
    this.matchedEntityType,
    this.matchedEntityId,
    this.matchedEntityRef,
    required this.actorUid,
    required this.actorName,
    required this.facilityId,
    this.supplierId,
    required this.scannedAt,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['event_id'] = Variable<String>(eventId);
    map['raw_value'] = Variable<String>(rawValue);
    map['format'] = Variable<String>(format);
    map['source'] = Variable<String>(source);
    map['outcome'] = Variable<String>(outcome);
    if (!nullToAbsent || matchedEntityType != null) {
      map['matched_entity_type'] = Variable<String>(matchedEntityType);
    }
    if (!nullToAbsent || matchedEntityId != null) {
      map['matched_entity_id'] = Variable<String>(matchedEntityId);
    }
    if (!nullToAbsent || matchedEntityRef != null) {
      map['matched_entity_ref'] = Variable<String>(matchedEntityRef);
    }
    map['actor_uid'] = Variable<String>(actorUid);
    map['actor_name'] = Variable<String>(actorName);
    map['facility_id'] = Variable<String>(facilityId);
    if (!nullToAbsent || supplierId != null) {
      map['supplier_id'] = Variable<String>(supplierId);
    }
    map['scanned_at'] = Variable<DateTime>(scannedAt);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  ScanHistoryTableCompanion toCompanion(bool nullToAbsent) {
    return ScanHistoryTableCompanion(
      id: Value(id),
      eventId: Value(eventId),
      rawValue: Value(rawValue),
      format: Value(format),
      source: Value(source),
      outcome: Value(outcome),
      matchedEntityType:
          matchedEntityType == null && nullToAbsent
              ? const Value.absent()
              : Value(matchedEntityType),
      matchedEntityId:
          matchedEntityId == null && nullToAbsent
              ? const Value.absent()
              : Value(matchedEntityId),
      matchedEntityRef:
          matchedEntityRef == null && nullToAbsent
              ? const Value.absent()
              : Value(matchedEntityRef),
      actorUid: Value(actorUid),
      actorName: Value(actorName),
      facilityId: Value(facilityId),
      supplierId:
          supplierId == null && nullToAbsent
              ? const Value.absent()
              : Value(supplierId),
      scannedAt: Value(scannedAt),
      notes: Value(notes),
    );
  }

  factory ScanHistoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScanHistoryRow(
      id: serializer.fromJson<String>(json['id']),
      eventId: serializer.fromJson<String>(json['eventId']),
      rawValue: serializer.fromJson<String>(json['rawValue']),
      format: serializer.fromJson<String>(json['format']),
      source: serializer.fromJson<String>(json['source']),
      outcome: serializer.fromJson<String>(json['outcome']),
      matchedEntityType: serializer.fromJson<String?>(
        json['matchedEntityType'],
      ),
      matchedEntityId: serializer.fromJson<String?>(json['matchedEntityId']),
      matchedEntityRef: serializer.fromJson<String?>(json['matchedEntityRef']),
      actorUid: serializer.fromJson<String>(json['actorUid']),
      actorName: serializer.fromJson<String>(json['actorName']),
      facilityId: serializer.fromJson<String>(json['facilityId']),
      supplierId: serializer.fromJson<String?>(json['supplierId']),
      scannedAt: serializer.fromJson<DateTime>(json['scannedAt']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'eventId': serializer.toJson<String>(eventId),
      'rawValue': serializer.toJson<String>(rawValue),
      'format': serializer.toJson<String>(format),
      'source': serializer.toJson<String>(source),
      'outcome': serializer.toJson<String>(outcome),
      'matchedEntityType': serializer.toJson<String?>(matchedEntityType),
      'matchedEntityId': serializer.toJson<String?>(matchedEntityId),
      'matchedEntityRef': serializer.toJson<String?>(matchedEntityRef),
      'actorUid': serializer.toJson<String>(actorUid),
      'actorName': serializer.toJson<String>(actorName),
      'facilityId': serializer.toJson<String>(facilityId),
      'supplierId': serializer.toJson<String?>(supplierId),
      'scannedAt': serializer.toJson<DateTime>(scannedAt),
      'notes': serializer.toJson<String>(notes),
    };
  }

  ScanHistoryRow copyWith({
    String? id,
    String? eventId,
    String? rawValue,
    String? format,
    String? source,
    String? outcome,
    Value<String?> matchedEntityType = const Value.absent(),
    Value<String?> matchedEntityId = const Value.absent(),
    Value<String?> matchedEntityRef = const Value.absent(),
    String? actorUid,
    String? actorName,
    String? facilityId,
    Value<String?> supplierId = const Value.absent(),
    DateTime? scannedAt,
    String? notes,
  }) => ScanHistoryRow(
    id: id ?? this.id,
    eventId: eventId ?? this.eventId,
    rawValue: rawValue ?? this.rawValue,
    format: format ?? this.format,
    source: source ?? this.source,
    outcome: outcome ?? this.outcome,
    matchedEntityType:
        matchedEntityType.present
            ? matchedEntityType.value
            : this.matchedEntityType,
    matchedEntityId:
        matchedEntityId.present ? matchedEntityId.value : this.matchedEntityId,
    matchedEntityRef:
        matchedEntityRef.present
            ? matchedEntityRef.value
            : this.matchedEntityRef,
    actorUid: actorUid ?? this.actorUid,
    actorName: actorName ?? this.actorName,
    facilityId: facilityId ?? this.facilityId,
    supplierId: supplierId.present ? supplierId.value : this.supplierId,
    scannedAt: scannedAt ?? this.scannedAt,
    notes: notes ?? this.notes,
  );
  ScanHistoryRow copyWithCompanion(ScanHistoryTableCompanion data) {
    return ScanHistoryRow(
      id: data.id.present ? data.id.value : this.id,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      rawValue: data.rawValue.present ? data.rawValue.value : this.rawValue,
      format: data.format.present ? data.format.value : this.format,
      source: data.source.present ? data.source.value : this.source,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
      matchedEntityType:
          data.matchedEntityType.present
              ? data.matchedEntityType.value
              : this.matchedEntityType,
      matchedEntityId:
          data.matchedEntityId.present
              ? data.matchedEntityId.value
              : this.matchedEntityId,
      matchedEntityRef:
          data.matchedEntityRef.present
              ? data.matchedEntityRef.value
              : this.matchedEntityRef,
      actorUid: data.actorUid.present ? data.actorUid.value : this.actorUid,
      actorName: data.actorName.present ? data.actorName.value : this.actorName,
      facilityId:
          data.facilityId.present ? data.facilityId.value : this.facilityId,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      scannedAt: data.scannedAt.present ? data.scannedAt.value : this.scannedAt,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScanHistoryRow(')
          ..write('id: $id, ')
          ..write('eventId: $eventId, ')
          ..write('rawValue: $rawValue, ')
          ..write('format: $format, ')
          ..write('source: $source, ')
          ..write('outcome: $outcome, ')
          ..write('matchedEntityType: $matchedEntityType, ')
          ..write('matchedEntityId: $matchedEntityId, ')
          ..write('matchedEntityRef: $matchedEntityRef, ')
          ..write('actorUid: $actorUid, ')
          ..write('actorName: $actorName, ')
          ..write('facilityId: $facilityId, ')
          ..write('supplierId: $supplierId, ')
          ..write('scannedAt: $scannedAt, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    eventId,
    rawValue,
    format,
    source,
    outcome,
    matchedEntityType,
    matchedEntityId,
    matchedEntityRef,
    actorUid,
    actorName,
    facilityId,
    supplierId,
    scannedAt,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScanHistoryRow &&
          other.id == this.id &&
          other.eventId == this.eventId &&
          other.rawValue == this.rawValue &&
          other.format == this.format &&
          other.source == this.source &&
          other.outcome == this.outcome &&
          other.matchedEntityType == this.matchedEntityType &&
          other.matchedEntityId == this.matchedEntityId &&
          other.matchedEntityRef == this.matchedEntityRef &&
          other.actorUid == this.actorUid &&
          other.actorName == this.actorName &&
          other.facilityId == this.facilityId &&
          other.supplierId == this.supplierId &&
          other.scannedAt == this.scannedAt &&
          other.notes == this.notes);
}

class ScanHistoryTableCompanion extends UpdateCompanion<ScanHistoryRow> {
  final Value<String> id;
  final Value<String> eventId;
  final Value<String> rawValue;
  final Value<String> format;
  final Value<String> source;
  final Value<String> outcome;
  final Value<String?> matchedEntityType;
  final Value<String?> matchedEntityId;
  final Value<String?> matchedEntityRef;
  final Value<String> actorUid;
  final Value<String> actorName;
  final Value<String> facilityId;
  final Value<String?> supplierId;
  final Value<DateTime> scannedAt;
  final Value<String> notes;
  final Value<int> rowid;
  const ScanHistoryTableCompanion({
    this.id = const Value.absent(),
    this.eventId = const Value.absent(),
    this.rawValue = const Value.absent(),
    this.format = const Value.absent(),
    this.source = const Value.absent(),
    this.outcome = const Value.absent(),
    this.matchedEntityType = const Value.absent(),
    this.matchedEntityId = const Value.absent(),
    this.matchedEntityRef = const Value.absent(),
    this.actorUid = const Value.absent(),
    this.actorName = const Value.absent(),
    this.facilityId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.scannedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ScanHistoryTableCompanion.insert({
    required String id,
    required String eventId,
    required String rawValue,
    required String format,
    required String source,
    required String outcome,
    this.matchedEntityType = const Value.absent(),
    this.matchedEntityId = const Value.absent(),
    this.matchedEntityRef = const Value.absent(),
    required String actorUid,
    required String actorName,
    required String facilityId,
    this.supplierId = const Value.absent(),
    required DateTime scannedAt,
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       eventId = Value(eventId),
       rawValue = Value(rawValue),
       format = Value(format),
       source = Value(source),
       outcome = Value(outcome),
       actorUid = Value(actorUid),
       actorName = Value(actorName),
       facilityId = Value(facilityId),
       scannedAt = Value(scannedAt);
  static Insertable<ScanHistoryRow> custom({
    Expression<String>? id,
    Expression<String>? eventId,
    Expression<String>? rawValue,
    Expression<String>? format,
    Expression<String>? source,
    Expression<String>? outcome,
    Expression<String>? matchedEntityType,
    Expression<String>? matchedEntityId,
    Expression<String>? matchedEntityRef,
    Expression<String>? actorUid,
    Expression<String>? actorName,
    Expression<String>? facilityId,
    Expression<String>? supplierId,
    Expression<DateTime>? scannedAt,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (eventId != null) 'event_id': eventId,
      if (rawValue != null) 'raw_value': rawValue,
      if (format != null) 'format': format,
      if (source != null) 'source': source,
      if (outcome != null) 'outcome': outcome,
      if (matchedEntityType != null) 'matched_entity_type': matchedEntityType,
      if (matchedEntityId != null) 'matched_entity_id': matchedEntityId,
      if (matchedEntityRef != null) 'matched_entity_ref': matchedEntityRef,
      if (actorUid != null) 'actor_uid': actorUid,
      if (actorName != null) 'actor_name': actorName,
      if (facilityId != null) 'facility_id': facilityId,
      if (supplierId != null) 'supplier_id': supplierId,
      if (scannedAt != null) 'scanned_at': scannedAt,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ScanHistoryTableCompanion copyWith({
    Value<String>? id,
    Value<String>? eventId,
    Value<String>? rawValue,
    Value<String>? format,
    Value<String>? source,
    Value<String>? outcome,
    Value<String?>? matchedEntityType,
    Value<String?>? matchedEntityId,
    Value<String?>? matchedEntityRef,
    Value<String>? actorUid,
    Value<String>? actorName,
    Value<String>? facilityId,
    Value<String?>? supplierId,
    Value<DateTime>? scannedAt,
    Value<String>? notes,
    Value<int>? rowid,
  }) {
    return ScanHistoryTableCompanion(
      id: id ?? this.id,
      eventId: eventId ?? this.eventId,
      rawValue: rawValue ?? this.rawValue,
      format: format ?? this.format,
      source: source ?? this.source,
      outcome: outcome ?? this.outcome,
      matchedEntityType: matchedEntityType ?? this.matchedEntityType,
      matchedEntityId: matchedEntityId ?? this.matchedEntityId,
      matchedEntityRef: matchedEntityRef ?? this.matchedEntityRef,
      actorUid: actorUid ?? this.actorUid,
      actorName: actorName ?? this.actorName,
      facilityId: facilityId ?? this.facilityId,
      supplierId: supplierId ?? this.supplierId,
      scannedAt: scannedAt ?? this.scannedAt,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (rawValue.present) {
      map['raw_value'] = Variable<String>(rawValue.value);
    }
    if (format.present) {
      map['format'] = Variable<String>(format.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (matchedEntityType.present) {
      map['matched_entity_type'] = Variable<String>(matchedEntityType.value);
    }
    if (matchedEntityId.present) {
      map['matched_entity_id'] = Variable<String>(matchedEntityId.value);
    }
    if (matchedEntityRef.present) {
      map['matched_entity_ref'] = Variable<String>(matchedEntityRef.value);
    }
    if (actorUid.present) {
      map['actor_uid'] = Variable<String>(actorUid.value);
    }
    if (actorName.present) {
      map['actor_name'] = Variable<String>(actorName.value);
    }
    if (facilityId.present) {
      map['facility_id'] = Variable<String>(facilityId.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (scannedAt.present) {
      map['scanned_at'] = Variable<DateTime>(scannedAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScanHistoryTableCompanion(')
          ..write('id: $id, ')
          ..write('eventId: $eventId, ')
          ..write('rawValue: $rawValue, ')
          ..write('format: $format, ')
          ..write('source: $source, ')
          ..write('outcome: $outcome, ')
          ..write('matchedEntityType: $matchedEntityType, ')
          ..write('matchedEntityId: $matchedEntityId, ')
          ..write('matchedEntityRef: $matchedEntityRef, ')
          ..write('actorUid: $actorUid, ')
          ..write('actorName: $actorName, ')
          ..write('facilityId: $facilityId, ')
          ..write('supplierId: $supplierId, ')
          ..write('scannedAt: $scannedAt, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InspectionRecordsTableTable extends InspectionRecordsTable
    with TableInfo<$InspectionRecordsTableTable, InspectionRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InspectionRecordsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectionRefMeta = const VerificationMeta(
    'inspectionRef',
  );
  @override
  late final GeneratedColumn<String> inspectionRef = GeneratedColumn<String>(
    'inspection_ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _shipmentIdMeta = const VerificationMeta(
    'shipmentId',
  );
  @override
  late final GeneratedColumn<String> shipmentId = GeneratedColumn<String>(
    'shipment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES shipments_table (id)',
    ),
  );
  static const VerificationMeta _shipmentRefMeta = const VerificationMeta(
    'shipmentRef',
  );
  @override
  late final GeneratedColumn<String> shipmentRef = GeneratedColumn<String>(
    'shipment_ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _materialIdMeta = const VerificationMeta(
    'materialId',
  );
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
    'material_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES materials_table (id)',
    ),
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers_table (id)',
    ),
  );
  static const VerificationMeta _facilityIdMeta = const VerificationMeta(
    'facilityId',
  );
  @override
  late final GeneratedColumn<String> facilityId = GeneratedColumn<String>(
    'facility_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packingInstructionIdMeta =
      const VerificationMeta('packingInstructionId');
  @override
  late final GeneratedColumn<String> packingInstructionId =
      GeneratedColumn<String>(
        'packing_instruction_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES packing_instructions_table (id)',
        ),
      );
  static const VerificationMeta _packingSnapshotJsonMeta =
      const VerificationMeta('packingSnapshotJson');
  @override
  late final GeneratedColumn<String> packingSnapshotJson =
      GeneratedColumn<String>(
        'packing_snapshot_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _expectedQuantityMeta = const VerificationMeta(
    'expectedQuantity',
  );
  @override
  late final GeneratedColumn<int> expectedQuantity = GeneratedColumn<int>(
    'expected_quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receivedQuantityMeta = const VerificationMeta(
    'receivedQuantity',
  );
  @override
  late final GeneratedColumn<int> receivedQuantity = GeneratedColumn<int>(
    'received_quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acceptedQuantityMeta = const VerificationMeta(
    'acceptedQuantity',
  );
  @override
  late final GeneratedColumn<int> acceptedQuantity = GeneratedColumn<int>(
    'accepted_quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rejectedQuantityMeta = const VerificationMeta(
    'rejectedQuantity',
  );
  @override
  late final GeneratedColumn<int> rejectedQuantity = GeneratedColumn<int>(
    'rejected_quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packagingConditionMeta =
      const VerificationMeta('packagingCondition');
  @override
  late final GeneratedColumn<String> packagingCondition =
      GeneratedColumn<String>(
        'packaging_condition',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('unchecked'),
      );
  static const VerificationMeta _physicalDamageObservedMeta =
      const VerificationMeta('physicalDamageObserved');
  @override
  late final GeneratedColumn<bool> physicalDamageObserved =
      GeneratedColumn<bool>(
        'physical_damage_observed',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("physical_damage_observed" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _specificationCompliantMeta =
      const VerificationMeta('specificationCompliant');
  @override
  late final GeneratedColumn<bool> specificationCompliant =
      GeneratedColumn<bool>(
        'specification_compliant',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("specification_compliant" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _packingStandardCompliantMeta =
      const VerificationMeta('packingStandardCompliant');
  @override
  late final GeneratedColumn<bool> packingStandardCompliant =
      GeneratedColumn<bool>(
        'packing_standard_compliant',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("packing_standard_compliant" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _packingAbnormalitiesMeta =
      const VerificationMeta('packingAbnormalities');
  @override
  late final GeneratedColumn<String> packingAbnormalities =
      GeneratedColumn<String>(
        'packing_abnormalities',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _decisionMeta = const VerificationMeta(
    'decision',
  );
  @override
  late final GeneratedColumn<String> decision = GeneratedColumn<String>(
    'decision',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _rejectionReasonMeta = const VerificationMeta(
    'rejectionReason',
  );
  @override
  late final GeneratedColumn<String> rejectionReason = GeneratedColumn<String>(
    'rejection_reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _inspectorNameMeta = const VerificationMeta(
    'inspectorName',
  );
  @override
  late final GeneratedColumn<String> inspectorName = GeneratedColumn<String>(
    'inspector_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _checklistJsonMeta = const VerificationMeta(
    'checklistJson',
  );
  @override
  late final GeneratedColumn<String> checklistJson = GeneratedColumn<String>(
    'checklist_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectedAtMeta = const VerificationMeta(
    'inspectedAt',
  );
  @override
  late final GeneratedColumn<DateTime> inspectedAt = GeneratedColumn<DateTime>(
    'inspected_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    inspectionRef,
    shipmentId,
    shipmentRef,
    materialId,
    supplierId,
    facilityId,
    packingInstructionId,
    packingSnapshotJson,
    expectedQuantity,
    receivedQuantity,
    acceptedQuantity,
    rejectedQuantity,
    packagingCondition,
    physicalDamageObserved,
    specificationCompliant,
    packingStandardCompliant,
    packingAbnormalities,
    decision,
    rejectionReason,
    inspectorName,
    checklistJson,
    createdAt,
    inspectedAt,
    version,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inspection_records_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<InspectionRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('inspection_ref')) {
      context.handle(
        _inspectionRefMeta,
        inspectionRef.isAcceptableOrUnknown(
          data['inspection_ref']!,
          _inspectionRefMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectionRefMeta);
    }
    if (data.containsKey('shipment_id')) {
      context.handle(
        _shipmentIdMeta,
        shipmentId.isAcceptableOrUnknown(data['shipment_id']!, _shipmentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_shipmentIdMeta);
    }
    if (data.containsKey('shipment_ref')) {
      context.handle(
        _shipmentRefMeta,
        shipmentRef.isAcceptableOrUnknown(
          data['shipment_ref']!,
          _shipmentRefMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shipmentRefMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
        _materialIdMeta,
        materialId.isAcceptableOrUnknown(data['material_id']!, _materialIdMeta),
      );
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('facility_id')) {
      context.handle(
        _facilityIdMeta,
        facilityId.isAcceptableOrUnknown(data['facility_id']!, _facilityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_facilityIdMeta);
    }
    if (data.containsKey('packing_instruction_id')) {
      context.handle(
        _packingInstructionIdMeta,
        packingInstructionId.isAcceptableOrUnknown(
          data['packing_instruction_id']!,
          _packingInstructionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packingInstructionIdMeta);
    }
    if (data.containsKey('packing_snapshot_json')) {
      context.handle(
        _packingSnapshotJsonMeta,
        packingSnapshotJson.isAcceptableOrUnknown(
          data['packing_snapshot_json']!,
          _packingSnapshotJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packingSnapshotJsonMeta);
    }
    if (data.containsKey('expected_quantity')) {
      context.handle(
        _expectedQuantityMeta,
        expectedQuantity.isAcceptableOrUnknown(
          data['expected_quantity']!,
          _expectedQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedQuantityMeta);
    }
    if (data.containsKey('received_quantity')) {
      context.handle(
        _receivedQuantityMeta,
        receivedQuantity.isAcceptableOrUnknown(
          data['received_quantity']!,
          _receivedQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receivedQuantityMeta);
    }
    if (data.containsKey('accepted_quantity')) {
      context.handle(
        _acceptedQuantityMeta,
        acceptedQuantity.isAcceptableOrUnknown(
          data['accepted_quantity']!,
          _acceptedQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acceptedQuantityMeta);
    }
    if (data.containsKey('rejected_quantity')) {
      context.handle(
        _rejectedQuantityMeta,
        rejectedQuantity.isAcceptableOrUnknown(
          data['rejected_quantity']!,
          _rejectedQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rejectedQuantityMeta);
    }
    if (data.containsKey('packaging_condition')) {
      context.handle(
        _packagingConditionMeta,
        packagingCondition.isAcceptableOrUnknown(
          data['packaging_condition']!,
          _packagingConditionMeta,
        ),
      );
    }
    if (data.containsKey('physical_damage_observed')) {
      context.handle(
        _physicalDamageObservedMeta,
        physicalDamageObserved.isAcceptableOrUnknown(
          data['physical_damage_observed']!,
          _physicalDamageObservedMeta,
        ),
      );
    }
    if (data.containsKey('specification_compliant')) {
      context.handle(
        _specificationCompliantMeta,
        specificationCompliant.isAcceptableOrUnknown(
          data['specification_compliant']!,
          _specificationCompliantMeta,
        ),
      );
    }
    if (data.containsKey('packing_standard_compliant')) {
      context.handle(
        _packingStandardCompliantMeta,
        packingStandardCompliant.isAcceptableOrUnknown(
          data['packing_standard_compliant']!,
          _packingStandardCompliantMeta,
        ),
      );
    }
    if (data.containsKey('packing_abnormalities')) {
      context.handle(
        _packingAbnormalitiesMeta,
        packingAbnormalities.isAcceptableOrUnknown(
          data['packing_abnormalities']!,
          _packingAbnormalitiesMeta,
        ),
      );
    }
    if (data.containsKey('decision')) {
      context.handle(
        _decisionMeta,
        decision.isAcceptableOrUnknown(data['decision']!, _decisionMeta),
      );
    }
    if (data.containsKey('rejection_reason')) {
      context.handle(
        _rejectionReasonMeta,
        rejectionReason.isAcceptableOrUnknown(
          data['rejection_reason']!,
          _rejectionReasonMeta,
        ),
      );
    }
    if (data.containsKey('inspector_name')) {
      context.handle(
        _inspectorNameMeta,
        inspectorName.isAcceptableOrUnknown(
          data['inspector_name']!,
          _inspectorNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectorNameMeta);
    }
    if (data.containsKey('checklist_json')) {
      context.handle(
        _checklistJsonMeta,
        checklistJson.isAcceptableOrUnknown(
          data['checklist_json']!,
          _checklistJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_checklistJsonMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('inspected_at')) {
      context.handle(
        _inspectedAtMeta,
        inspectedAt.isAcceptableOrUnknown(
          data['inspected_at']!,
          _inspectedAtMeta,
        ),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InspectionRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InspectionRecordRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      inspectionRef:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}inspection_ref'],
          )!,
      shipmentId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}shipment_id'],
          )!,
      shipmentRef:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}shipment_ref'],
          )!,
      materialId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}material_id'],
          )!,
      supplierId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}supplier_id'],
          )!,
      facilityId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}facility_id'],
          )!,
      packingInstructionId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}packing_instruction_id'],
          )!,
      packingSnapshotJson:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}packing_snapshot_json'],
          )!,
      expectedQuantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}expected_quantity'],
          )!,
      receivedQuantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}received_quantity'],
          )!,
      acceptedQuantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}accepted_quantity'],
          )!,
      rejectedQuantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}rejected_quantity'],
          )!,
      packagingCondition:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}packaging_condition'],
          )!,
      physicalDamageObserved:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}physical_damage_observed'],
          )!,
      specificationCompliant:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}specification_compliant'],
          )!,
      packingStandardCompliant:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}packing_standard_compliant'],
          )!,
      packingAbnormalities:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}packing_abnormalities'],
          )!,
      decision:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}decision'],
          )!,
      rejectionReason:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}rejection_reason'],
          )!,
      inspectorName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}inspector_name'],
          )!,
      checklistJson:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}checklist_json'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
      inspectedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}inspected_at'],
      ),
      version:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}version'],
          )!,
      syncStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_status'],
          )!,
    );
  }

  @override
  $InspectionRecordsTableTable createAlias(String alias) {
    return $InspectionRecordsTableTable(attachedDatabase, alias);
  }
}

class InspectionRecordRow extends DataClass
    implements Insertable<InspectionRecordRow> {
  final String id;
  final String inspectionRef;
  final String shipmentId;
  final String shipmentRef;
  final String materialId;
  final String supplierId;
  final String facilityId;
  final String packingInstructionId;
  final String packingSnapshotJson;
  final int expectedQuantity;
  final int receivedQuantity;
  final int acceptedQuantity;
  final int rejectedQuantity;
  final String packagingCondition;
  final bool physicalDamageObserved;
  final bool specificationCompliant;
  final bool packingStandardCompliant;
  final String packingAbnormalities;
  final String decision;
  final String rejectionReason;
  final String inspectorName;
  final String checklistJson;
  final DateTime createdAt;
  final DateTime? inspectedAt;
  final int version;
  final String syncStatus;
  const InspectionRecordRow({
    required this.id,
    required this.inspectionRef,
    required this.shipmentId,
    required this.shipmentRef,
    required this.materialId,
    required this.supplierId,
    required this.facilityId,
    required this.packingInstructionId,
    required this.packingSnapshotJson,
    required this.expectedQuantity,
    required this.receivedQuantity,
    required this.acceptedQuantity,
    required this.rejectedQuantity,
    required this.packagingCondition,
    required this.physicalDamageObserved,
    required this.specificationCompliant,
    required this.packingStandardCompliant,
    required this.packingAbnormalities,
    required this.decision,
    required this.rejectionReason,
    required this.inspectorName,
    required this.checklistJson,
    required this.createdAt,
    this.inspectedAt,
    required this.version,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['inspection_ref'] = Variable<String>(inspectionRef);
    map['shipment_id'] = Variable<String>(shipmentId);
    map['shipment_ref'] = Variable<String>(shipmentRef);
    map['material_id'] = Variable<String>(materialId);
    map['supplier_id'] = Variable<String>(supplierId);
    map['facility_id'] = Variable<String>(facilityId);
    map['packing_instruction_id'] = Variable<String>(packingInstructionId);
    map['packing_snapshot_json'] = Variable<String>(packingSnapshotJson);
    map['expected_quantity'] = Variable<int>(expectedQuantity);
    map['received_quantity'] = Variable<int>(receivedQuantity);
    map['accepted_quantity'] = Variable<int>(acceptedQuantity);
    map['rejected_quantity'] = Variable<int>(rejectedQuantity);
    map['packaging_condition'] = Variable<String>(packagingCondition);
    map['physical_damage_observed'] = Variable<bool>(physicalDamageObserved);
    map['specification_compliant'] = Variable<bool>(specificationCompliant);
    map['packing_standard_compliant'] = Variable<bool>(
      packingStandardCompliant,
    );
    map['packing_abnormalities'] = Variable<String>(packingAbnormalities);
    map['decision'] = Variable<String>(decision);
    map['rejection_reason'] = Variable<String>(rejectionReason);
    map['inspector_name'] = Variable<String>(inspectorName);
    map['checklist_json'] = Variable<String>(checklistJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || inspectedAt != null) {
      map['inspected_at'] = Variable<DateTime>(inspectedAt);
    }
    map['version'] = Variable<int>(version);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  InspectionRecordsTableCompanion toCompanion(bool nullToAbsent) {
    return InspectionRecordsTableCompanion(
      id: Value(id),
      inspectionRef: Value(inspectionRef),
      shipmentId: Value(shipmentId),
      shipmentRef: Value(shipmentRef),
      materialId: Value(materialId),
      supplierId: Value(supplierId),
      facilityId: Value(facilityId),
      packingInstructionId: Value(packingInstructionId),
      packingSnapshotJson: Value(packingSnapshotJson),
      expectedQuantity: Value(expectedQuantity),
      receivedQuantity: Value(receivedQuantity),
      acceptedQuantity: Value(acceptedQuantity),
      rejectedQuantity: Value(rejectedQuantity),
      packagingCondition: Value(packagingCondition),
      physicalDamageObserved: Value(physicalDamageObserved),
      specificationCompliant: Value(specificationCompliant),
      packingStandardCompliant: Value(packingStandardCompliant),
      packingAbnormalities: Value(packingAbnormalities),
      decision: Value(decision),
      rejectionReason: Value(rejectionReason),
      inspectorName: Value(inspectorName),
      checklistJson: Value(checklistJson),
      createdAt: Value(createdAt),
      inspectedAt:
          inspectedAt == null && nullToAbsent
              ? const Value.absent()
              : Value(inspectedAt),
      version: Value(version),
      syncStatus: Value(syncStatus),
    );
  }

  factory InspectionRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InspectionRecordRow(
      id: serializer.fromJson<String>(json['id']),
      inspectionRef: serializer.fromJson<String>(json['inspectionRef']),
      shipmentId: serializer.fromJson<String>(json['shipmentId']),
      shipmentRef: serializer.fromJson<String>(json['shipmentRef']),
      materialId: serializer.fromJson<String>(json['materialId']),
      supplierId: serializer.fromJson<String>(json['supplierId']),
      facilityId: serializer.fromJson<String>(json['facilityId']),
      packingInstructionId: serializer.fromJson<String>(
        json['packingInstructionId'],
      ),
      packingSnapshotJson: serializer.fromJson<String>(
        json['packingSnapshotJson'],
      ),
      expectedQuantity: serializer.fromJson<int>(json['expectedQuantity']),
      receivedQuantity: serializer.fromJson<int>(json['receivedQuantity']),
      acceptedQuantity: serializer.fromJson<int>(json['acceptedQuantity']),
      rejectedQuantity: serializer.fromJson<int>(json['rejectedQuantity']),
      packagingCondition: serializer.fromJson<String>(
        json['packagingCondition'],
      ),
      physicalDamageObserved: serializer.fromJson<bool>(
        json['physicalDamageObserved'],
      ),
      specificationCompliant: serializer.fromJson<bool>(
        json['specificationCompliant'],
      ),
      packingStandardCompliant: serializer.fromJson<bool>(
        json['packingStandardCompliant'],
      ),
      packingAbnormalities: serializer.fromJson<String>(
        json['packingAbnormalities'],
      ),
      decision: serializer.fromJson<String>(json['decision']),
      rejectionReason: serializer.fromJson<String>(json['rejectionReason']),
      inspectorName: serializer.fromJson<String>(json['inspectorName']),
      checklistJson: serializer.fromJson<String>(json['checklistJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      inspectedAt: serializer.fromJson<DateTime?>(json['inspectedAt']),
      version: serializer.fromJson<int>(json['version']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'inspectionRef': serializer.toJson<String>(inspectionRef),
      'shipmentId': serializer.toJson<String>(shipmentId),
      'shipmentRef': serializer.toJson<String>(shipmentRef),
      'materialId': serializer.toJson<String>(materialId),
      'supplierId': serializer.toJson<String>(supplierId),
      'facilityId': serializer.toJson<String>(facilityId),
      'packingInstructionId': serializer.toJson<String>(packingInstructionId),
      'packingSnapshotJson': serializer.toJson<String>(packingSnapshotJson),
      'expectedQuantity': serializer.toJson<int>(expectedQuantity),
      'receivedQuantity': serializer.toJson<int>(receivedQuantity),
      'acceptedQuantity': serializer.toJson<int>(acceptedQuantity),
      'rejectedQuantity': serializer.toJson<int>(rejectedQuantity),
      'packagingCondition': serializer.toJson<String>(packagingCondition),
      'physicalDamageObserved': serializer.toJson<bool>(physicalDamageObserved),
      'specificationCompliant': serializer.toJson<bool>(specificationCompliant),
      'packingStandardCompliant': serializer.toJson<bool>(
        packingStandardCompliant,
      ),
      'packingAbnormalities': serializer.toJson<String>(packingAbnormalities),
      'decision': serializer.toJson<String>(decision),
      'rejectionReason': serializer.toJson<String>(rejectionReason),
      'inspectorName': serializer.toJson<String>(inspectorName),
      'checklistJson': serializer.toJson<String>(checklistJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'inspectedAt': serializer.toJson<DateTime?>(inspectedAt),
      'version': serializer.toJson<int>(version),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  InspectionRecordRow copyWith({
    String? id,
    String? inspectionRef,
    String? shipmentId,
    String? shipmentRef,
    String? materialId,
    String? supplierId,
    String? facilityId,
    String? packingInstructionId,
    String? packingSnapshotJson,
    int? expectedQuantity,
    int? receivedQuantity,
    int? acceptedQuantity,
    int? rejectedQuantity,
    String? packagingCondition,
    bool? physicalDamageObserved,
    bool? specificationCompliant,
    bool? packingStandardCompliant,
    String? packingAbnormalities,
    String? decision,
    String? rejectionReason,
    String? inspectorName,
    String? checklistJson,
    DateTime? createdAt,
    Value<DateTime?> inspectedAt = const Value.absent(),
    int? version,
    String? syncStatus,
  }) => InspectionRecordRow(
    id: id ?? this.id,
    inspectionRef: inspectionRef ?? this.inspectionRef,
    shipmentId: shipmentId ?? this.shipmentId,
    shipmentRef: shipmentRef ?? this.shipmentRef,
    materialId: materialId ?? this.materialId,
    supplierId: supplierId ?? this.supplierId,
    facilityId: facilityId ?? this.facilityId,
    packingInstructionId: packingInstructionId ?? this.packingInstructionId,
    packingSnapshotJson: packingSnapshotJson ?? this.packingSnapshotJson,
    expectedQuantity: expectedQuantity ?? this.expectedQuantity,
    receivedQuantity: receivedQuantity ?? this.receivedQuantity,
    acceptedQuantity: acceptedQuantity ?? this.acceptedQuantity,
    rejectedQuantity: rejectedQuantity ?? this.rejectedQuantity,
    packagingCondition: packagingCondition ?? this.packagingCondition,
    physicalDamageObserved:
        physicalDamageObserved ?? this.physicalDamageObserved,
    specificationCompliant:
        specificationCompliant ?? this.specificationCompliant,
    packingStandardCompliant:
        packingStandardCompliant ?? this.packingStandardCompliant,
    packingAbnormalities: packingAbnormalities ?? this.packingAbnormalities,
    decision: decision ?? this.decision,
    rejectionReason: rejectionReason ?? this.rejectionReason,
    inspectorName: inspectorName ?? this.inspectorName,
    checklistJson: checklistJson ?? this.checklistJson,
    createdAt: createdAt ?? this.createdAt,
    inspectedAt: inspectedAt.present ? inspectedAt.value : this.inspectedAt,
    version: version ?? this.version,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  InspectionRecordRow copyWithCompanion(InspectionRecordsTableCompanion data) {
    return InspectionRecordRow(
      id: data.id.present ? data.id.value : this.id,
      inspectionRef:
          data.inspectionRef.present
              ? data.inspectionRef.value
              : this.inspectionRef,
      shipmentId:
          data.shipmentId.present ? data.shipmentId.value : this.shipmentId,
      shipmentRef:
          data.shipmentRef.present ? data.shipmentRef.value : this.shipmentRef,
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      facilityId:
          data.facilityId.present ? data.facilityId.value : this.facilityId,
      packingInstructionId:
          data.packingInstructionId.present
              ? data.packingInstructionId.value
              : this.packingInstructionId,
      packingSnapshotJson:
          data.packingSnapshotJson.present
              ? data.packingSnapshotJson.value
              : this.packingSnapshotJson,
      expectedQuantity:
          data.expectedQuantity.present
              ? data.expectedQuantity.value
              : this.expectedQuantity,
      receivedQuantity:
          data.receivedQuantity.present
              ? data.receivedQuantity.value
              : this.receivedQuantity,
      acceptedQuantity:
          data.acceptedQuantity.present
              ? data.acceptedQuantity.value
              : this.acceptedQuantity,
      rejectedQuantity:
          data.rejectedQuantity.present
              ? data.rejectedQuantity.value
              : this.rejectedQuantity,
      packagingCondition:
          data.packagingCondition.present
              ? data.packagingCondition.value
              : this.packagingCondition,
      physicalDamageObserved:
          data.physicalDamageObserved.present
              ? data.physicalDamageObserved.value
              : this.physicalDamageObserved,
      specificationCompliant:
          data.specificationCompliant.present
              ? data.specificationCompliant.value
              : this.specificationCompliant,
      packingStandardCompliant:
          data.packingStandardCompliant.present
              ? data.packingStandardCompliant.value
              : this.packingStandardCompliant,
      packingAbnormalities:
          data.packingAbnormalities.present
              ? data.packingAbnormalities.value
              : this.packingAbnormalities,
      decision: data.decision.present ? data.decision.value : this.decision,
      rejectionReason:
          data.rejectionReason.present
              ? data.rejectionReason.value
              : this.rejectionReason,
      inspectorName:
          data.inspectorName.present
              ? data.inspectorName.value
              : this.inspectorName,
      checklistJson:
          data.checklistJson.present
              ? data.checklistJson.value
              : this.checklistJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      inspectedAt:
          data.inspectedAt.present ? data.inspectedAt.value : this.inspectedAt,
      version: data.version.present ? data.version.value : this.version,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InspectionRecordRow(')
          ..write('id: $id, ')
          ..write('inspectionRef: $inspectionRef, ')
          ..write('shipmentId: $shipmentId, ')
          ..write('shipmentRef: $shipmentRef, ')
          ..write('materialId: $materialId, ')
          ..write('supplierId: $supplierId, ')
          ..write('facilityId: $facilityId, ')
          ..write('packingInstructionId: $packingInstructionId, ')
          ..write('packingSnapshotJson: $packingSnapshotJson, ')
          ..write('expectedQuantity: $expectedQuantity, ')
          ..write('receivedQuantity: $receivedQuantity, ')
          ..write('acceptedQuantity: $acceptedQuantity, ')
          ..write('rejectedQuantity: $rejectedQuantity, ')
          ..write('packagingCondition: $packagingCondition, ')
          ..write('physicalDamageObserved: $physicalDamageObserved, ')
          ..write('specificationCompliant: $specificationCompliant, ')
          ..write('packingStandardCompliant: $packingStandardCompliant, ')
          ..write('packingAbnormalities: $packingAbnormalities, ')
          ..write('decision: $decision, ')
          ..write('rejectionReason: $rejectionReason, ')
          ..write('inspectorName: $inspectorName, ')
          ..write('checklistJson: $checklistJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('inspectedAt: $inspectedAt, ')
          ..write('version: $version, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    inspectionRef,
    shipmentId,
    shipmentRef,
    materialId,
    supplierId,
    facilityId,
    packingInstructionId,
    packingSnapshotJson,
    expectedQuantity,
    receivedQuantity,
    acceptedQuantity,
    rejectedQuantity,
    packagingCondition,
    physicalDamageObserved,
    specificationCompliant,
    packingStandardCompliant,
    packingAbnormalities,
    decision,
    rejectionReason,
    inspectorName,
    checklistJson,
    createdAt,
    inspectedAt,
    version,
    syncStatus,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InspectionRecordRow &&
          other.id == this.id &&
          other.inspectionRef == this.inspectionRef &&
          other.shipmentId == this.shipmentId &&
          other.shipmentRef == this.shipmentRef &&
          other.materialId == this.materialId &&
          other.supplierId == this.supplierId &&
          other.facilityId == this.facilityId &&
          other.packingInstructionId == this.packingInstructionId &&
          other.packingSnapshotJson == this.packingSnapshotJson &&
          other.expectedQuantity == this.expectedQuantity &&
          other.receivedQuantity == this.receivedQuantity &&
          other.acceptedQuantity == this.acceptedQuantity &&
          other.rejectedQuantity == this.rejectedQuantity &&
          other.packagingCondition == this.packagingCondition &&
          other.physicalDamageObserved == this.physicalDamageObserved &&
          other.specificationCompliant == this.specificationCompliant &&
          other.packingStandardCompliant == this.packingStandardCompliant &&
          other.packingAbnormalities == this.packingAbnormalities &&
          other.decision == this.decision &&
          other.rejectionReason == this.rejectionReason &&
          other.inspectorName == this.inspectorName &&
          other.checklistJson == this.checklistJson &&
          other.createdAt == this.createdAt &&
          other.inspectedAt == this.inspectedAt &&
          other.version == this.version &&
          other.syncStatus == this.syncStatus);
}

class InspectionRecordsTableCompanion
    extends UpdateCompanion<InspectionRecordRow> {
  final Value<String> id;
  final Value<String> inspectionRef;
  final Value<String> shipmentId;
  final Value<String> shipmentRef;
  final Value<String> materialId;
  final Value<String> supplierId;
  final Value<String> facilityId;
  final Value<String> packingInstructionId;
  final Value<String> packingSnapshotJson;
  final Value<int> expectedQuantity;
  final Value<int> receivedQuantity;
  final Value<int> acceptedQuantity;
  final Value<int> rejectedQuantity;
  final Value<String> packagingCondition;
  final Value<bool> physicalDamageObserved;
  final Value<bool> specificationCompliant;
  final Value<bool> packingStandardCompliant;
  final Value<String> packingAbnormalities;
  final Value<String> decision;
  final Value<String> rejectionReason;
  final Value<String> inspectorName;
  final Value<String> checklistJson;
  final Value<DateTime> createdAt;
  final Value<DateTime?> inspectedAt;
  final Value<int> version;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const InspectionRecordsTableCompanion({
    this.id = const Value.absent(),
    this.inspectionRef = const Value.absent(),
    this.shipmentId = const Value.absent(),
    this.shipmentRef = const Value.absent(),
    this.materialId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.facilityId = const Value.absent(),
    this.packingInstructionId = const Value.absent(),
    this.packingSnapshotJson = const Value.absent(),
    this.expectedQuantity = const Value.absent(),
    this.receivedQuantity = const Value.absent(),
    this.acceptedQuantity = const Value.absent(),
    this.rejectedQuantity = const Value.absent(),
    this.packagingCondition = const Value.absent(),
    this.physicalDamageObserved = const Value.absent(),
    this.specificationCompliant = const Value.absent(),
    this.packingStandardCompliant = const Value.absent(),
    this.packingAbnormalities = const Value.absent(),
    this.decision = const Value.absent(),
    this.rejectionReason = const Value.absent(),
    this.inspectorName = const Value.absent(),
    this.checklistJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.inspectedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InspectionRecordsTableCompanion.insert({
    required String id,
    required String inspectionRef,
    required String shipmentId,
    required String shipmentRef,
    required String materialId,
    required String supplierId,
    required String facilityId,
    required String packingInstructionId,
    required String packingSnapshotJson,
    required int expectedQuantity,
    required int receivedQuantity,
    required int acceptedQuantity,
    required int rejectedQuantity,
    this.packagingCondition = const Value.absent(),
    this.physicalDamageObserved = const Value.absent(),
    this.specificationCompliant = const Value.absent(),
    this.packingStandardCompliant = const Value.absent(),
    this.packingAbnormalities = const Value.absent(),
    this.decision = const Value.absent(),
    this.rejectionReason = const Value.absent(),
    required String inspectorName,
    required String checklistJson,
    required DateTime createdAt,
    this.inspectedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       inspectionRef = Value(inspectionRef),
       shipmentId = Value(shipmentId),
       shipmentRef = Value(shipmentRef),
       materialId = Value(materialId),
       supplierId = Value(supplierId),
       facilityId = Value(facilityId),
       packingInstructionId = Value(packingInstructionId),
       packingSnapshotJson = Value(packingSnapshotJson),
       expectedQuantity = Value(expectedQuantity),
       receivedQuantity = Value(receivedQuantity),
       acceptedQuantity = Value(acceptedQuantity),
       rejectedQuantity = Value(rejectedQuantity),
       inspectorName = Value(inspectorName),
       checklistJson = Value(checklistJson),
       createdAt = Value(createdAt);
  static Insertable<InspectionRecordRow> custom({
    Expression<String>? id,
    Expression<String>? inspectionRef,
    Expression<String>? shipmentId,
    Expression<String>? shipmentRef,
    Expression<String>? materialId,
    Expression<String>? supplierId,
    Expression<String>? facilityId,
    Expression<String>? packingInstructionId,
    Expression<String>? packingSnapshotJson,
    Expression<int>? expectedQuantity,
    Expression<int>? receivedQuantity,
    Expression<int>? acceptedQuantity,
    Expression<int>? rejectedQuantity,
    Expression<String>? packagingCondition,
    Expression<bool>? physicalDamageObserved,
    Expression<bool>? specificationCompliant,
    Expression<bool>? packingStandardCompliant,
    Expression<String>? packingAbnormalities,
    Expression<String>? decision,
    Expression<String>? rejectionReason,
    Expression<String>? inspectorName,
    Expression<String>? checklistJson,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? inspectedAt,
    Expression<int>? version,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (inspectionRef != null) 'inspection_ref': inspectionRef,
      if (shipmentId != null) 'shipment_id': shipmentId,
      if (shipmentRef != null) 'shipment_ref': shipmentRef,
      if (materialId != null) 'material_id': materialId,
      if (supplierId != null) 'supplier_id': supplierId,
      if (facilityId != null) 'facility_id': facilityId,
      if (packingInstructionId != null)
        'packing_instruction_id': packingInstructionId,
      if (packingSnapshotJson != null)
        'packing_snapshot_json': packingSnapshotJson,
      if (expectedQuantity != null) 'expected_quantity': expectedQuantity,
      if (receivedQuantity != null) 'received_quantity': receivedQuantity,
      if (acceptedQuantity != null) 'accepted_quantity': acceptedQuantity,
      if (rejectedQuantity != null) 'rejected_quantity': rejectedQuantity,
      if (packagingCondition != null) 'packaging_condition': packagingCondition,
      if (physicalDamageObserved != null)
        'physical_damage_observed': physicalDamageObserved,
      if (specificationCompliant != null)
        'specification_compliant': specificationCompliant,
      if (packingStandardCompliant != null)
        'packing_standard_compliant': packingStandardCompliant,
      if (packingAbnormalities != null)
        'packing_abnormalities': packingAbnormalities,
      if (decision != null) 'decision': decision,
      if (rejectionReason != null) 'rejection_reason': rejectionReason,
      if (inspectorName != null) 'inspector_name': inspectorName,
      if (checklistJson != null) 'checklist_json': checklistJson,
      if (createdAt != null) 'created_at': createdAt,
      if (inspectedAt != null) 'inspected_at': inspectedAt,
      if (version != null) 'version': version,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InspectionRecordsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? inspectionRef,
    Value<String>? shipmentId,
    Value<String>? shipmentRef,
    Value<String>? materialId,
    Value<String>? supplierId,
    Value<String>? facilityId,
    Value<String>? packingInstructionId,
    Value<String>? packingSnapshotJson,
    Value<int>? expectedQuantity,
    Value<int>? receivedQuantity,
    Value<int>? acceptedQuantity,
    Value<int>? rejectedQuantity,
    Value<String>? packagingCondition,
    Value<bool>? physicalDamageObserved,
    Value<bool>? specificationCompliant,
    Value<bool>? packingStandardCompliant,
    Value<String>? packingAbnormalities,
    Value<String>? decision,
    Value<String>? rejectionReason,
    Value<String>? inspectorName,
    Value<String>? checklistJson,
    Value<DateTime>? createdAt,
    Value<DateTime?>? inspectedAt,
    Value<int>? version,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return InspectionRecordsTableCompanion(
      id: id ?? this.id,
      inspectionRef: inspectionRef ?? this.inspectionRef,
      shipmentId: shipmentId ?? this.shipmentId,
      shipmentRef: shipmentRef ?? this.shipmentRef,
      materialId: materialId ?? this.materialId,
      supplierId: supplierId ?? this.supplierId,
      facilityId: facilityId ?? this.facilityId,
      packingInstructionId: packingInstructionId ?? this.packingInstructionId,
      packingSnapshotJson: packingSnapshotJson ?? this.packingSnapshotJson,
      expectedQuantity: expectedQuantity ?? this.expectedQuantity,
      receivedQuantity: receivedQuantity ?? this.receivedQuantity,
      acceptedQuantity: acceptedQuantity ?? this.acceptedQuantity,
      rejectedQuantity: rejectedQuantity ?? this.rejectedQuantity,
      packagingCondition: packagingCondition ?? this.packagingCondition,
      physicalDamageObserved:
          physicalDamageObserved ?? this.physicalDamageObserved,
      specificationCompliant:
          specificationCompliant ?? this.specificationCompliant,
      packingStandardCompliant:
          packingStandardCompliant ?? this.packingStandardCompliant,
      packingAbnormalities: packingAbnormalities ?? this.packingAbnormalities,
      decision: decision ?? this.decision,
      rejectionReason: rejectionReason ?? this.rejectionReason,
      inspectorName: inspectorName ?? this.inspectorName,
      checklistJson: checklistJson ?? this.checklistJson,
      createdAt: createdAt ?? this.createdAt,
      inspectedAt: inspectedAt ?? this.inspectedAt,
      version: version ?? this.version,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (inspectionRef.present) {
      map['inspection_ref'] = Variable<String>(inspectionRef.value);
    }
    if (shipmentId.present) {
      map['shipment_id'] = Variable<String>(shipmentId.value);
    }
    if (shipmentRef.present) {
      map['shipment_ref'] = Variable<String>(shipmentRef.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (facilityId.present) {
      map['facility_id'] = Variable<String>(facilityId.value);
    }
    if (packingInstructionId.present) {
      map['packing_instruction_id'] = Variable<String>(
        packingInstructionId.value,
      );
    }
    if (packingSnapshotJson.present) {
      map['packing_snapshot_json'] = Variable<String>(
        packingSnapshotJson.value,
      );
    }
    if (expectedQuantity.present) {
      map['expected_quantity'] = Variable<int>(expectedQuantity.value);
    }
    if (receivedQuantity.present) {
      map['received_quantity'] = Variable<int>(receivedQuantity.value);
    }
    if (acceptedQuantity.present) {
      map['accepted_quantity'] = Variable<int>(acceptedQuantity.value);
    }
    if (rejectedQuantity.present) {
      map['rejected_quantity'] = Variable<int>(rejectedQuantity.value);
    }
    if (packagingCondition.present) {
      map['packaging_condition'] = Variable<String>(packagingCondition.value);
    }
    if (physicalDamageObserved.present) {
      map['physical_damage_observed'] = Variable<bool>(
        physicalDamageObserved.value,
      );
    }
    if (specificationCompliant.present) {
      map['specification_compliant'] = Variable<bool>(
        specificationCompliant.value,
      );
    }
    if (packingStandardCompliant.present) {
      map['packing_standard_compliant'] = Variable<bool>(
        packingStandardCompliant.value,
      );
    }
    if (packingAbnormalities.present) {
      map['packing_abnormalities'] = Variable<String>(
        packingAbnormalities.value,
      );
    }
    if (decision.present) {
      map['decision'] = Variable<String>(decision.value);
    }
    if (rejectionReason.present) {
      map['rejection_reason'] = Variable<String>(rejectionReason.value);
    }
    if (inspectorName.present) {
      map['inspector_name'] = Variable<String>(inspectorName.value);
    }
    if (checklistJson.present) {
      map['checklist_json'] = Variable<String>(checklistJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (inspectedAt.present) {
      map['inspected_at'] = Variable<DateTime>(inspectedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InspectionRecordsTableCompanion(')
          ..write('id: $id, ')
          ..write('inspectionRef: $inspectionRef, ')
          ..write('shipmentId: $shipmentId, ')
          ..write('shipmentRef: $shipmentRef, ')
          ..write('materialId: $materialId, ')
          ..write('supplierId: $supplierId, ')
          ..write('facilityId: $facilityId, ')
          ..write('packingInstructionId: $packingInstructionId, ')
          ..write('packingSnapshotJson: $packingSnapshotJson, ')
          ..write('expectedQuantity: $expectedQuantity, ')
          ..write('receivedQuantity: $receivedQuantity, ')
          ..write('acceptedQuantity: $acceptedQuantity, ')
          ..write('rejectedQuantity: $rejectedQuantity, ')
          ..write('packagingCondition: $packagingCondition, ')
          ..write('physicalDamageObserved: $physicalDamageObserved, ')
          ..write('specificationCompliant: $specificationCompliant, ')
          ..write('packingStandardCompliant: $packingStandardCompliant, ')
          ..write('packingAbnormalities: $packingAbnormalities, ')
          ..write('decision: $decision, ')
          ..write('rejectionReason: $rejectionReason, ')
          ..write('inspectorName: $inspectorName, ')
          ..write('checklistJson: $checklistJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('inspectedAt: $inspectedAt, ')
          ..write('version: $version, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InspectionEvidenceTableTable extends InspectionEvidenceTable
    with TableInfo<$InspectionEvidenceTableTable, InspectionEvidenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InspectionEvidenceTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectionIdMeta = const VerificationMeta(
    'inspectionId',
  );
  @override
  late final GeneratedColumn<String> inspectionId = GeneratedColumn<String>(
    'inspection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES inspection_records_table (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _localFilePathMeta = const VerificationMeta(
    'localFilePath',
  );
  @override
  late final GeneratedColumn<String> localFilePath = GeneratedColumn<String>(
    'local_file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _capturedByMeta = const VerificationMeta(
    'capturedBy',
  );
  @override
  late final GeneratedColumn<String> capturedBy = GeneratedColumn<String>(
    'captured_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _capturedAtMeta = const VerificationMeta(
    'capturedAt',
  );
  @override
  late final GeneratedColumn<DateTime> capturedAt = GeneratedColumn<DateTime>(
    'captured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_create'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    inspectionId,
    localFilePath,
    mimeType,
    caption,
    capturedBy,
    capturedAt,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inspection_evidence_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<InspectionEvidenceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('inspection_id')) {
      context.handle(
        _inspectionIdMeta,
        inspectionId.isAcceptableOrUnknown(
          data['inspection_id']!,
          _inspectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectionIdMeta);
    }
    if (data.containsKey('local_file_path')) {
      context.handle(
        _localFilePathMeta,
        localFilePath.isAcceptableOrUnknown(
          data['local_file_path']!,
          _localFilePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localFilePathMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mimeTypeMeta);
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    }
    if (data.containsKey('captured_by')) {
      context.handle(
        _capturedByMeta,
        capturedBy.isAcceptableOrUnknown(data['captured_by']!, _capturedByMeta),
      );
    } else if (isInserting) {
      context.missing(_capturedByMeta);
    }
    if (data.containsKey('captured_at')) {
      context.handle(
        _capturedAtMeta,
        capturedAt.isAcceptableOrUnknown(data['captured_at']!, _capturedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_capturedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InspectionEvidenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InspectionEvidenceRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      inspectionId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}inspection_id'],
          )!,
      localFilePath:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}local_file_path'],
          )!,
      mimeType:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}mime_type'],
          )!,
      caption:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}caption'],
          )!,
      capturedBy:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}captured_by'],
          )!,
      capturedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}captured_at'],
          )!,
      syncStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_status'],
          )!,
    );
  }

  @override
  $InspectionEvidenceTableTable createAlias(String alias) {
    return $InspectionEvidenceTableTable(attachedDatabase, alias);
  }
}

class InspectionEvidenceRow extends DataClass
    implements Insertable<InspectionEvidenceRow> {
  final String id;
  final String inspectionId;
  final String localFilePath;
  final String mimeType;
  final String caption;
  final String capturedBy;
  final DateTime capturedAt;
  final String syncStatus;
  const InspectionEvidenceRow({
    required this.id,
    required this.inspectionId,
    required this.localFilePath,
    required this.mimeType,
    required this.caption,
    required this.capturedBy,
    required this.capturedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['inspection_id'] = Variable<String>(inspectionId);
    map['local_file_path'] = Variable<String>(localFilePath);
    map['mime_type'] = Variable<String>(mimeType);
    map['caption'] = Variable<String>(caption);
    map['captured_by'] = Variable<String>(capturedBy);
    map['captured_at'] = Variable<DateTime>(capturedAt);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  InspectionEvidenceTableCompanion toCompanion(bool nullToAbsent) {
    return InspectionEvidenceTableCompanion(
      id: Value(id),
      inspectionId: Value(inspectionId),
      localFilePath: Value(localFilePath),
      mimeType: Value(mimeType),
      caption: Value(caption),
      capturedBy: Value(capturedBy),
      capturedAt: Value(capturedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory InspectionEvidenceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InspectionEvidenceRow(
      id: serializer.fromJson<String>(json['id']),
      inspectionId: serializer.fromJson<String>(json['inspectionId']),
      localFilePath: serializer.fromJson<String>(json['localFilePath']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      caption: serializer.fromJson<String>(json['caption']),
      capturedBy: serializer.fromJson<String>(json['capturedBy']),
      capturedAt: serializer.fromJson<DateTime>(json['capturedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'inspectionId': serializer.toJson<String>(inspectionId),
      'localFilePath': serializer.toJson<String>(localFilePath),
      'mimeType': serializer.toJson<String>(mimeType),
      'caption': serializer.toJson<String>(caption),
      'capturedBy': serializer.toJson<String>(capturedBy),
      'capturedAt': serializer.toJson<DateTime>(capturedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  InspectionEvidenceRow copyWith({
    String? id,
    String? inspectionId,
    String? localFilePath,
    String? mimeType,
    String? caption,
    String? capturedBy,
    DateTime? capturedAt,
    String? syncStatus,
  }) => InspectionEvidenceRow(
    id: id ?? this.id,
    inspectionId: inspectionId ?? this.inspectionId,
    localFilePath: localFilePath ?? this.localFilePath,
    mimeType: mimeType ?? this.mimeType,
    caption: caption ?? this.caption,
    capturedBy: capturedBy ?? this.capturedBy,
    capturedAt: capturedAt ?? this.capturedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  InspectionEvidenceRow copyWithCompanion(
    InspectionEvidenceTableCompanion data,
  ) {
    return InspectionEvidenceRow(
      id: data.id.present ? data.id.value : this.id,
      inspectionId:
          data.inspectionId.present
              ? data.inspectionId.value
              : this.inspectionId,
      localFilePath:
          data.localFilePath.present
              ? data.localFilePath.value
              : this.localFilePath,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      caption: data.caption.present ? data.caption.value : this.caption,
      capturedBy:
          data.capturedBy.present ? data.capturedBy.value : this.capturedBy,
      capturedAt:
          data.capturedAt.present ? data.capturedAt.value : this.capturedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InspectionEvidenceRow(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('mimeType: $mimeType, ')
          ..write('caption: $caption, ')
          ..write('capturedBy: $capturedBy, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    inspectionId,
    localFilePath,
    mimeType,
    caption,
    capturedBy,
    capturedAt,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InspectionEvidenceRow &&
          other.id == this.id &&
          other.inspectionId == this.inspectionId &&
          other.localFilePath == this.localFilePath &&
          other.mimeType == this.mimeType &&
          other.caption == this.caption &&
          other.capturedBy == this.capturedBy &&
          other.capturedAt == this.capturedAt &&
          other.syncStatus == this.syncStatus);
}

class InspectionEvidenceTableCompanion
    extends UpdateCompanion<InspectionEvidenceRow> {
  final Value<String> id;
  final Value<String> inspectionId;
  final Value<String> localFilePath;
  final Value<String> mimeType;
  final Value<String> caption;
  final Value<String> capturedBy;
  final Value<DateTime> capturedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const InspectionEvidenceTableCompanion({
    this.id = const Value.absent(),
    this.inspectionId = const Value.absent(),
    this.localFilePath = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.caption = const Value.absent(),
    this.capturedBy = const Value.absent(),
    this.capturedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InspectionEvidenceTableCompanion.insert({
    required String id,
    required String inspectionId,
    required String localFilePath,
    required String mimeType,
    this.caption = const Value.absent(),
    required String capturedBy,
    required DateTime capturedAt,
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       inspectionId = Value(inspectionId),
       localFilePath = Value(localFilePath),
       mimeType = Value(mimeType),
       capturedBy = Value(capturedBy),
       capturedAt = Value(capturedAt);
  static Insertable<InspectionEvidenceRow> custom({
    Expression<String>? id,
    Expression<String>? inspectionId,
    Expression<String>? localFilePath,
    Expression<String>? mimeType,
    Expression<String>? caption,
    Expression<String>? capturedBy,
    Expression<DateTime>? capturedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (inspectionId != null) 'inspection_id': inspectionId,
      if (localFilePath != null) 'local_file_path': localFilePath,
      if (mimeType != null) 'mime_type': mimeType,
      if (caption != null) 'caption': caption,
      if (capturedBy != null) 'captured_by': capturedBy,
      if (capturedAt != null) 'captured_at': capturedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InspectionEvidenceTableCompanion copyWith({
    Value<String>? id,
    Value<String>? inspectionId,
    Value<String>? localFilePath,
    Value<String>? mimeType,
    Value<String>? caption,
    Value<String>? capturedBy,
    Value<DateTime>? capturedAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return InspectionEvidenceTableCompanion(
      id: id ?? this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      localFilePath: localFilePath ?? this.localFilePath,
      mimeType: mimeType ?? this.mimeType,
      caption: caption ?? this.caption,
      capturedBy: capturedBy ?? this.capturedBy,
      capturedAt: capturedAt ?? this.capturedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (inspectionId.present) {
      map['inspection_id'] = Variable<String>(inspectionId.value);
    }
    if (localFilePath.present) {
      map['local_file_path'] = Variable<String>(localFilePath.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (capturedBy.present) {
      map['captured_by'] = Variable<String>(capturedBy.value);
    }
    if (capturedAt.present) {
      map['captured_at'] = Variable<DateTime>(capturedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InspectionEvidenceTableCompanion(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('mimeType: $mimeType, ')
          ..write('caption: $caption, ')
          ..write('capturedBy: $capturedBy, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $QuarantineRecordsTableTable extends QuarantineRecordsTable
    with TableInfo<$QuarantineRecordsTableTable, QuarantineRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuarantineRecordsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _materialIdMeta = const VerificationMeta(
    'materialId',
  );
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
    'material_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES materials_table (id)',
    ),
  );
  static const VerificationMeta _shipmentIdMeta = const VerificationMeta(
    'shipmentId',
  );
  @override
  late final GeneratedColumn<String> shipmentId = GeneratedColumn<String>(
    'shipment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES shipments_table (id)',
    ),
  );
  static const VerificationMeta _shipmentRefMeta = const VerificationMeta(
    'shipmentRef',
  );
  @override
  late final GeneratedColumn<String> shipmentRef = GeneratedColumn<String>(
    'shipment_ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectionIdMeta = const VerificationMeta(
    'inspectionId',
  );
  @override
  late final GeneratedColumn<String> inspectionId = GeneratedColumn<String>(
    'inspection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES inspection_records_table (id)',
    ),
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers_table (id)',
    ),
  );
  static const VerificationMeta _facilityIdMeta = const VerificationMeta(
    'facilityId',
  );
  @override
  late final GeneratedColumn<String> facilityId = GeneratedColumn<String>(
    'facility_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quarantineZoneCodeMeta =
      const VerificationMeta('quarantineZoneCode');
  @override
  late final GeneratedColumn<String> quarantineZoneCode =
      GeneratedColumn<String>(
        'quarantine_zone_code',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dispositionStatusMeta = const VerificationMeta(
    'dispositionStatus',
  );
  @override
  late final GeneratedColumn<String> dispositionStatus =
      GeneratedColumn<String>(
        'disposition_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('Recommended'),
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_create'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    materialId,
    shipmentId,
    shipmentRef,
    inspectionId,
    supplierId,
    facilityId,
    quarantineZoneCode,
    quantity,
    unit,
    reason,
    dispositionStatus,
    createdAt,
    version,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quarantine_records_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuarantineRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
        _materialIdMeta,
        materialId.isAcceptableOrUnknown(data['material_id']!, _materialIdMeta),
      );
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('shipment_id')) {
      context.handle(
        _shipmentIdMeta,
        shipmentId.isAcceptableOrUnknown(data['shipment_id']!, _shipmentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_shipmentIdMeta);
    }
    if (data.containsKey('shipment_ref')) {
      context.handle(
        _shipmentRefMeta,
        shipmentRef.isAcceptableOrUnknown(
          data['shipment_ref']!,
          _shipmentRefMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shipmentRefMeta);
    }
    if (data.containsKey('inspection_id')) {
      context.handle(
        _inspectionIdMeta,
        inspectionId.isAcceptableOrUnknown(
          data['inspection_id']!,
          _inspectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectionIdMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('facility_id')) {
      context.handle(
        _facilityIdMeta,
        facilityId.isAcceptableOrUnknown(data['facility_id']!, _facilityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_facilityIdMeta);
    }
    if (data.containsKey('quarantine_zone_code')) {
      context.handle(
        _quarantineZoneCodeMeta,
        quarantineZoneCode.isAcceptableOrUnknown(
          data['quarantine_zone_code']!,
          _quarantineZoneCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quarantineZoneCodeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('disposition_status')) {
      context.handle(
        _dispositionStatusMeta,
        dispositionStatus.isAcceptableOrUnknown(
          data['disposition_status']!,
          _dispositionStatusMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuarantineRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuarantineRecordRow(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      materialId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}material_id'],
          )!,
      shipmentId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}shipment_id'],
          )!,
      shipmentRef:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}shipment_ref'],
          )!,
      inspectionId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}inspection_id'],
          )!,
      supplierId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}supplier_id'],
          )!,
      facilityId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}facility_id'],
          )!,
      quarantineZoneCode:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}quarantine_zone_code'],
          )!,
      quantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}quantity'],
          )!,
      unit:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}unit'],
          )!,
      reason:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}reason'],
          )!,
      dispositionStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}disposition_status'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
      version:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}version'],
          )!,
      syncStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_status'],
          )!,
    );
  }

  @override
  $QuarantineRecordsTableTable createAlias(String alias) {
    return $QuarantineRecordsTableTable(attachedDatabase, alias);
  }
}

class QuarantineRecordRow extends DataClass
    implements Insertable<QuarantineRecordRow> {
  final String id;
  final String materialId;
  final String shipmentId;
  final String shipmentRef;
  final String inspectionId;
  final String supplierId;
  final String facilityId;
  final String quarantineZoneCode;
  final int quantity;
  final String unit;
  final String reason;
  final String dispositionStatus;
  final DateTime createdAt;
  final int version;
  final String syncStatus;
  const QuarantineRecordRow({
    required this.id,
    required this.materialId,
    required this.shipmentId,
    required this.shipmentRef,
    required this.inspectionId,
    required this.supplierId,
    required this.facilityId,
    required this.quarantineZoneCode,
    required this.quantity,
    required this.unit,
    required this.reason,
    required this.dispositionStatus,
    required this.createdAt,
    required this.version,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['material_id'] = Variable<String>(materialId);
    map['shipment_id'] = Variable<String>(shipmentId);
    map['shipment_ref'] = Variable<String>(shipmentRef);
    map['inspection_id'] = Variable<String>(inspectionId);
    map['supplier_id'] = Variable<String>(supplierId);
    map['facility_id'] = Variable<String>(facilityId);
    map['quarantine_zone_code'] = Variable<String>(quarantineZoneCode);
    map['quantity'] = Variable<int>(quantity);
    map['unit'] = Variable<String>(unit);
    map['reason'] = Variable<String>(reason);
    map['disposition_status'] = Variable<String>(dispositionStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['version'] = Variable<int>(version);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  QuarantineRecordsTableCompanion toCompanion(bool nullToAbsent) {
    return QuarantineRecordsTableCompanion(
      id: Value(id),
      materialId: Value(materialId),
      shipmentId: Value(shipmentId),
      shipmentRef: Value(shipmentRef),
      inspectionId: Value(inspectionId),
      supplierId: Value(supplierId),
      facilityId: Value(facilityId),
      quarantineZoneCode: Value(quarantineZoneCode),
      quantity: Value(quantity),
      unit: Value(unit),
      reason: Value(reason),
      dispositionStatus: Value(dispositionStatus),
      createdAt: Value(createdAt),
      version: Value(version),
      syncStatus: Value(syncStatus),
    );
  }

  factory QuarantineRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuarantineRecordRow(
      id: serializer.fromJson<String>(json['id']),
      materialId: serializer.fromJson<String>(json['materialId']),
      shipmentId: serializer.fromJson<String>(json['shipmentId']),
      shipmentRef: serializer.fromJson<String>(json['shipmentRef']),
      inspectionId: serializer.fromJson<String>(json['inspectionId']),
      supplierId: serializer.fromJson<String>(json['supplierId']),
      facilityId: serializer.fromJson<String>(json['facilityId']),
      quarantineZoneCode: serializer.fromJson<String>(
        json['quarantineZoneCode'],
      ),
      quantity: serializer.fromJson<int>(json['quantity']),
      unit: serializer.fromJson<String>(json['unit']),
      reason: serializer.fromJson<String>(json['reason']),
      dispositionStatus: serializer.fromJson<String>(json['dispositionStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      version: serializer.fromJson<int>(json['version']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'materialId': serializer.toJson<String>(materialId),
      'shipmentId': serializer.toJson<String>(shipmentId),
      'shipmentRef': serializer.toJson<String>(shipmentRef),
      'inspectionId': serializer.toJson<String>(inspectionId),
      'supplierId': serializer.toJson<String>(supplierId),
      'facilityId': serializer.toJson<String>(facilityId),
      'quarantineZoneCode': serializer.toJson<String>(quarantineZoneCode),
      'quantity': serializer.toJson<int>(quantity),
      'unit': serializer.toJson<String>(unit),
      'reason': serializer.toJson<String>(reason),
      'dispositionStatus': serializer.toJson<String>(dispositionStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'version': serializer.toJson<int>(version),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  QuarantineRecordRow copyWith({
    String? id,
    String? materialId,
    String? shipmentId,
    String? shipmentRef,
    String? inspectionId,
    String? supplierId,
    String? facilityId,
    String? quarantineZoneCode,
    int? quantity,
    String? unit,
    String? reason,
    String? dispositionStatus,
    DateTime? createdAt,
    int? version,
    String? syncStatus,
  }) => QuarantineRecordRow(
    id: id ?? this.id,
    materialId: materialId ?? this.materialId,
    shipmentId: shipmentId ?? this.shipmentId,
    shipmentRef: shipmentRef ?? this.shipmentRef,
    inspectionId: inspectionId ?? this.inspectionId,
    supplierId: supplierId ?? this.supplierId,
    facilityId: facilityId ?? this.facilityId,
    quarantineZoneCode: quarantineZoneCode ?? this.quarantineZoneCode,
    quantity: quantity ?? this.quantity,
    unit: unit ?? this.unit,
    reason: reason ?? this.reason,
    dispositionStatus: dispositionStatus ?? this.dispositionStatus,
    createdAt: createdAt ?? this.createdAt,
    version: version ?? this.version,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  QuarantineRecordRow copyWithCompanion(QuarantineRecordsTableCompanion data) {
    return QuarantineRecordRow(
      id: data.id.present ? data.id.value : this.id,
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      shipmentId:
          data.shipmentId.present ? data.shipmentId.value : this.shipmentId,
      shipmentRef:
          data.shipmentRef.present ? data.shipmentRef.value : this.shipmentRef,
      inspectionId:
          data.inspectionId.present
              ? data.inspectionId.value
              : this.inspectionId,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      facilityId:
          data.facilityId.present ? data.facilityId.value : this.facilityId,
      quarantineZoneCode:
          data.quarantineZoneCode.present
              ? data.quarantineZoneCode.value
              : this.quarantineZoneCode,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      reason: data.reason.present ? data.reason.value : this.reason,
      dispositionStatus:
          data.dispositionStatus.present
              ? data.dispositionStatus.value
              : this.dispositionStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      version: data.version.present ? data.version.value : this.version,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuarantineRecordRow(')
          ..write('id: $id, ')
          ..write('materialId: $materialId, ')
          ..write('shipmentId: $shipmentId, ')
          ..write('shipmentRef: $shipmentRef, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('supplierId: $supplierId, ')
          ..write('facilityId: $facilityId, ')
          ..write('quarantineZoneCode: $quarantineZoneCode, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('reason: $reason, ')
          ..write('dispositionStatus: $dispositionStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('version: $version, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    materialId,
    shipmentId,
    shipmentRef,
    inspectionId,
    supplierId,
    facilityId,
    quarantineZoneCode,
    quantity,
    unit,
    reason,
    dispositionStatus,
    createdAt,
    version,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuarantineRecordRow &&
          other.id == this.id &&
          other.materialId == this.materialId &&
          other.shipmentId == this.shipmentId &&
          other.shipmentRef == this.shipmentRef &&
          other.inspectionId == this.inspectionId &&
          other.supplierId == this.supplierId &&
          other.facilityId == this.facilityId &&
          other.quarantineZoneCode == this.quarantineZoneCode &&
          other.quantity == this.quantity &&
          other.unit == this.unit &&
          other.reason == this.reason &&
          other.dispositionStatus == this.dispositionStatus &&
          other.createdAt == this.createdAt &&
          other.version == this.version &&
          other.syncStatus == this.syncStatus);
}

class QuarantineRecordsTableCompanion
    extends UpdateCompanion<QuarantineRecordRow> {
  final Value<String> id;
  final Value<String> materialId;
  final Value<String> shipmentId;
  final Value<String> shipmentRef;
  final Value<String> inspectionId;
  final Value<String> supplierId;
  final Value<String> facilityId;
  final Value<String> quarantineZoneCode;
  final Value<int> quantity;
  final Value<String> unit;
  final Value<String> reason;
  final Value<String> dispositionStatus;
  final Value<DateTime> createdAt;
  final Value<int> version;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const QuarantineRecordsTableCompanion({
    this.id = const Value.absent(),
    this.materialId = const Value.absent(),
    this.shipmentId = const Value.absent(),
    this.shipmentRef = const Value.absent(),
    this.inspectionId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.facilityId = const Value.absent(),
    this.quarantineZoneCode = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.reason = const Value.absent(),
    this.dispositionStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.version = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  QuarantineRecordsTableCompanion.insert({
    required String id,
    required String materialId,
    required String shipmentId,
    required String shipmentRef,
    required String inspectionId,
    required String supplierId,
    required String facilityId,
    required String quarantineZoneCode,
    required int quantity,
    required String unit,
    required String reason,
    this.dispositionStatus = const Value.absent(),
    required DateTime createdAt,
    this.version = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       materialId = Value(materialId),
       shipmentId = Value(shipmentId),
       shipmentRef = Value(shipmentRef),
       inspectionId = Value(inspectionId),
       supplierId = Value(supplierId),
       facilityId = Value(facilityId),
       quarantineZoneCode = Value(quarantineZoneCode),
       quantity = Value(quantity),
       unit = Value(unit),
       reason = Value(reason),
       createdAt = Value(createdAt);
  static Insertable<QuarantineRecordRow> custom({
    Expression<String>? id,
    Expression<String>? materialId,
    Expression<String>? shipmentId,
    Expression<String>? shipmentRef,
    Expression<String>? inspectionId,
    Expression<String>? supplierId,
    Expression<String>? facilityId,
    Expression<String>? quarantineZoneCode,
    Expression<int>? quantity,
    Expression<String>? unit,
    Expression<String>? reason,
    Expression<String>? dispositionStatus,
    Expression<DateTime>? createdAt,
    Expression<int>? version,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (materialId != null) 'material_id': materialId,
      if (shipmentId != null) 'shipment_id': shipmentId,
      if (shipmentRef != null) 'shipment_ref': shipmentRef,
      if (inspectionId != null) 'inspection_id': inspectionId,
      if (supplierId != null) 'supplier_id': supplierId,
      if (facilityId != null) 'facility_id': facilityId,
      if (quarantineZoneCode != null)
        'quarantine_zone_code': quarantineZoneCode,
      if (quantity != null) 'quantity': quantity,
      if (unit != null) 'unit': unit,
      if (reason != null) 'reason': reason,
      if (dispositionStatus != null) 'disposition_status': dispositionStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (version != null) 'version': version,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  QuarantineRecordsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? materialId,
    Value<String>? shipmentId,
    Value<String>? shipmentRef,
    Value<String>? inspectionId,
    Value<String>? supplierId,
    Value<String>? facilityId,
    Value<String>? quarantineZoneCode,
    Value<int>? quantity,
    Value<String>? unit,
    Value<String>? reason,
    Value<String>? dispositionStatus,
    Value<DateTime>? createdAt,
    Value<int>? version,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return QuarantineRecordsTableCompanion(
      id: id ?? this.id,
      materialId: materialId ?? this.materialId,
      shipmentId: shipmentId ?? this.shipmentId,
      shipmentRef: shipmentRef ?? this.shipmentRef,
      inspectionId: inspectionId ?? this.inspectionId,
      supplierId: supplierId ?? this.supplierId,
      facilityId: facilityId ?? this.facilityId,
      quarantineZoneCode: quarantineZoneCode ?? this.quarantineZoneCode,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      reason: reason ?? this.reason,
      dispositionStatus: dispositionStatus ?? this.dispositionStatus,
      createdAt: createdAt ?? this.createdAt,
      version: version ?? this.version,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (shipmentId.present) {
      map['shipment_id'] = Variable<String>(shipmentId.value);
    }
    if (shipmentRef.present) {
      map['shipment_ref'] = Variable<String>(shipmentRef.value);
    }
    if (inspectionId.present) {
      map['inspection_id'] = Variable<String>(inspectionId.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (facilityId.present) {
      map['facility_id'] = Variable<String>(facilityId.value);
    }
    if (quarantineZoneCode.present) {
      map['quarantine_zone_code'] = Variable<String>(quarantineZoneCode.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (dispositionStatus.present) {
      map['disposition_status'] = Variable<String>(dispositionStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuarantineRecordsTableCompanion(')
          ..write('id: $id, ')
          ..write('materialId: $materialId, ')
          ..write('shipmentId: $shipmentId, ')
          ..write('shipmentRef: $shipmentRef, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('supplierId: $supplierId, ')
          ..write('facilityId: $facilityId, ')
          ..write('quarantineZoneCode: $quarantineZoneCode, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('reason: $reason, ')
          ..write('dispositionStatus: $dispositionStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('version: $version, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTableTable usersTable = $UsersTableTable(this);
  late final $SuppliersTableTable suppliersTable = $SuppliersTableTable(this);
  late final $WarehouseLocationsTableTable warehouseLocationsTable =
      $WarehouseLocationsTableTable(this);
  late final $MaterialsTableTable materialsTable = $MaterialsTableTable(this);
  late final $SyncOutboxTableTable syncOutboxTable = $SyncOutboxTableTable(
    this,
  );
  late final $AuditEventsTableTable auditEventsTable = $AuditEventsTableTable(
    this,
  );
  late final $PackingInstructionsTableTable packingInstructionsTable =
      $PackingInstructionsTableTable(this);
  late final $PurchaseOrdersTableTable purchaseOrdersTable =
      $PurchaseOrdersTableTable(this);
  late final $PackingAcknowledgementsTableTable packingAcknowledgementsTable =
      $PackingAcknowledgementsTableTable(this);
  late final $ShipmentsTableTable shipmentsTable = $ShipmentsTableTable(this);
  late final $ShipmentCheckpointsTableTable shipmentCheckpointsTable =
      $ShipmentCheckpointsTableTable(this);
  late final $VehicleArrivalsTableTable vehicleArrivalsTable =
      $VehicleArrivalsTableTable(this);
  late final $ScanHistoryTableTable scanHistoryTable = $ScanHistoryTableTable(
    this,
  );
  late final $InspectionRecordsTableTable inspectionRecordsTable =
      $InspectionRecordsTableTable(this);
  late final $InspectionEvidenceTableTable inspectionEvidenceTable =
      $InspectionEvidenceTableTable(this);
  late final $QuarantineRecordsTableTable quarantineRecordsTable =
      $QuarantineRecordsTableTable(this);
  late final Index idxPackingInstructionsMaterial = Index(
    'idx_packing_instructions_material',
    'CREATE INDEX idx_packing_instructions_material ON packing_instructions_table (material_id)',
  );
  late final Index idxPurchaseOrdersSupplier = Index(
    'idx_purchase_orders_supplier',
    'CREATE INDEX idx_purchase_orders_supplier ON purchase_orders_table (supplier_id)',
  );
  late final Index idxPurchaseOrdersMaterial = Index(
    'idx_purchase_orders_material',
    'CREATE INDEX idx_purchase_orders_material ON purchase_orders_table (material_id)',
  );
  late final Index idxPurchaseOrdersPackingInstruction = Index(
    'idx_purchase_orders_packing_instruction',
    'CREATE INDEX idx_purchase_orders_packing_instruction ON purchase_orders_table (packing_instruction_id)',
  );
  late final Index idxPurchaseOrdersStatus = Index(
    'idx_purchase_orders_status',
    'CREATE INDEX idx_purchase_orders_status ON purchase_orders_table (status)',
  );
  late final Index idxPurchaseOrdersFacility = Index(
    'idx_purchase_orders_facility',
    'CREATE INDEX idx_purchase_orders_facility ON purchase_orders_table (facility_id)',
  );
  late final Index idxPackingAcksSupplier = Index(
    'idx_packing_acks_supplier',
    'CREATE INDEX idx_packing_acks_supplier ON packing_acknowledgements_table (supplier_id)',
  );
  late final Index idxPackingAcksPo = Index(
    'idx_packing_acks_po',
    'CREATE INDEX idx_packing_acks_po ON packing_acknowledgements_table (po_id)',
  );
  late final Index idxPackingAcksInstruction = Index(
    'idx_packing_acks_instruction',
    'CREATE INDEX idx_packing_acks_instruction ON packing_acknowledgements_table (instruction_id)',
  );
  late final Index idxShipmentsPo = Index(
    'idx_shipments_po',
    'CREATE INDEX idx_shipments_po ON shipments_table (po_id)',
  );
  late final Index idxShipmentsSupplier = Index(
    'idx_shipments_supplier',
    'CREATE INDEX idx_shipments_supplier ON shipments_table (supplier_id)',
  );
  late final Index idxShipmentsMaterial = Index(
    'idx_shipments_material',
    'CREATE INDEX idx_shipments_material ON shipments_table (material_id)',
  );
  late final Index idxShipmentsStage = Index(
    'idx_shipments_stage',
    'CREATE INDEX idx_shipments_stage ON shipments_table (stage)',
  );
  late final Index idxShipmentsFacility = Index(
    'idx_shipments_facility',
    'CREATE INDEX idx_shipments_facility ON shipments_table (facility_id)',
  );
  late final Index idxShipmentCheckpointsShipment = Index(
    'idx_shipment_checkpoints_shipment',
    'CREATE INDEX idx_shipment_checkpoints_shipment ON shipment_checkpoints_table (shipment_id)',
  );
  late final Index idxShipmentCheckpointsSupplier = Index(
    'idx_shipment_checkpoints_supplier',
    'CREATE INDEX idx_shipment_checkpoints_supplier ON shipment_checkpoints_table (supplier_id)',
  );
  late final Index idxVehicleArrivalsShipment = Index(
    'idx_vehicle_arrivals_shipment',
    'CREATE INDEX idx_vehicle_arrivals_shipment ON vehicle_arrivals_table (shipment_id)',
  );
  late final Index idxVehicleArrivalsPo = Index(
    'idx_vehicle_arrivals_po',
    'CREATE INDEX idx_vehicle_arrivals_po ON vehicle_arrivals_table (po_id)',
  );
  late final Index idxVehicleArrivalsSupplier = Index(
    'idx_vehicle_arrivals_supplier',
    'CREATE INDEX idx_vehicle_arrivals_supplier ON vehicle_arrivals_table (supplier_id)',
  );
  late final Index idxVehicleArrivalsVehicle = Index(
    'idx_vehicle_arrivals_vehicle',
    'CREATE INDEX idx_vehicle_arrivals_vehicle ON vehicle_arrivals_table (vehicle_number)',
  );
  late final Index idxScanHistoryScannedAt = Index(
    'idx_scan_history_scanned_at',
    'CREATE INDEX idx_scan_history_scanned_at ON scan_history_table (scanned_at)',
  );
  late final Index idxScanHistoryActor = Index(
    'idx_scan_history_actor',
    'CREATE INDEX idx_scan_history_actor ON scan_history_table (actor_uid)',
  );
  late final Index idxScanHistoryRaw = Index(
    'idx_scan_history_raw',
    'CREATE INDEX idx_scan_history_raw ON scan_history_table (raw_value)',
  );
  late final Index idxInspectionsShipment = Index(
    'idx_inspections_shipment',
    'CREATE INDEX idx_inspections_shipment ON inspection_records_table (shipment_id)',
  );
  late final Index idxInspectionsSupplier = Index(
    'idx_inspections_supplier',
    'CREATE INDEX idx_inspections_supplier ON inspection_records_table (supplier_id)',
  );
  late final Index idxInspectionsDecision = Index(
    'idx_inspections_decision',
    'CREATE INDEX idx_inspections_decision ON inspection_records_table (decision)',
  );
  late final Index idxInspectionEvidenceInspection = Index(
    'idx_inspection_evidence_inspection',
    'CREATE INDEX idx_inspection_evidence_inspection ON inspection_evidence_table (inspection_id)',
  );
  late final Index idxQuarantineShipment = Index(
    'idx_quarantine_shipment',
    'CREATE INDEX idx_quarantine_shipment ON quarantine_records_table (shipment_id)',
  );
  late final Index idxQuarantineSupplier = Index(
    'idx_quarantine_supplier',
    'CREATE INDEX idx_quarantine_supplier ON quarantine_records_table (supplier_id)',
  );
  late final Index idxQuarantineStatus = Index(
    'idx_quarantine_status',
    'CREATE INDEX idx_quarantine_status ON quarantine_records_table (disposition_status)',
  );
  late final MasterDataDao masterDataDao = MasterDataDao(this as AppDatabase);
  late final SyncOutboxDao syncOutboxDao = SyncOutboxDao(this as AppDatabase);
  late final PackingStandardsDao packingStandardsDao = PackingStandardsDao(
    this as AppDatabase,
  );
  late final PurchaseOrderDao purchaseOrderDao = PurchaseOrderDao(
    this as AppDatabase,
  );
  late final ShipmentDao shipmentDao = ShipmentDao(this as AppDatabase);
  late final ScanHistoryDao scanHistoryDao = ScanHistoryDao(
    this as AppDatabase,
  );
  late final InspectionDao inspectionDao = InspectionDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    usersTable,
    suppliersTable,
    warehouseLocationsTable,
    materialsTable,
    syncOutboxTable,
    auditEventsTable,
    packingInstructionsTable,
    purchaseOrdersTable,
    packingAcknowledgementsTable,
    shipmentsTable,
    shipmentCheckpointsTable,
    vehicleArrivalsTable,
    scanHistoryTable,
    inspectionRecordsTable,
    inspectionEvidenceTable,
    quarantineRecordsTable,
    idxPackingInstructionsMaterial,
    idxPurchaseOrdersSupplier,
    idxPurchaseOrdersMaterial,
    idxPurchaseOrdersPackingInstruction,
    idxPurchaseOrdersStatus,
    idxPurchaseOrdersFacility,
    idxPackingAcksSupplier,
    idxPackingAcksPo,
    idxPackingAcksInstruction,
    idxShipmentsPo,
    idxShipmentsSupplier,
    idxShipmentsMaterial,
    idxShipmentsStage,
    idxShipmentsFacility,
    idxShipmentCheckpointsShipment,
    idxShipmentCheckpointsSupplier,
    idxVehicleArrivalsShipment,
    idxVehicleArrivalsPo,
    idxVehicleArrivalsSupplier,
    idxVehicleArrivalsVehicle,
    idxScanHistoryScannedAt,
    idxScanHistoryActor,
    idxScanHistoryRaw,
    idxInspectionsShipment,
    idxInspectionsSupplier,
    idxInspectionsDecision,
    idxInspectionEvidenceInspection,
    idxQuarantineShipment,
    idxQuarantineSupplier,
    idxQuarantineStatus,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'inspection_records_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('inspection_evidence_table', kind: UpdateKind.delete),
      ],
    ),
  ]);
}

typedef $$UsersTableTableCreateCompanionBuilder =
    UsersTableCompanion Function({
      required String id,
      required String employeeCode,
      required String name,
      required String role,
      required String title,
      required String facilityId,
      required String facilityName,
      Value<String?> supplierId,
      Value<bool> isActive,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UsersTableTableUpdateCompanionBuilder =
    UsersTableCompanion Function({
      Value<String> id,
      Value<String> employeeCode,
      Value<String> name,
      Value<String> role,
      Value<String> title,
      Value<String> facilityId,
      Value<String> facilityName,
      Value<String?> supplierId,
      Value<bool> isActive,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UsersTableTableFilterComposer
    extends Composer<_$AppDatabase, $UsersTableTable> {
  $$UsersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get employeeCode => $composableBuilder(
    column: $table.employeeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityName => $composableBuilder(
    column: $table.facilityName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supplierId => $composableBuilder(
    column: $table.supplierId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTableTable> {
  $$UsersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get employeeCode => $composableBuilder(
    column: $table.employeeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityName => $composableBuilder(
    column: $table.facilityName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supplierId => $composableBuilder(
    column: $table.supplierId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTableTable> {
  $$UsersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get employeeCode => $composableBuilder(
    column: $table.employeeCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get facilityName => $composableBuilder(
    column: $table.facilityName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get supplierId => $composableBuilder(
    column: $table.supplierId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UsersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTableTable,
          UserRow,
          $$UsersTableTableFilterComposer,
          $$UsersTableTableOrderingComposer,
          $$UsersTableTableAnnotationComposer,
          $$UsersTableTableCreateCompanionBuilder,
          $$UsersTableTableUpdateCompanionBuilder,
          (UserRow, BaseReferences<_$AppDatabase, $UsersTableTable, UserRow>),
          UserRow,
          PrefetchHooks Function()
        > {
  $$UsersTableTableTableManager(_$AppDatabase db, $UsersTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$UsersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$UsersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$UsersTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> employeeCode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> facilityId = const Value.absent(),
                Value<String> facilityName = const Value.absent(),
                Value<String?> supplierId = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersTableCompanion(
                id: id,
                employeeCode: employeeCode,
                name: name,
                role: role,
                title: title,
                facilityId: facilityId,
                facilityName: facilityName,
                supplierId: supplierId,
                isActive: isActive,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String employeeCode,
                required String name,
                required String role,
                required String title,
                required String facilityId,
                required String facilityName,
                Value<String?> supplierId = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UsersTableCompanion.insert(
                id: id,
                employeeCode: employeeCode,
                name: name,
                role: role,
                title: title,
                facilityId: facilityId,
                facilityName: facilityName,
                supplierId: supplierId,
                isActive: isActive,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$UsersTableTable, UserRow>(table),
                          BaseReferences<
                            _$AppDatabase,
                            $UsersTableTable,
                            UserRow
                          >(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTableTable,
      UserRow,
      $$UsersTableTableFilterComposer,
      $$UsersTableTableOrderingComposer,
      $$UsersTableTableAnnotationComposer,
      $$UsersTableTableCreateCompanionBuilder,
      $$UsersTableTableUpdateCompanionBuilder,
      (UserRow, BaseReferences<_$AppDatabase, $UsersTableTable, UserRow>),
      UserRow,
      PrefetchHooks Function()
    >;
typedef $$SuppliersTableTableCreateCompanionBuilder =
    SuppliersTableCompanion Function({
      required String id,
      required String code,
      required String companyName,
      required String contactName,
      required String contactEmail,
      required String contactPhone,
      required String city,
      required String state,
      required String categoriesJson,
      Value<bool> isActive,
      required double onTimeRatePercent,
      required double qualityAcceptancePercent,
      required int totalDeliveries,
      Value<int> version,
      required DateTime updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> lastSyncedAt,
      Value<int> rowid,
    });
typedef $$SuppliersTableTableUpdateCompanionBuilder =
    SuppliersTableCompanion Function({
      Value<String> id,
      Value<String> code,
      Value<String> companyName,
      Value<String> contactName,
      Value<String> contactEmail,
      Value<String> contactPhone,
      Value<String> city,
      Value<String> state,
      Value<String> categoriesJson,
      Value<bool> isActive,
      Value<double> onTimeRatePercent,
      Value<double> qualityAcceptancePercent,
      Value<int> totalDeliveries,
      Value<int> version,
      Value<DateTime> updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> lastSyncedAt,
      Value<int> rowid,
    });

final class $$SuppliersTableTableReferences
    extends BaseReferences<_$AppDatabase, $SuppliersTableTable, SupplierRow> {
  $$SuppliersTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$MaterialsTableTable, List<MaterialRow>>
  _materialsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.materialsTable,
    aliasName: 'suppliers_table__id__materials_table__supplier_id',
  );

  $$MaterialsTableTableProcessedTableManager get materialsTableRefs {
    final manager = $$MaterialsTableTableTableManager(
      $_db,
      $_db.materialsTable,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_materialsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PurchaseOrdersTableTable, List<PurchaseOrderRow>>
  _purchaseOrdersTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.purchaseOrdersTable,
        aliasName: 'suppliers_table__id__purchase_orders_table__supplier_id',
      );

  $$PurchaseOrdersTableTableProcessedTableManager get purchaseOrdersTableRefs {
    final manager = $$PurchaseOrdersTableTableTableManager(
      $_db,
      $_db.purchaseOrdersTable,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _purchaseOrdersTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $PackingAcknowledgementsTableTable,
    List<PackingAcknowledgementRow>
  >
  _packingAcknowledgementsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.packingAcknowledgementsTable,
        aliasName:
            'suppliers_table__id__packing_acknowledgements_table__supplier_id',
      );

  $$PackingAcknowledgementsTableTableProcessedTableManager
  get packingAcknowledgementsTableRefs {
    final manager = $$PackingAcknowledgementsTableTableTableManager(
      $_db,
      $_db.packingAcknowledgementsTable,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _packingAcknowledgementsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ShipmentsTableTable, List<ShipmentRow>>
  _shipmentsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.shipmentsTable,
    aliasName: 'suppliers_table__id__shipments_table__supplier_id',
  );

  $$ShipmentsTableTableProcessedTableManager get shipmentsTableRefs {
    final manager = $$ShipmentsTableTableTableManager(
      $_db,
      $_db.shipmentsTable,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_shipmentsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ShipmentCheckpointsTableTable,
    List<ShipmentCheckpointRow>
  >
  _shipmentCheckpointsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.shipmentCheckpointsTable,
        aliasName:
            'suppliers_table__id__shipment_checkpoints_table__supplier_id',
      );

  $$ShipmentCheckpointsTableTableProcessedTableManager
  get shipmentCheckpointsTableRefs {
    final manager = $$ShipmentCheckpointsTableTableTableManager(
      $_db,
      $_db.shipmentCheckpointsTable,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _shipmentCheckpointsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $VehicleArrivalsTableTable,
    List<VehicleArrivalRow>
  >
  _vehicleArrivalsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.vehicleArrivalsTable,
        aliasName: 'suppliers_table__id__vehicle_arrivals_table__supplier_id',
      );

  $$VehicleArrivalsTableTableProcessedTableManager
  get vehicleArrivalsTableRefs {
    final manager = $$VehicleArrivalsTableTableTableManager(
      $_db,
      $_db.vehicleArrivalsTable,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _vehicleArrivalsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $InspectionRecordsTableTable,
    List<InspectionRecordRow>
  >
  _inspectionRecordsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inspectionRecordsTable,
        aliasName: 'suppliers_table__id__inspection_records_table__supplier_id',
      );

  $$InspectionRecordsTableTableProcessedTableManager
  get inspectionRecordsTableRefs {
    final manager = $$InspectionRecordsTableTableTableManager(
      $_db,
      $_db.inspectionRecordsTable,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inspectionRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $QuarantineRecordsTableTable,
    List<QuarantineRecordRow>
  >
  _quarantineRecordsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.quarantineRecordsTable,
        aliasName: 'suppliers_table__id__quarantine_records_table__supplier_id',
      );

  $$QuarantineRecordsTableTableProcessedTableManager
  get quarantineRecordsTableRefs {
    final manager = $$QuarantineRecordsTableTableTableManager(
      $_db,
      $_db.quarantineRecordsTable,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _quarantineRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SuppliersTableTableFilterComposer
    extends Composer<_$AppDatabase, $SuppliersTableTable> {
  $$SuppliersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactEmail => $composableBuilder(
    column: $table.contactEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactPhone => $composableBuilder(
    column: $table.contactPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoriesJson => $composableBuilder(
    column: $table.categoriesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get onTimeRatePercent => $composableBuilder(
    column: $table.onTimeRatePercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qualityAcceptancePercent => $composableBuilder(
    column: $table.qualityAcceptancePercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalDeliveries => $composableBuilder(
    column: $table.totalDeliveries,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> materialsTableRefs(
    Expression<bool> Function($$MaterialsTableTableFilterComposer f) f,
  ) {
    final $$MaterialsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableFilterComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> purchaseOrdersTableRefs(
    Expression<bool> Function($$PurchaseOrdersTableTableFilterComposer f) f,
  ) {
    final $$PurchaseOrdersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseOrdersTable,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableTableFilterComposer(
            $db: $db,
            $table: $db.purchaseOrdersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> packingAcknowledgementsTableRefs(
    Expression<bool> Function(
      $$PackingAcknowledgementsTableTableFilterComposer f,
    )
    f,
  ) {
    final $$PackingAcknowledgementsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.packingAcknowledgementsTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingAcknowledgementsTableTableFilterComposer(
                $db: $db,
                $table: $db.packingAcknowledgementsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> shipmentsTableRefs(
    Expression<bool> Function($$ShipmentsTableTableFilterComposer f) f,
  ) {
    final $$ShipmentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableFilterComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> shipmentCheckpointsTableRefs(
    Expression<bool> Function($$ShipmentCheckpointsTableTableFilterComposer f)
    f,
  ) {
    final $$ShipmentCheckpointsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shipmentCheckpointsTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShipmentCheckpointsTableTableFilterComposer(
                $db: $db,
                $table: $db.shipmentCheckpointsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> vehicleArrivalsTableRefs(
    Expression<bool> Function($$VehicleArrivalsTableTableFilterComposer f) f,
  ) {
    final $$VehicleArrivalsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicleArrivalsTable,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleArrivalsTableTableFilterComposer(
            $db: $db,
            $table: $db.vehicleArrivalsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> inspectionRecordsTableRefs(
    Expression<bool> Function($$InspectionRecordsTableTableFilterComposer f) f,
  ) {
    final $$InspectionRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> quarantineRecordsTableRefs(
    Expression<bool> Function($$QuarantineRecordsTableTableFilterComposer f) f,
  ) {
    final $$QuarantineRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.quarantineRecordsTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuarantineRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.quarantineRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SuppliersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SuppliersTableTable> {
  $$SuppliersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactEmail => $composableBuilder(
    column: $table.contactEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactPhone => $composableBuilder(
    column: $table.contactPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoriesJson => $composableBuilder(
    column: $table.categoriesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get onTimeRatePercent => $composableBuilder(
    column: $table.onTimeRatePercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qualityAcceptancePercent => $composableBuilder(
    column: $table.qualityAcceptancePercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalDeliveries => $composableBuilder(
    column: $table.totalDeliveries,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SuppliersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SuppliersTableTable> {
  $$SuppliersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactEmail => $composableBuilder(
    column: $table.contactEmail,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactPhone => $composableBuilder(
    column: $table.contactPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get categoriesJson => $composableBuilder(
    column: $table.categoriesJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<double> get onTimeRatePercent => $composableBuilder(
    column: $table.onTimeRatePercent,
    builder: (column) => column,
  );

  GeneratedColumn<double> get qualityAcceptancePercent => $composableBuilder(
    column: $table.qualityAcceptancePercent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalDeliveries => $composableBuilder(
    column: $table.totalDeliveries,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );

  Expression<T> materialsTableRefs<T extends Object>(
    Expression<T> Function($$MaterialsTableTableAnnotationComposer a) f,
  ) {
    final $$MaterialsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> purchaseOrdersTableRefs<T extends Object>(
    Expression<T> Function($$PurchaseOrdersTableTableAnnotationComposer a) f,
  ) {
    final $$PurchaseOrdersTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.purchaseOrdersTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchaseOrdersTableTableAnnotationComposer(
                $db: $db,
                $table: $db.purchaseOrdersTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> packingAcknowledgementsTableRefs<T extends Object>(
    Expression<T> Function(
      $$PackingAcknowledgementsTableTableAnnotationComposer a,
    )
    f,
  ) {
    final $$PackingAcknowledgementsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.packingAcknowledgementsTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingAcknowledgementsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.packingAcknowledgementsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> shipmentsTableRefs<T extends Object>(
    Expression<T> Function($$ShipmentsTableTableAnnotationComposer a) f,
  ) {
    final $$ShipmentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> shipmentCheckpointsTableRefs<T extends Object>(
    Expression<T> Function($$ShipmentCheckpointsTableTableAnnotationComposer a)
    f,
  ) {
    final $$ShipmentCheckpointsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shipmentCheckpointsTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShipmentCheckpointsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.shipmentCheckpointsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> vehicleArrivalsTableRefs<T extends Object>(
    Expression<T> Function($$VehicleArrivalsTableTableAnnotationComposer a) f,
  ) {
    final $$VehicleArrivalsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.vehicleArrivalsTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleArrivalsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.vehicleArrivalsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> inspectionRecordsTableRefs<T extends Object>(
    Expression<T> Function($$InspectionRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$InspectionRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> quarantineRecordsTableRefs<T extends Object>(
    Expression<T> Function($$QuarantineRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$QuarantineRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.quarantineRecordsTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuarantineRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.quarantineRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SuppliersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SuppliersTableTable,
          SupplierRow,
          $$SuppliersTableTableFilterComposer,
          $$SuppliersTableTableOrderingComposer,
          $$SuppliersTableTableAnnotationComposer,
          $$SuppliersTableTableCreateCompanionBuilder,
          $$SuppliersTableTableUpdateCompanionBuilder,
          (SupplierRow, $$SuppliersTableTableReferences),
          SupplierRow,
          PrefetchHooks Function({
            bool materialsTableRefs,
            bool purchaseOrdersTableRefs,
            bool packingAcknowledgementsTableRefs,
            bool shipmentsTableRefs,
            bool shipmentCheckpointsTableRefs,
            bool vehicleArrivalsTableRefs,
            bool inspectionRecordsTableRefs,
            bool quarantineRecordsTableRefs,
          })
        > {
  $$SuppliersTableTableTableManager(
    _$AppDatabase db,
    $SuppliersTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$SuppliersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$SuppliersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$SuppliersTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> companyName = const Value.absent(),
                Value<String> contactName = const Value.absent(),
                Value<String> contactEmail = const Value.absent(),
                Value<String> contactPhone = const Value.absent(),
                Value<String> city = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String> categoriesJson = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<double> onTimeRatePercent = const Value.absent(),
                Value<double> qualityAcceptancePercent = const Value.absent(),
                Value<int> totalDeliveries = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SuppliersTableCompanion(
                id: id,
                code: code,
                companyName: companyName,
                contactName: contactName,
                contactEmail: contactEmail,
                contactPhone: contactPhone,
                city: city,
                state: state,
                categoriesJson: categoriesJson,
                isActive: isActive,
                onTimeRatePercent: onTimeRatePercent,
                qualityAcceptancePercent: qualityAcceptancePercent,
                totalDeliveries: totalDeliveries,
                version: version,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                lastSyncedAt: lastSyncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String code,
                required String companyName,
                required String contactName,
                required String contactEmail,
                required String contactPhone,
                required String city,
                required String state,
                required String categoriesJson,
                Value<bool> isActive = const Value.absent(),
                required double onTimeRatePercent,
                required double qualityAcceptancePercent,
                required int totalDeliveries,
                Value<int> version = const Value.absent(),
                required DateTime updatedAt,
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SuppliersTableCompanion.insert(
                id: id,
                code: code,
                companyName: companyName,
                contactName: contactName,
                contactEmail: contactEmail,
                contactPhone: contactPhone,
                city: city,
                state: state,
                categoriesJson: categoriesJson,
                isActive: isActive,
                onTimeRatePercent: onTimeRatePercent,
                qualityAcceptancePercent: qualityAcceptancePercent,
                totalDeliveries: totalDeliveries,
                version: version,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                lastSyncedAt: lastSyncedAt,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$SuppliersTableTable, SupplierRow>(table),
                          $$SuppliersTableTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            materialsTableRefs = false,
            purchaseOrdersTableRefs = false,
            packingAcknowledgementsTableRefs = false,
            shipmentsTableRefs = false,
            shipmentCheckpointsTableRefs = false,
            vehicleArrivalsTableRefs = false,
            inspectionRecordsTableRefs = false,
            quarantineRecordsTableRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (materialsTableRefs) db.materialsTable,
                if (purchaseOrdersTableRefs) db.purchaseOrdersTable,
                if (packingAcknowledgementsTableRefs)
                  db.packingAcknowledgementsTable,
                if (shipmentsTableRefs) db.shipmentsTable,
                if (shipmentCheckpointsTableRefs) db.shipmentCheckpointsTable,
                if (vehicleArrivalsTableRefs) db.vehicleArrivalsTable,
                if (inspectionRecordsTableRefs) db.inspectionRecordsTable,
                if (quarantineRecordsTableRefs) db.quarantineRecordsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (materialsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      SupplierRow,
                      $SuppliersTableTable,
                      MaterialRow,
                      $MaterialsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$SuppliersTableTableReferences
                          ._materialsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SuppliersTableTableReferences(
                                db,
                                table,
                                p0,
                              ).materialsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'supplier_id',
                      typedResults: items,
                    ),
                  if (purchaseOrdersTableRefs)
                    await $_getPrefetchedDataByColumns<
                      SupplierRow,
                      $SuppliersTableTable,
                      PurchaseOrderRow,
                      $PurchaseOrdersTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$SuppliersTableTableReferences
                          ._purchaseOrdersTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SuppliersTableTableReferences(
                                db,
                                table,
                                p0,
                              ).purchaseOrdersTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'supplier_id',
                      typedResults: items,
                    ),
                  if (packingAcknowledgementsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      SupplierRow,
                      $SuppliersTableTable,
                      PackingAcknowledgementRow,
                      $PackingAcknowledgementsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$SuppliersTableTableReferences
                          ._packingAcknowledgementsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SuppliersTableTableReferences(
                                db,
                                table,
                                p0,
                              ).packingAcknowledgementsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'supplier_id',
                      typedResults: items,
                    ),
                  if (shipmentsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      SupplierRow,
                      $SuppliersTableTable,
                      ShipmentRow,
                      $ShipmentsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$SuppliersTableTableReferences
                          ._shipmentsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SuppliersTableTableReferences(
                                db,
                                table,
                                p0,
                              ).shipmentsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'supplier_id',
                      typedResults: items,
                    ),
                  if (shipmentCheckpointsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      SupplierRow,
                      $SuppliersTableTable,
                      ShipmentCheckpointRow,
                      $ShipmentCheckpointsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$SuppliersTableTableReferences
                          ._shipmentCheckpointsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SuppliersTableTableReferences(
                                db,
                                table,
                                p0,
                              ).shipmentCheckpointsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'supplier_id',
                      typedResults: items,
                    ),
                  if (vehicleArrivalsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      SupplierRow,
                      $SuppliersTableTable,
                      VehicleArrivalRow,
                      $VehicleArrivalsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$SuppliersTableTableReferences
                          ._vehicleArrivalsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SuppliersTableTableReferences(
                                db,
                                table,
                                p0,
                              ).vehicleArrivalsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'supplier_id',
                      typedResults: items,
                    ),
                  if (inspectionRecordsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      SupplierRow,
                      $SuppliersTableTable,
                      InspectionRecordRow,
                      $InspectionRecordsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$SuppliersTableTableReferences
                          ._inspectionRecordsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SuppliersTableTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectionRecordsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'supplier_id',
                      typedResults: items,
                    ),
                  if (quarantineRecordsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      SupplierRow,
                      $SuppliersTableTable,
                      QuarantineRecordRow,
                      $QuarantineRecordsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$SuppliersTableTableReferences
                          ._quarantineRecordsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SuppliersTableTableReferences(
                                db,
                                table,
                                p0,
                              ).quarantineRecordsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'supplier_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SuppliersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SuppliersTableTable,
      SupplierRow,
      $$SuppliersTableTableFilterComposer,
      $$SuppliersTableTableOrderingComposer,
      $$SuppliersTableTableAnnotationComposer,
      $$SuppliersTableTableCreateCompanionBuilder,
      $$SuppliersTableTableUpdateCompanionBuilder,
      (SupplierRow, $$SuppliersTableTableReferences),
      SupplierRow,
      PrefetchHooks Function({
        bool materialsTableRefs,
        bool purchaseOrdersTableRefs,
        bool packingAcknowledgementsTableRefs,
        bool shipmentsTableRefs,
        bool shipmentCheckpointsTableRefs,
        bool vehicleArrivalsTableRefs,
        bool inspectionRecordsTableRefs,
        bool quarantineRecordsTableRefs,
      })
    >;
typedef $$WarehouseLocationsTableTableCreateCompanionBuilder =
    WarehouseLocationsTableCompanion Function({
      required String id,
      required String facilityId,
      required String code,
      required String zoneType,
      Value<bool> isActive,
      Value<int?> capacityUnits,
      required DateTime updatedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });
typedef $$WarehouseLocationsTableTableUpdateCompanionBuilder =
    WarehouseLocationsTableCompanion Function({
      Value<String> id,
      Value<String> facilityId,
      Value<String> code,
      Value<String> zoneType,
      Value<bool> isActive,
      Value<int?> capacityUnits,
      Value<DateTime> updatedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });

final class $$WarehouseLocationsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $WarehouseLocationsTableTable,
          WarehouseLocationRow
        > {
  $$WarehouseLocationsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$MaterialsTableTable, List<MaterialRow>>
  _materialsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.materialsTable,
    aliasName:
        'warehouse_locations_table__id__materials_table__default_location_id',
  );

  $$MaterialsTableTableProcessedTableManager get materialsTableRefs {
    final manager = $$MaterialsTableTableTableManager(
      $_db,
      $_db.materialsTable,
    ).filter(
      (f) => f.defaultLocationId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_materialsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WarehouseLocationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $WarehouseLocationsTableTable> {
  $$WarehouseLocationsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get zoneType => $composableBuilder(
    column: $table.zoneType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get capacityUnits => $composableBuilder(
    column: $table.capacityUnits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> materialsTableRefs(
    Expression<bool> Function($$MaterialsTableTableFilterComposer f) f,
  ) {
    final $$MaterialsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.defaultLocationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableFilterComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WarehouseLocationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $WarehouseLocationsTableTable> {
  $$WarehouseLocationsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get zoneType => $composableBuilder(
    column: $table.zoneType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get capacityUnits => $composableBuilder(
    column: $table.capacityUnits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WarehouseLocationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $WarehouseLocationsTableTable> {
  $$WarehouseLocationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get zoneType =>
      $composableBuilder(column: $table.zoneType, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get capacityUnits => $composableBuilder(
    column: $table.capacityUnits,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  Expression<T> materialsTableRefs<T extends Object>(
    Expression<T> Function($$MaterialsTableTableAnnotationComposer a) f,
  ) {
    final $$MaterialsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.defaultLocationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WarehouseLocationsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WarehouseLocationsTableTable,
          WarehouseLocationRow,
          $$WarehouseLocationsTableTableFilterComposer,
          $$WarehouseLocationsTableTableOrderingComposer,
          $$WarehouseLocationsTableTableAnnotationComposer,
          $$WarehouseLocationsTableTableCreateCompanionBuilder,
          $$WarehouseLocationsTableTableUpdateCompanionBuilder,
          (WarehouseLocationRow, $$WarehouseLocationsTableTableReferences),
          WarehouseLocationRow,
          PrefetchHooks Function({bool materialsTableRefs})
        > {
  $$WarehouseLocationsTableTableTableManager(
    _$AppDatabase db,
    $WarehouseLocationsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$WarehouseLocationsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$WarehouseLocationsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$WarehouseLocationsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> facilityId = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> zoneType = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int?> capacityUnits = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WarehouseLocationsTableCompanion(
                id: id,
                facilityId: facilityId,
                code: code,
                zoneType: zoneType,
                isActive: isActive,
                capacityUnits: capacityUnits,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String facilityId,
                required String code,
                required String zoneType,
                Value<bool> isActive = const Value.absent(),
                Value<int?> capacityUnits = const Value.absent(),
                required DateTime updatedAt,
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WarehouseLocationsTableCompanion.insert(
                id: id,
                facilityId: facilityId,
                code: code,
                zoneType: zoneType,
                isActive: isActive,
                capacityUnits: capacityUnits,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<
                            $WarehouseLocationsTableTable,
                            WarehouseLocationRow
                          >(table),
                          $$WarehouseLocationsTableTableReferences(
                            db,
                            table,
                            e,
                          ),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({materialsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (materialsTableRefs) db.materialsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (materialsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      WarehouseLocationRow,
                      $WarehouseLocationsTableTable,
                      MaterialRow,
                      $MaterialsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$WarehouseLocationsTableTableReferences
                          ._materialsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$WarehouseLocationsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).materialsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'default_location_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$WarehouseLocationsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WarehouseLocationsTableTable,
      WarehouseLocationRow,
      $$WarehouseLocationsTableTableFilterComposer,
      $$WarehouseLocationsTableTableOrderingComposer,
      $$WarehouseLocationsTableTableAnnotationComposer,
      $$WarehouseLocationsTableTableCreateCompanionBuilder,
      $$WarehouseLocationsTableTableUpdateCompanionBuilder,
      (WarehouseLocationRow, $$WarehouseLocationsTableTableReferences),
      WarehouseLocationRow,
      PrefetchHooks Function({bool materialsTableRefs})
    >;
typedef $$MaterialsTableTableCreateCompanionBuilder =
    MaterialsTableCompanion Function({
      required String id,
      required String materialCode,
      required String name,
      required String category,
      required String description,
      required String specifications,
      required String unitOfMeasurement,
      required String supplierId,
      required int expectedQuantity,
      required String qrIdentifier,
      required String packingInstructionId,
      required String defaultLocationId,
      required String facilityId,
      Value<int> version,
      required DateTime updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> lastSyncedAt,
      Value<int> rowid,
    });
typedef $$MaterialsTableTableUpdateCompanionBuilder =
    MaterialsTableCompanion Function({
      Value<String> id,
      Value<String> materialCode,
      Value<String> name,
      Value<String> category,
      Value<String> description,
      Value<String> specifications,
      Value<String> unitOfMeasurement,
      Value<String> supplierId,
      Value<int> expectedQuantity,
      Value<String> qrIdentifier,
      Value<String> packingInstructionId,
      Value<String> defaultLocationId,
      Value<String> facilityId,
      Value<int> version,
      Value<DateTime> updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> lastSyncedAt,
      Value<int> rowid,
    });

final class $$MaterialsTableTableReferences
    extends BaseReferences<_$AppDatabase, $MaterialsTableTable, MaterialRow> {
  $$MaterialsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SuppliersTableTable _supplierIdTable(_$AppDatabase db) => db
      .suppliersTable
      .createAlias('materials_table__supplier_id__suppliers_table__id');

  $$SuppliersTableTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<String>('supplier_id')!;

    final manager = $$SuppliersTableTableTableManager(
      $_db,
      $_db.suppliersTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $WarehouseLocationsTableTable _defaultLocationIdTable(
    _$AppDatabase db,
  ) => db.warehouseLocationsTable.createAlias(
    'materials_table__default_location_id__warehouse_locations_table__id',
  );

  $$WarehouseLocationsTableTableProcessedTableManager get defaultLocationId {
    final $_column = $_itemColumn<String>('default_location_id')!;

    final manager = $$WarehouseLocationsTableTableTableManager(
      $_db,
      $_db.warehouseLocationsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_defaultLocationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $PackingInstructionsTableTable,
    List<PackingInstructionRow>
  >
  _packingInstructionsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.packingInstructionsTable,
        aliasName:
            'materials_table__id__packing_instructions_table__material_id',
      );

  $$PackingInstructionsTableTableProcessedTableManager
  get packingInstructionsTableRefs {
    final manager = $$PackingInstructionsTableTableTableManager(
      $_db,
      $_db.packingInstructionsTable,
    ).filter((f) => f.materialId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _packingInstructionsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PurchaseOrdersTableTable, List<PurchaseOrderRow>>
  _purchaseOrdersTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.purchaseOrdersTable,
        aliasName: 'materials_table__id__purchase_orders_table__material_id',
      );

  $$PurchaseOrdersTableTableProcessedTableManager get purchaseOrdersTableRefs {
    final manager = $$PurchaseOrdersTableTableTableManager(
      $_db,
      $_db.purchaseOrdersTable,
    ).filter((f) => f.materialId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _purchaseOrdersTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ShipmentsTableTable, List<ShipmentRow>>
  _shipmentsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.shipmentsTable,
    aliasName: 'materials_table__id__shipments_table__material_id',
  );

  $$ShipmentsTableTableProcessedTableManager get shipmentsTableRefs {
    final manager = $$ShipmentsTableTableTableManager(
      $_db,
      $_db.shipmentsTable,
    ).filter((f) => f.materialId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_shipmentsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $InspectionRecordsTableTable,
    List<InspectionRecordRow>
  >
  _inspectionRecordsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inspectionRecordsTable,
        aliasName: 'materials_table__id__inspection_records_table__material_id',
      );

  $$InspectionRecordsTableTableProcessedTableManager
  get inspectionRecordsTableRefs {
    final manager = $$InspectionRecordsTableTableTableManager(
      $_db,
      $_db.inspectionRecordsTable,
    ).filter((f) => f.materialId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inspectionRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $QuarantineRecordsTableTable,
    List<QuarantineRecordRow>
  >
  _quarantineRecordsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.quarantineRecordsTable,
        aliasName: 'materials_table__id__quarantine_records_table__material_id',
      );

  $$QuarantineRecordsTableTableProcessedTableManager
  get quarantineRecordsTableRefs {
    final manager = $$QuarantineRecordsTableTableTableManager(
      $_db,
      $_db.quarantineRecordsTable,
    ).filter((f) => f.materialId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _quarantineRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MaterialsTableTableFilterComposer
    extends Composer<_$AppDatabase, $MaterialsTableTable> {
  $$MaterialsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get materialCode => $composableBuilder(
    column: $table.materialCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get specifications => $composableBuilder(
    column: $table.specifications,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitOfMeasurement => $composableBuilder(
    column: $table.unitOfMeasurement,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedQuantity => $composableBuilder(
    column: $table.expectedQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get qrIdentifier => $composableBuilder(
    column: $table.qrIdentifier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packingInstructionId => $composableBuilder(
    column: $table.packingInstructionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SuppliersTableTableFilterComposer get supplierId {
    final $$SuppliersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableFilterComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WarehouseLocationsTableTableFilterComposer get defaultLocationId {
    final $$WarehouseLocationsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.defaultLocationId,
          referencedTable: $db.warehouseLocationsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WarehouseLocationsTableTableFilterComposer(
                $db: $db,
                $table: $db.warehouseLocationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<bool> packingInstructionsTableRefs(
    Expression<bool> Function($$PackingInstructionsTableTableFilterComposer f)
    f,
  ) {
    final $$PackingInstructionsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.packingInstructionsTable,
          getReferencedColumn: (t) => t.materialId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingInstructionsTableTableFilterComposer(
                $db: $db,
                $table: $db.packingInstructionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> purchaseOrdersTableRefs(
    Expression<bool> Function($$PurchaseOrdersTableTableFilterComposer f) f,
  ) {
    final $$PurchaseOrdersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseOrdersTable,
      getReferencedColumn: (t) => t.materialId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableTableFilterComposer(
            $db: $db,
            $table: $db.purchaseOrdersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> shipmentsTableRefs(
    Expression<bool> Function($$ShipmentsTableTableFilterComposer f) f,
  ) {
    final $$ShipmentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.materialId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableFilterComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> inspectionRecordsTableRefs(
    Expression<bool> Function($$InspectionRecordsTableTableFilterComposer f) f,
  ) {
    final $$InspectionRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.materialId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> quarantineRecordsTableRefs(
    Expression<bool> Function($$QuarantineRecordsTableTableFilterComposer f) f,
  ) {
    final $$QuarantineRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.quarantineRecordsTable,
          getReferencedColumn: (t) => t.materialId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuarantineRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.quarantineRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MaterialsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MaterialsTableTable> {
  $$MaterialsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get materialCode => $composableBuilder(
    column: $table.materialCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get specifications => $composableBuilder(
    column: $table.specifications,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitOfMeasurement => $composableBuilder(
    column: $table.unitOfMeasurement,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedQuantity => $composableBuilder(
    column: $table.expectedQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get qrIdentifier => $composableBuilder(
    column: $table.qrIdentifier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packingInstructionId => $composableBuilder(
    column: $table.packingInstructionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SuppliersTableTableOrderingComposer get supplierId {
    final $$SuppliersTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableOrderingComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WarehouseLocationsTableTableOrderingComposer get defaultLocationId {
    final $$WarehouseLocationsTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.defaultLocationId,
          referencedTable: $db.warehouseLocationsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WarehouseLocationsTableTableOrderingComposer(
                $db: $db,
                $table: $db.warehouseLocationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$MaterialsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MaterialsTableTable> {
  $$MaterialsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get materialCode => $composableBuilder(
    column: $table.materialCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get specifications => $composableBuilder(
    column: $table.specifications,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitOfMeasurement => $composableBuilder(
    column: $table.unitOfMeasurement,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expectedQuantity => $composableBuilder(
    column: $table.expectedQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get qrIdentifier => $composableBuilder(
    column: $table.qrIdentifier,
    builder: (column) => column,
  );

  GeneratedColumn<String> get packingInstructionId => $composableBuilder(
    column: $table.packingInstructionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );

  $$SuppliersTableTableAnnotationComposer get supplierId {
    final $$SuppliersTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WarehouseLocationsTableTableAnnotationComposer get defaultLocationId {
    final $$WarehouseLocationsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.defaultLocationId,
          referencedTable: $db.warehouseLocationsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WarehouseLocationsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.warehouseLocationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> packingInstructionsTableRefs<T extends Object>(
    Expression<T> Function($$PackingInstructionsTableTableAnnotationComposer a)
    f,
  ) {
    final $$PackingInstructionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.packingInstructionsTable,
          getReferencedColumn: (t) => t.materialId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingInstructionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.packingInstructionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> purchaseOrdersTableRefs<T extends Object>(
    Expression<T> Function($$PurchaseOrdersTableTableAnnotationComposer a) f,
  ) {
    final $$PurchaseOrdersTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.purchaseOrdersTable,
          getReferencedColumn: (t) => t.materialId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchaseOrdersTableTableAnnotationComposer(
                $db: $db,
                $table: $db.purchaseOrdersTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> shipmentsTableRefs<T extends Object>(
    Expression<T> Function($$ShipmentsTableTableAnnotationComposer a) f,
  ) {
    final $$ShipmentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.materialId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> inspectionRecordsTableRefs<T extends Object>(
    Expression<T> Function($$InspectionRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$InspectionRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.materialId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> quarantineRecordsTableRefs<T extends Object>(
    Expression<T> Function($$QuarantineRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$QuarantineRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.quarantineRecordsTable,
          getReferencedColumn: (t) => t.materialId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuarantineRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.quarantineRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MaterialsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MaterialsTableTable,
          MaterialRow,
          $$MaterialsTableTableFilterComposer,
          $$MaterialsTableTableOrderingComposer,
          $$MaterialsTableTableAnnotationComposer,
          $$MaterialsTableTableCreateCompanionBuilder,
          $$MaterialsTableTableUpdateCompanionBuilder,
          (MaterialRow, $$MaterialsTableTableReferences),
          MaterialRow,
          PrefetchHooks Function({
            bool supplierId,
            bool defaultLocationId,
            bool packingInstructionsTableRefs,
            bool purchaseOrdersTableRefs,
            bool shipmentsTableRefs,
            bool inspectionRecordsTableRefs,
            bool quarantineRecordsTableRefs,
          })
        > {
  $$MaterialsTableTableTableManager(
    _$AppDatabase db,
    $MaterialsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$MaterialsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$MaterialsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$MaterialsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> materialCode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> specifications = const Value.absent(),
                Value<String> unitOfMeasurement = const Value.absent(),
                Value<String> supplierId = const Value.absent(),
                Value<int> expectedQuantity = const Value.absent(),
                Value<String> qrIdentifier = const Value.absent(),
                Value<String> packingInstructionId = const Value.absent(),
                Value<String> defaultLocationId = const Value.absent(),
                Value<String> facilityId = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MaterialsTableCompanion(
                id: id,
                materialCode: materialCode,
                name: name,
                category: category,
                description: description,
                specifications: specifications,
                unitOfMeasurement: unitOfMeasurement,
                supplierId: supplierId,
                expectedQuantity: expectedQuantity,
                qrIdentifier: qrIdentifier,
                packingInstructionId: packingInstructionId,
                defaultLocationId: defaultLocationId,
                facilityId: facilityId,
                version: version,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                lastSyncedAt: lastSyncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String materialCode,
                required String name,
                required String category,
                required String description,
                required String specifications,
                required String unitOfMeasurement,
                required String supplierId,
                required int expectedQuantity,
                required String qrIdentifier,
                required String packingInstructionId,
                required String defaultLocationId,
                required String facilityId,
                Value<int> version = const Value.absent(),
                required DateTime updatedAt,
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MaterialsTableCompanion.insert(
                id: id,
                materialCode: materialCode,
                name: name,
                category: category,
                description: description,
                specifications: specifications,
                unitOfMeasurement: unitOfMeasurement,
                supplierId: supplierId,
                expectedQuantity: expectedQuantity,
                qrIdentifier: qrIdentifier,
                packingInstructionId: packingInstructionId,
                defaultLocationId: defaultLocationId,
                facilityId: facilityId,
                version: version,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                lastSyncedAt: lastSyncedAt,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$MaterialsTableTable, MaterialRow>(table),
                          $$MaterialsTableTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            supplierId = false,
            defaultLocationId = false,
            packingInstructionsTableRefs = false,
            purchaseOrdersTableRefs = false,
            shipmentsTableRefs = false,
            inspectionRecordsTableRefs = false,
            quarantineRecordsTableRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (packingInstructionsTableRefs) db.packingInstructionsTable,
                if (purchaseOrdersTableRefs) db.purchaseOrdersTable,
                if (shipmentsTableRefs) db.shipmentsTable,
                if (inspectionRecordsTableRefs) db.inspectionRecordsTable,
                if (quarantineRecordsTableRefs) db.quarantineRecordsTable,
              ],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (supplierId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierId,
                            referencedTable: $$MaterialsTableTableReferences
                                ._supplierIdTable(db),
                            referencedColumn:
                                $$MaterialsTableTableReferences
                                    ._supplierIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (defaultLocationId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.defaultLocationId,
                            referencedTable: $$MaterialsTableTableReferences
                                ._defaultLocationIdTable(db),
                            referencedColumn:
                                $$MaterialsTableTableReferences
                                    ._defaultLocationIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (packingInstructionsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      MaterialRow,
                      $MaterialsTableTable,
                      PackingInstructionRow,
                      $PackingInstructionsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$MaterialsTableTableReferences
                          ._packingInstructionsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$MaterialsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).packingInstructionsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'material_id',
                      typedResults: items,
                    ),
                  if (purchaseOrdersTableRefs)
                    await $_getPrefetchedDataByColumns<
                      MaterialRow,
                      $MaterialsTableTable,
                      PurchaseOrderRow,
                      $PurchaseOrdersTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$MaterialsTableTableReferences
                          ._purchaseOrdersTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$MaterialsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).purchaseOrdersTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'material_id',
                      typedResults: items,
                    ),
                  if (shipmentsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      MaterialRow,
                      $MaterialsTableTable,
                      ShipmentRow,
                      $ShipmentsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$MaterialsTableTableReferences
                          ._shipmentsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$MaterialsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).shipmentsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'material_id',
                      typedResults: items,
                    ),
                  if (inspectionRecordsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      MaterialRow,
                      $MaterialsTableTable,
                      InspectionRecordRow,
                      $InspectionRecordsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$MaterialsTableTableReferences
                          ._inspectionRecordsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$MaterialsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectionRecordsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'material_id',
                      typedResults: items,
                    ),
                  if (quarantineRecordsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      MaterialRow,
                      $MaterialsTableTable,
                      QuarantineRecordRow,
                      $QuarantineRecordsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$MaterialsTableTableReferences
                          ._quarantineRecordsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$MaterialsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).quarantineRecordsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'material_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MaterialsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MaterialsTableTable,
      MaterialRow,
      $$MaterialsTableTableFilterComposer,
      $$MaterialsTableTableOrderingComposer,
      $$MaterialsTableTableAnnotationComposer,
      $$MaterialsTableTableCreateCompanionBuilder,
      $$MaterialsTableTableUpdateCompanionBuilder,
      (MaterialRow, $$MaterialsTableTableReferences),
      MaterialRow,
      PrefetchHooks Function({
        bool supplierId,
        bool defaultLocationId,
        bool packingInstructionsTableRefs,
        bool purchaseOrdersTableRefs,
        bool shipmentsTableRefs,
        bool inspectionRecordsTableRefs,
        bool quarantineRecordsTableRefs,
      })
    >;
typedef $$SyncOutboxTableTableCreateCompanionBuilder =
    SyncOutboxTableCompanion Function({
      required String eventId,
      required String aggregateType,
      required String aggregateId,
      required String operationType,
      required String payloadJson,
      Value<int> baseVersion,
      Value<String> status,
      Value<int> retryCount,
      Value<DateTime?> nextAttemptAt,
      Value<String?> lastError,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$SyncOutboxTableTableUpdateCompanionBuilder =
    SyncOutboxTableCompanion Function({
      Value<String> eventId,
      Value<String> aggregateType,
      Value<String> aggregateId,
      Value<String> operationType,
      Value<String> payloadJson,
      Value<int> baseVersion,
      Value<String> status,
      Value<int> retryCount,
      Value<DateTime?> nextAttemptAt,
      Value<String?> lastError,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$SyncOutboxTableTableFilterComposer
    extends Composer<_$AppDatabase, $SyncOutboxTableTable> {
  $$SyncOutboxTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aggregateType => $composableBuilder(
    column: $table.aggregateType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aggregateId => $composableBuilder(
    column: $table.aggregateId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operationType => $composableBuilder(
    column: $table.operationType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncOutboxTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncOutboxTableTable> {
  $$SyncOutboxTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aggregateType => $composableBuilder(
    column: $table.aggregateType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aggregateId => $composableBuilder(
    column: $table.aggregateId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operationType => $composableBuilder(
    column: $table.operationType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncOutboxTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncOutboxTableTable> {
  $$SyncOutboxTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<String> get aggregateType => $composableBuilder(
    column: $table.aggregateType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get aggregateId => $composableBuilder(
    column: $table.aggregateId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get operationType => $composableBuilder(
    column: $table.operationType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SyncOutboxTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncOutboxTableTable,
          SyncOutboxRow,
          $$SyncOutboxTableTableFilterComposer,
          $$SyncOutboxTableTableOrderingComposer,
          $$SyncOutboxTableTableAnnotationComposer,
          $$SyncOutboxTableTableCreateCompanionBuilder,
          $$SyncOutboxTableTableUpdateCompanionBuilder,
          (
            SyncOutboxRow,
            BaseReferences<_$AppDatabase, $SyncOutboxTableTable, SyncOutboxRow>,
          ),
          SyncOutboxRow,
          PrefetchHooks Function()
        > {
  $$SyncOutboxTableTableTableManager(
    _$AppDatabase db,
    $SyncOutboxTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$SyncOutboxTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$SyncOutboxTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$SyncOutboxTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> eventId = const Value.absent(),
                Value<String> aggregateType = const Value.absent(),
                Value<String> aggregateId = const Value.absent(),
                Value<String> operationType = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> baseVersion = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<DateTime?> nextAttemptAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncOutboxTableCompanion(
                eventId: eventId,
                aggregateType: aggregateType,
                aggregateId: aggregateId,
                operationType: operationType,
                payloadJson: payloadJson,
                baseVersion: baseVersion,
                status: status,
                retryCount: retryCount,
                nextAttemptAt: nextAttemptAt,
                lastError: lastError,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String eventId,
                required String aggregateType,
                required String aggregateId,
                required String operationType,
                required String payloadJson,
                Value<int> baseVersion = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<DateTime?> nextAttemptAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => SyncOutboxTableCompanion.insert(
                eventId: eventId,
                aggregateType: aggregateType,
                aggregateId: aggregateId,
                operationType: operationType,
                payloadJson: payloadJson,
                baseVersion: baseVersion,
                status: status,
                retryCount: retryCount,
                nextAttemptAt: nextAttemptAt,
                lastError: lastError,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$SyncOutboxTableTable, SyncOutboxRow>(
                            table,
                          ),
                          BaseReferences<
                            _$AppDatabase,
                            $SyncOutboxTableTable,
                            SyncOutboxRow
                          >(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncOutboxTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncOutboxTableTable,
      SyncOutboxRow,
      $$SyncOutboxTableTableFilterComposer,
      $$SyncOutboxTableTableOrderingComposer,
      $$SyncOutboxTableTableAnnotationComposer,
      $$SyncOutboxTableTableCreateCompanionBuilder,
      $$SyncOutboxTableTableUpdateCompanionBuilder,
      (
        SyncOutboxRow,
        BaseReferences<_$AppDatabase, $SyncOutboxTableTable, SyncOutboxRow>,
      ),
      SyncOutboxRow,
      PrefetchHooks Function()
    >;
typedef $$AuditEventsTableTableCreateCompanionBuilder =
    AuditEventsTableCompanion Function({
      required String id,
      required String eventId,
      required DateTime occurredAt,
      required String actorUid,
      required String actorName,
      required String actorRole,
      required String facilityId,
      Value<String?> supplierId,
      required String action,
      required String entityType,
      required String entityId,
      required String entityRef,
      required String details,
      Value<String> syncStatus,
      Value<int> rowid,
    });
typedef $$AuditEventsTableTableUpdateCompanionBuilder =
    AuditEventsTableCompanion Function({
      Value<String> id,
      Value<String> eventId,
      Value<DateTime> occurredAt,
      Value<String> actorUid,
      Value<String> actorName,
      Value<String> actorRole,
      Value<String> facilityId,
      Value<String?> supplierId,
      Value<String> action,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> entityRef,
      Value<String> details,
      Value<String> syncStatus,
      Value<int> rowid,
    });

class $$AuditEventsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AuditEventsTableTable> {
  $$AuditEventsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorUid => $composableBuilder(
    column: $table.actorUid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorName => $composableBuilder(
    column: $table.actorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorRole => $composableBuilder(
    column: $table.actorRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supplierId => $composableBuilder(
    column: $table.supplierId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityRef => $composableBuilder(
    column: $table.entityRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuditEventsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditEventsTableTable> {
  $$AuditEventsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorUid => $composableBuilder(
    column: $table.actorUid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorName => $composableBuilder(
    column: $table.actorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorRole => $composableBuilder(
    column: $table.actorRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supplierId => $composableBuilder(
    column: $table.supplierId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityRef => $composableBuilder(
    column: $table.entityRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuditEventsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditEventsTableTable> {
  $$AuditEventsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actorUid =>
      $composableBuilder(column: $table.actorUid, builder: (column) => column);

  GeneratedColumn<String> get actorName =>
      $composableBuilder(column: $table.actorName, builder: (column) => column);

  GeneratedColumn<String> get actorRole =>
      $composableBuilder(column: $table.actorRole, builder: (column) => column);

  GeneratedColumn<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get supplierId => $composableBuilder(
    column: $table.supplierId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get entityRef =>
      $composableBuilder(column: $table.entityRef, builder: (column) => column);

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );
}

class $$AuditEventsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditEventsTableTable,
          AuditEventRow,
          $$AuditEventsTableTableFilterComposer,
          $$AuditEventsTableTableOrderingComposer,
          $$AuditEventsTableTableAnnotationComposer,
          $$AuditEventsTableTableCreateCompanionBuilder,
          $$AuditEventsTableTableUpdateCompanionBuilder,
          (
            AuditEventRow,
            BaseReferences<
              _$AppDatabase,
              $AuditEventsTableTable,
              AuditEventRow
            >,
          ),
          AuditEventRow,
          PrefetchHooks Function()
        > {
  $$AuditEventsTableTableTableManager(
    _$AppDatabase db,
    $AuditEventsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$AuditEventsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$AuditEventsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$AuditEventsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> eventId = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<String> actorUid = const Value.absent(),
                Value<String> actorName = const Value.absent(),
                Value<String> actorRole = const Value.absent(),
                Value<String> facilityId = const Value.absent(),
                Value<String?> supplierId = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> entityRef = const Value.absent(),
                Value<String> details = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditEventsTableCompanion(
                id: id,
                eventId: eventId,
                occurredAt: occurredAt,
                actorUid: actorUid,
                actorName: actorName,
                actorRole: actorRole,
                facilityId: facilityId,
                supplierId: supplierId,
                action: action,
                entityType: entityType,
                entityId: entityId,
                entityRef: entityRef,
                details: details,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String eventId,
                required DateTime occurredAt,
                required String actorUid,
                required String actorName,
                required String actorRole,
                required String facilityId,
                Value<String?> supplierId = const Value.absent(),
                required String action,
                required String entityType,
                required String entityId,
                required String entityRef,
                required String details,
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditEventsTableCompanion.insert(
                id: id,
                eventId: eventId,
                occurredAt: occurredAt,
                actorUid: actorUid,
                actorName: actorName,
                actorRole: actorRole,
                facilityId: facilityId,
                supplierId: supplierId,
                action: action,
                entityType: entityType,
                entityId: entityId,
                entityRef: entityRef,
                details: details,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$AuditEventsTableTable, AuditEventRow>(
                            table,
                          ),
                          BaseReferences<
                            _$AppDatabase,
                            $AuditEventsTableTable,
                            AuditEventRow
                          >(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditEventsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditEventsTableTable,
      AuditEventRow,
      $$AuditEventsTableTableFilterComposer,
      $$AuditEventsTableTableOrderingComposer,
      $$AuditEventsTableTableAnnotationComposer,
      $$AuditEventsTableTableCreateCompanionBuilder,
      $$AuditEventsTableTableUpdateCompanionBuilder,
      (
        AuditEventRow,
        BaseReferences<_$AppDatabase, $AuditEventsTableTable, AuditEventRow>,
      ),
      AuditEventRow,
      PrefetchHooks Function()
    >;
typedef $$PackingInstructionsTableTableCreateCompanionBuilder =
    PackingInstructionsTableCompanion Function({
      required String id,
      required String code,
      required String materialId,
      required String title,
      required String revision,
      required DateTime effectiveDate,
      required String stepsJson,
      required String requiredMaterialsJson,
      required String handlingPrecautionsJson,
      required String stackingRestrictions,
      required String transportRequirements,
      required String documentRef,
      required String photoCaption,
      Value<bool> isActive,
      Value<int> version,
      required DateTime updatedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });
typedef $$PackingInstructionsTableTableUpdateCompanionBuilder =
    PackingInstructionsTableCompanion Function({
      Value<String> id,
      Value<String> code,
      Value<String> materialId,
      Value<String> title,
      Value<String> revision,
      Value<DateTime> effectiveDate,
      Value<String> stepsJson,
      Value<String> requiredMaterialsJson,
      Value<String> handlingPrecautionsJson,
      Value<String> stackingRestrictions,
      Value<String> transportRequirements,
      Value<String> documentRef,
      Value<String> photoCaption,
      Value<bool> isActive,
      Value<int> version,
      Value<DateTime> updatedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });

final class $$PackingInstructionsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PackingInstructionsTableTable,
          PackingInstructionRow
        > {
  $$PackingInstructionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MaterialsTableTable _materialIdTable(_$AppDatabase db) =>
      db.materialsTable.createAlias(
        'packing_instructions_table__material_id__materials_table__id',
      );

  $$MaterialsTableTableProcessedTableManager get materialId {
    final $_column = $_itemColumn<String>('material_id')!;

    final manager = $$MaterialsTableTableTableManager(
      $_db,
      $_db.materialsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materialIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PurchaseOrdersTableTable, List<PurchaseOrderRow>>
  _purchaseOrdersTableRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.purchaseOrdersTable,
    aliasName:
        'packing_instructions_table__id__purchase_orders_table__packing_instruction_id',
  );

  $$PurchaseOrdersTableTableProcessedTableManager get purchaseOrdersTableRefs {
    final manager = $$PurchaseOrdersTableTableTableManager(
      $_db,
      $_db.purchaseOrdersTable,
    ).filter(
      (f) => f.packingInstructionId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(
      _purchaseOrdersTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $PackingAcknowledgementsTableTable,
    List<PackingAcknowledgementRow>
  >
  _packingAcknowledgementsTableRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.packingAcknowledgementsTable,
    aliasName:
        'packing_instructions_table__id__packing_acknowledgements_table__instruction_id',
  );

  $$PackingAcknowledgementsTableTableProcessedTableManager
  get packingAcknowledgementsTableRefs {
    final manager = $$PackingAcknowledgementsTableTableTableManager(
      $_db,
      $_db.packingAcknowledgementsTable,
    ).filter((f) => f.instructionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _packingAcknowledgementsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $InspectionRecordsTableTable,
    List<InspectionRecordRow>
  >
  _inspectionRecordsTableRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.inspectionRecordsTable,
    aliasName:
        'packing_instructions_table__id__inspection_records_table__packing_instruction_id',
  );

  $$InspectionRecordsTableTableProcessedTableManager
  get inspectionRecordsTableRefs {
    final manager = $$InspectionRecordsTableTableTableManager(
      $_db,
      $_db.inspectionRecordsTable,
    ).filter(
      (f) => f.packingInstructionId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(
      _inspectionRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PackingInstructionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PackingInstructionsTableTable> {
  $$PackingInstructionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get effectiveDate => $composableBuilder(
    column: $table.effectiveDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stepsJson => $composableBuilder(
    column: $table.stepsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requiredMaterialsJson => $composableBuilder(
    column: $table.requiredMaterialsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get handlingPrecautionsJson => $composableBuilder(
    column: $table.handlingPrecautionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stackingRestrictions => $composableBuilder(
    column: $table.stackingRestrictions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transportRequirements => $composableBuilder(
    column: $table.transportRequirements,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get documentRef => $composableBuilder(
    column: $table.documentRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoCaption => $composableBuilder(
    column: $table.photoCaption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$MaterialsTableTableFilterComposer get materialId {
    final $$MaterialsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableFilterComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> purchaseOrdersTableRefs(
    Expression<bool> Function($$PurchaseOrdersTableTableFilterComposer f) f,
  ) {
    final $$PurchaseOrdersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseOrdersTable,
      getReferencedColumn: (t) => t.packingInstructionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableTableFilterComposer(
            $db: $db,
            $table: $db.purchaseOrdersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> packingAcknowledgementsTableRefs(
    Expression<bool> Function(
      $$PackingAcknowledgementsTableTableFilterComposer f,
    )
    f,
  ) {
    final $$PackingAcknowledgementsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.packingAcknowledgementsTable,
          getReferencedColumn: (t) => t.instructionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingAcknowledgementsTableTableFilterComposer(
                $db: $db,
                $table: $db.packingAcknowledgementsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> inspectionRecordsTableRefs(
    Expression<bool> Function($$InspectionRecordsTableTableFilterComposer f) f,
  ) {
    final $$InspectionRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.packingInstructionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PackingInstructionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PackingInstructionsTableTable> {
  $$PackingInstructionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get effectiveDate => $composableBuilder(
    column: $table.effectiveDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stepsJson => $composableBuilder(
    column: $table.stepsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requiredMaterialsJson => $composableBuilder(
    column: $table.requiredMaterialsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get handlingPrecautionsJson => $composableBuilder(
    column: $table.handlingPrecautionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stackingRestrictions => $composableBuilder(
    column: $table.stackingRestrictions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transportRequirements => $composableBuilder(
    column: $table.transportRequirements,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get documentRef => $composableBuilder(
    column: $table.documentRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoCaption => $composableBuilder(
    column: $table.photoCaption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$MaterialsTableTableOrderingComposer get materialId {
    final $$MaterialsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableOrderingComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PackingInstructionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PackingInstructionsTableTable> {
  $$PackingInstructionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<DateTime> get effectiveDate => $composableBuilder(
    column: $table.effectiveDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stepsJson =>
      $composableBuilder(column: $table.stepsJson, builder: (column) => column);

  GeneratedColumn<String> get requiredMaterialsJson => $composableBuilder(
    column: $table.requiredMaterialsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get handlingPrecautionsJson => $composableBuilder(
    column: $table.handlingPrecautionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stackingRestrictions => $composableBuilder(
    column: $table.stackingRestrictions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transportRequirements => $composableBuilder(
    column: $table.transportRequirements,
    builder: (column) => column,
  );

  GeneratedColumn<String> get documentRef => $composableBuilder(
    column: $table.documentRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoCaption => $composableBuilder(
    column: $table.photoCaption,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  $$MaterialsTableTableAnnotationComposer get materialId {
    final $$MaterialsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> purchaseOrdersTableRefs<T extends Object>(
    Expression<T> Function($$PurchaseOrdersTableTableAnnotationComposer a) f,
  ) {
    final $$PurchaseOrdersTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.purchaseOrdersTable,
          getReferencedColumn: (t) => t.packingInstructionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchaseOrdersTableTableAnnotationComposer(
                $db: $db,
                $table: $db.purchaseOrdersTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> packingAcknowledgementsTableRefs<T extends Object>(
    Expression<T> Function(
      $$PackingAcknowledgementsTableTableAnnotationComposer a,
    )
    f,
  ) {
    final $$PackingAcknowledgementsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.packingAcknowledgementsTable,
          getReferencedColumn: (t) => t.instructionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingAcknowledgementsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.packingAcknowledgementsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> inspectionRecordsTableRefs<T extends Object>(
    Expression<T> Function($$InspectionRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$InspectionRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.packingInstructionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PackingInstructionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PackingInstructionsTableTable,
          PackingInstructionRow,
          $$PackingInstructionsTableTableFilterComposer,
          $$PackingInstructionsTableTableOrderingComposer,
          $$PackingInstructionsTableTableAnnotationComposer,
          $$PackingInstructionsTableTableCreateCompanionBuilder,
          $$PackingInstructionsTableTableUpdateCompanionBuilder,
          (PackingInstructionRow, $$PackingInstructionsTableTableReferences),
          PackingInstructionRow,
          PrefetchHooks Function({
            bool materialId,
            bool purchaseOrdersTableRefs,
            bool packingAcknowledgementsTableRefs,
            bool inspectionRecordsTableRefs,
          })
        > {
  $$PackingInstructionsTableTableTableManager(
    _$AppDatabase db,
    $PackingInstructionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$PackingInstructionsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$PackingInstructionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$PackingInstructionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> materialId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> revision = const Value.absent(),
                Value<DateTime> effectiveDate = const Value.absent(),
                Value<String> stepsJson = const Value.absent(),
                Value<String> requiredMaterialsJson = const Value.absent(),
                Value<String> handlingPrecautionsJson = const Value.absent(),
                Value<String> stackingRestrictions = const Value.absent(),
                Value<String> transportRequirements = const Value.absent(),
                Value<String> documentRef = const Value.absent(),
                Value<String> photoCaption = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PackingInstructionsTableCompanion(
                id: id,
                code: code,
                materialId: materialId,
                title: title,
                revision: revision,
                effectiveDate: effectiveDate,
                stepsJson: stepsJson,
                requiredMaterialsJson: requiredMaterialsJson,
                handlingPrecautionsJson: handlingPrecautionsJson,
                stackingRestrictions: stackingRestrictions,
                transportRequirements: transportRequirements,
                documentRef: documentRef,
                photoCaption: photoCaption,
                isActive: isActive,
                version: version,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String code,
                required String materialId,
                required String title,
                required String revision,
                required DateTime effectiveDate,
                required String stepsJson,
                required String requiredMaterialsJson,
                required String handlingPrecautionsJson,
                required String stackingRestrictions,
                required String transportRequirements,
                required String documentRef,
                required String photoCaption,
                Value<bool> isActive = const Value.absent(),
                Value<int> version = const Value.absent(),
                required DateTime updatedAt,
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PackingInstructionsTableCompanion.insert(
                id: id,
                code: code,
                materialId: materialId,
                title: title,
                revision: revision,
                effectiveDate: effectiveDate,
                stepsJson: stepsJson,
                requiredMaterialsJson: requiredMaterialsJson,
                handlingPrecautionsJson: handlingPrecautionsJson,
                stackingRestrictions: stackingRestrictions,
                transportRequirements: transportRequirements,
                documentRef: documentRef,
                photoCaption: photoCaption,
                isActive: isActive,
                version: version,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<
                            $PackingInstructionsTableTable,
                            PackingInstructionRow
                          >(table),
                          $$PackingInstructionsTableTableReferences(
                            db,
                            table,
                            e,
                          ),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            materialId = false,
            purchaseOrdersTableRefs = false,
            packingAcknowledgementsTableRefs = false,
            inspectionRecordsTableRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (purchaseOrdersTableRefs) db.purchaseOrdersTable,
                if (packingAcknowledgementsTableRefs)
                  db.packingAcknowledgementsTable,
                if (inspectionRecordsTableRefs) db.inspectionRecordsTable,
              ],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (materialId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.materialId,
                            referencedTable:
                                $$PackingInstructionsTableTableReferences
                                    ._materialIdTable(db),
                            referencedColumn:
                                $$PackingInstructionsTableTableReferences
                                    ._materialIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (purchaseOrdersTableRefs)
                    await $_getPrefetchedDataByColumns<
                      PackingInstructionRow,
                      $PackingInstructionsTableTable,
                      PurchaseOrderRow,
                      $PurchaseOrdersTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$PackingInstructionsTableTableReferences
                          ._purchaseOrdersTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$PackingInstructionsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).purchaseOrdersTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'packing_instruction_id',
                      typedResults: items,
                    ),
                  if (packingAcknowledgementsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      PackingInstructionRow,
                      $PackingInstructionsTableTable,
                      PackingAcknowledgementRow,
                      $PackingAcknowledgementsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$PackingInstructionsTableTableReferences
                          ._packingAcknowledgementsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$PackingInstructionsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).packingAcknowledgementsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'instruction_id',
                      typedResults: items,
                    ),
                  if (inspectionRecordsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      PackingInstructionRow,
                      $PackingInstructionsTableTable,
                      InspectionRecordRow,
                      $InspectionRecordsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$PackingInstructionsTableTableReferences
                          ._inspectionRecordsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$PackingInstructionsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectionRecordsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'packing_instruction_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PackingInstructionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PackingInstructionsTableTable,
      PackingInstructionRow,
      $$PackingInstructionsTableTableFilterComposer,
      $$PackingInstructionsTableTableOrderingComposer,
      $$PackingInstructionsTableTableAnnotationComposer,
      $$PackingInstructionsTableTableCreateCompanionBuilder,
      $$PackingInstructionsTableTableUpdateCompanionBuilder,
      (PackingInstructionRow, $$PackingInstructionsTableTableReferences),
      PackingInstructionRow,
      PrefetchHooks Function({
        bool materialId,
        bool purchaseOrdersTableRefs,
        bool packingAcknowledgementsTableRefs,
        bool inspectionRecordsTableRefs,
      })
    >;
typedef $$PurchaseOrdersTableTableCreateCompanionBuilder =
    PurchaseOrdersTableCompanion Function({
      required String id,
      required String poNumber,
      required String supplierId,
      required String facilityId,
      required String facilityName,
      required String materialId,
      required int orderedQuantity,
      required String unit,
      required DateTime requiredByDate,
      required DateTime issuedDate,
      required String packingInstructionId,
      Value<String> status,
      Value<bool> isUrgent,
      Value<int> version,
      required DateTime updatedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });
typedef $$PurchaseOrdersTableTableUpdateCompanionBuilder =
    PurchaseOrdersTableCompanion Function({
      Value<String> id,
      Value<String> poNumber,
      Value<String> supplierId,
      Value<String> facilityId,
      Value<String> facilityName,
      Value<String> materialId,
      Value<int> orderedQuantity,
      Value<String> unit,
      Value<DateTime> requiredByDate,
      Value<DateTime> issuedDate,
      Value<String> packingInstructionId,
      Value<String> status,
      Value<bool> isUrgent,
      Value<int> version,
      Value<DateTime> updatedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });

final class $$PurchaseOrdersTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PurchaseOrdersTableTable,
          PurchaseOrderRow
        > {
  $$PurchaseOrdersTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SuppliersTableTable _supplierIdTable(_$AppDatabase db) => db
      .suppliersTable
      .createAlias('purchase_orders_table__supplier_id__suppliers_table__id');

  $$SuppliersTableTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<String>('supplier_id')!;

    final manager = $$SuppliersTableTableTableManager(
      $_db,
      $_db.suppliersTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MaterialsTableTable _materialIdTable(_$AppDatabase db) => db
      .materialsTable
      .createAlias('purchase_orders_table__material_id__materials_table__id');

  $$MaterialsTableTableProcessedTableManager get materialId {
    final $_column = $_itemColumn<String>('material_id')!;

    final manager = $$MaterialsTableTableTableManager(
      $_db,
      $_db.materialsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materialIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PackingInstructionsTableTable _packingInstructionIdTable(
    _$AppDatabase db,
  ) => db.packingInstructionsTable.createAlias(
    'purchase_orders_table__packing_instruction_id__packing_instructions_table__id',
  );

  $$PackingInstructionsTableTableProcessedTableManager
  get packingInstructionId {
    final $_column = $_itemColumn<String>('packing_instruction_id')!;

    final manager = $$PackingInstructionsTableTableTableManager(
      $_db,
      $_db.packingInstructionsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _packingInstructionIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $PackingAcknowledgementsTableTable,
    List<PackingAcknowledgementRow>
  >
  _packingAcknowledgementsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.packingAcknowledgementsTable,
        aliasName:
            'purchase_orders_table__id__packing_acknowledgements_table__po_id',
      );

  $$PackingAcknowledgementsTableTableProcessedTableManager
  get packingAcknowledgementsTableRefs {
    final manager = $$PackingAcknowledgementsTableTableTableManager(
      $_db,
      $_db.packingAcknowledgementsTable,
    ).filter((f) => f.poId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _packingAcknowledgementsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ShipmentsTableTable, List<ShipmentRow>>
  _shipmentsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.shipmentsTable,
    aliasName: 'purchase_orders_table__id__shipments_table__po_id',
  );

  $$ShipmentsTableTableProcessedTableManager get shipmentsTableRefs {
    final manager = $$ShipmentsTableTableTableManager(
      $_db,
      $_db.shipmentsTable,
    ).filter((f) => f.poId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_shipmentsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $VehicleArrivalsTableTable,
    List<VehicleArrivalRow>
  >
  _vehicleArrivalsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.vehicleArrivalsTable,
        aliasName: 'purchase_orders_table__id__vehicle_arrivals_table__po_id',
      );

  $$VehicleArrivalsTableTableProcessedTableManager
  get vehicleArrivalsTableRefs {
    final manager = $$VehicleArrivalsTableTableTableManager(
      $_db,
      $_db.vehicleArrivalsTable,
    ).filter((f) => f.poId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _vehicleArrivalsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PurchaseOrdersTableTableFilterComposer
    extends Composer<_$AppDatabase, $PurchaseOrdersTableTable> {
  $$PurchaseOrdersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get poNumber => $composableBuilder(
    column: $table.poNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityName => $composableBuilder(
    column: $table.facilityName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderedQuantity => $composableBuilder(
    column: $table.orderedQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get requiredByDate => $composableBuilder(
    column: $table.requiredByDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get issuedDate => $composableBuilder(
    column: $table.issuedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUrgent => $composableBuilder(
    column: $table.isUrgent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$SuppliersTableTableFilterComposer get supplierId {
    final $$SuppliersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableFilterComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaterialsTableTableFilterComposer get materialId {
    final $$MaterialsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableFilterComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PackingInstructionsTableTableFilterComposer get packingInstructionId {
    final $$PackingInstructionsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.packingInstructionId,
          referencedTable: $db.packingInstructionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingInstructionsTableTableFilterComposer(
                $db: $db,
                $table: $db.packingInstructionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<bool> packingAcknowledgementsTableRefs(
    Expression<bool> Function(
      $$PackingAcknowledgementsTableTableFilterComposer f,
    )
    f,
  ) {
    final $$PackingAcknowledgementsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.packingAcknowledgementsTable,
          getReferencedColumn: (t) => t.poId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingAcknowledgementsTableTableFilterComposer(
                $db: $db,
                $table: $db.packingAcknowledgementsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> shipmentsTableRefs(
    Expression<bool> Function($$ShipmentsTableTableFilterComposer f) f,
  ) {
    final $$ShipmentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.poId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableFilterComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> vehicleArrivalsTableRefs(
    Expression<bool> Function($$VehicleArrivalsTableTableFilterComposer f) f,
  ) {
    final $$VehicleArrivalsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicleArrivalsTable,
      getReferencedColumn: (t) => t.poId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleArrivalsTableTableFilterComposer(
            $db: $db,
            $table: $db.vehicleArrivalsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PurchaseOrdersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PurchaseOrdersTableTable> {
  $$PurchaseOrdersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get poNumber => $composableBuilder(
    column: $table.poNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityName => $composableBuilder(
    column: $table.facilityName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderedQuantity => $composableBuilder(
    column: $table.orderedQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get requiredByDate => $composableBuilder(
    column: $table.requiredByDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get issuedDate => $composableBuilder(
    column: $table.issuedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUrgent => $composableBuilder(
    column: $table.isUrgent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$SuppliersTableTableOrderingComposer get supplierId {
    final $$SuppliersTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableOrderingComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaterialsTableTableOrderingComposer get materialId {
    final $$MaterialsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableOrderingComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PackingInstructionsTableTableOrderingComposer get packingInstructionId {
    final $$PackingInstructionsTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.packingInstructionId,
          referencedTable: $db.packingInstructionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingInstructionsTableTableOrderingComposer(
                $db: $db,
                $table: $db.packingInstructionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PurchaseOrdersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PurchaseOrdersTableTable> {
  $$PurchaseOrdersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get poNumber =>
      $composableBuilder(column: $table.poNumber, builder: (column) => column);

  GeneratedColumn<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get facilityName => $composableBuilder(
    column: $table.facilityName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get orderedQuantity => $composableBuilder(
    column: $table.orderedQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<DateTime> get requiredByDate => $composableBuilder(
    column: $table.requiredByDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get issuedDate => $composableBuilder(
    column: $table.issuedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isUrgent =>
      $composableBuilder(column: $table.isUrgent, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  $$SuppliersTableTableAnnotationComposer get supplierId {
    final $$SuppliersTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaterialsTableTableAnnotationComposer get materialId {
    final $$MaterialsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PackingInstructionsTableTableAnnotationComposer get packingInstructionId {
    final $$PackingInstructionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.packingInstructionId,
          referencedTable: $db.packingInstructionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingInstructionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.packingInstructionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> packingAcknowledgementsTableRefs<T extends Object>(
    Expression<T> Function(
      $$PackingAcknowledgementsTableTableAnnotationComposer a,
    )
    f,
  ) {
    final $$PackingAcknowledgementsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.packingAcknowledgementsTable,
          getReferencedColumn: (t) => t.poId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingAcknowledgementsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.packingAcknowledgementsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> shipmentsTableRefs<T extends Object>(
    Expression<T> Function($$ShipmentsTableTableAnnotationComposer a) f,
  ) {
    final $$ShipmentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.poId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> vehicleArrivalsTableRefs<T extends Object>(
    Expression<T> Function($$VehicleArrivalsTableTableAnnotationComposer a) f,
  ) {
    final $$VehicleArrivalsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.vehicleArrivalsTable,
          getReferencedColumn: (t) => t.poId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleArrivalsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.vehicleArrivalsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PurchaseOrdersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PurchaseOrdersTableTable,
          PurchaseOrderRow,
          $$PurchaseOrdersTableTableFilterComposer,
          $$PurchaseOrdersTableTableOrderingComposer,
          $$PurchaseOrdersTableTableAnnotationComposer,
          $$PurchaseOrdersTableTableCreateCompanionBuilder,
          $$PurchaseOrdersTableTableUpdateCompanionBuilder,
          (PurchaseOrderRow, $$PurchaseOrdersTableTableReferences),
          PurchaseOrderRow,
          PrefetchHooks Function({
            bool supplierId,
            bool materialId,
            bool packingInstructionId,
            bool packingAcknowledgementsTableRefs,
            bool shipmentsTableRefs,
            bool vehicleArrivalsTableRefs,
          })
        > {
  $$PurchaseOrdersTableTableTableManager(
    _$AppDatabase db,
    $PurchaseOrdersTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$PurchaseOrdersTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$PurchaseOrdersTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$PurchaseOrdersTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> poNumber = const Value.absent(),
                Value<String> supplierId = const Value.absent(),
                Value<String> facilityId = const Value.absent(),
                Value<String> facilityName = const Value.absent(),
                Value<String> materialId = const Value.absent(),
                Value<int> orderedQuantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<DateTime> requiredByDate = const Value.absent(),
                Value<DateTime> issuedDate = const Value.absent(),
                Value<String> packingInstructionId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> isUrgent = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PurchaseOrdersTableCompanion(
                id: id,
                poNumber: poNumber,
                supplierId: supplierId,
                facilityId: facilityId,
                facilityName: facilityName,
                materialId: materialId,
                orderedQuantity: orderedQuantity,
                unit: unit,
                requiredByDate: requiredByDate,
                issuedDate: issuedDate,
                packingInstructionId: packingInstructionId,
                status: status,
                isUrgent: isUrgent,
                version: version,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String poNumber,
                required String supplierId,
                required String facilityId,
                required String facilityName,
                required String materialId,
                required int orderedQuantity,
                required String unit,
                required DateTime requiredByDate,
                required DateTime issuedDate,
                required String packingInstructionId,
                Value<String> status = const Value.absent(),
                Value<bool> isUrgent = const Value.absent(),
                Value<int> version = const Value.absent(),
                required DateTime updatedAt,
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PurchaseOrdersTableCompanion.insert(
                id: id,
                poNumber: poNumber,
                supplierId: supplierId,
                facilityId: facilityId,
                facilityName: facilityName,
                materialId: materialId,
                orderedQuantity: orderedQuantity,
                unit: unit,
                requiredByDate: requiredByDate,
                issuedDate: issuedDate,
                packingInstructionId: packingInstructionId,
                status: status,
                isUrgent: isUrgent,
                version: version,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<
                            $PurchaseOrdersTableTable,
                            PurchaseOrderRow
                          >(table),
                          $$PurchaseOrdersTableTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            supplierId = false,
            materialId = false,
            packingInstructionId = false,
            packingAcknowledgementsTableRefs = false,
            shipmentsTableRefs = false,
            vehicleArrivalsTableRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (packingAcknowledgementsTableRefs)
                  db.packingAcknowledgementsTable,
                if (shipmentsTableRefs) db.shipmentsTable,
                if (vehicleArrivalsTableRefs) db.vehicleArrivalsTable,
              ],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (supplierId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierId,
                            referencedTable:
                                $$PurchaseOrdersTableTableReferences
                                    ._supplierIdTable(db),
                            referencedColumn:
                                $$PurchaseOrdersTableTableReferences
                                    ._supplierIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (materialId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.materialId,
                            referencedTable:
                                $$PurchaseOrdersTableTableReferences
                                    ._materialIdTable(db),
                            referencedColumn:
                                $$PurchaseOrdersTableTableReferences
                                    ._materialIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (packingInstructionId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.packingInstructionId,
                            referencedTable:
                                $$PurchaseOrdersTableTableReferences
                                    ._packingInstructionIdTable(db),
                            referencedColumn:
                                $$PurchaseOrdersTableTableReferences
                                    ._packingInstructionIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (packingAcknowledgementsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      PurchaseOrderRow,
                      $PurchaseOrdersTableTable,
                      PackingAcknowledgementRow,
                      $PackingAcknowledgementsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$PurchaseOrdersTableTableReferences
                          ._packingAcknowledgementsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$PurchaseOrdersTableTableReferences(
                                db,
                                table,
                                p0,
                              ).packingAcknowledgementsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'po_id',
                      typedResults: items,
                    ),
                  if (shipmentsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      PurchaseOrderRow,
                      $PurchaseOrdersTableTable,
                      ShipmentRow,
                      $ShipmentsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$PurchaseOrdersTableTableReferences
                          ._shipmentsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$PurchaseOrdersTableTableReferences(
                                db,
                                table,
                                p0,
                              ).shipmentsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'po_id',
                      typedResults: items,
                    ),
                  if (vehicleArrivalsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      PurchaseOrderRow,
                      $PurchaseOrdersTableTable,
                      VehicleArrivalRow,
                      $VehicleArrivalsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$PurchaseOrdersTableTableReferences
                          ._vehicleArrivalsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$PurchaseOrdersTableTableReferences(
                                db,
                                table,
                                p0,
                              ).vehicleArrivalsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'po_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PurchaseOrdersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PurchaseOrdersTableTable,
      PurchaseOrderRow,
      $$PurchaseOrdersTableTableFilterComposer,
      $$PurchaseOrdersTableTableOrderingComposer,
      $$PurchaseOrdersTableTableAnnotationComposer,
      $$PurchaseOrdersTableTableCreateCompanionBuilder,
      $$PurchaseOrdersTableTableUpdateCompanionBuilder,
      (PurchaseOrderRow, $$PurchaseOrdersTableTableReferences),
      PurchaseOrderRow,
      PrefetchHooks Function({
        bool supplierId,
        bool materialId,
        bool packingInstructionId,
        bool packingAcknowledgementsTableRefs,
        bool shipmentsTableRefs,
        bool vehicleArrivalsTableRefs,
      })
    >;
typedef $$PackingAcknowledgementsTableTableCreateCompanionBuilder =
    PackingAcknowledgementsTableCompanion Function({
      required String id,
      required String eventId,
      required String instructionId,
      required String poId,
      required String supplierId,
      required String acknowledgedBy,
      required DateTime acknowledgedAt,
      required String revisionAcknowledged,
      Value<String> notes,
      Value<String> syncStatus,
      Value<int> rowid,
    });
typedef $$PackingAcknowledgementsTableTableUpdateCompanionBuilder =
    PackingAcknowledgementsTableCompanion Function({
      Value<String> id,
      Value<String> eventId,
      Value<String> instructionId,
      Value<String> poId,
      Value<String> supplierId,
      Value<String> acknowledgedBy,
      Value<DateTime> acknowledgedAt,
      Value<String> revisionAcknowledged,
      Value<String> notes,
      Value<String> syncStatus,
      Value<int> rowid,
    });

final class $$PackingAcknowledgementsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PackingAcknowledgementsTableTable,
          PackingAcknowledgementRow
        > {
  $$PackingAcknowledgementsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PackingInstructionsTableTable _instructionIdTable(
    _$AppDatabase db,
  ) => db.packingInstructionsTable.createAlias(
    'packing_acknowledgements_table__instruction_id__packing_instructions_table__id',
  );

  $$PackingInstructionsTableTableProcessedTableManager get instructionId {
    final $_column = $_itemColumn<String>('instruction_id')!;

    final manager = $$PackingInstructionsTableTableTableManager(
      $_db,
      $_db.packingInstructionsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instructionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PurchaseOrdersTableTable _poIdTable(_$AppDatabase db) =>
      db.purchaseOrdersTable.createAlias(
        'packing_acknowledgements_table__po_id__purchase_orders_table__id',
      );

  $$PurchaseOrdersTableTableProcessedTableManager get poId {
    final $_column = $_itemColumn<String>('po_id')!;

    final manager = $$PurchaseOrdersTableTableTableManager(
      $_db,
      $_db.purchaseOrdersTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_poIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SuppliersTableTable _supplierIdTable(_$AppDatabase db) =>
      db.suppliersTable.createAlias(
        'packing_acknowledgements_table__supplier_id__suppliers_table__id',
      );

  $$SuppliersTableTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<String>('supplier_id')!;

    final manager = $$SuppliersTableTableTableManager(
      $_db,
      $_db.suppliersTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PackingAcknowledgementsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PackingAcknowledgementsTableTable> {
  $$PackingAcknowledgementsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get acknowledgedBy => $composableBuilder(
    column: $table.acknowledgedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get acknowledgedAt => $composableBuilder(
    column: $table.acknowledgedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get revisionAcknowledged => $composableBuilder(
    column: $table.revisionAcknowledged,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$PackingInstructionsTableTableFilterComposer get instructionId {
    final $$PackingInstructionsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.instructionId,
          referencedTable: $db.packingInstructionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingInstructionsTableTableFilterComposer(
                $db: $db,
                $table: $db.packingInstructionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$PurchaseOrdersTableTableFilterComposer get poId {
    final $$PurchaseOrdersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.poId,
      referencedTable: $db.purchaseOrdersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableTableFilterComposer(
            $db: $db,
            $table: $db.purchaseOrdersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableTableFilterComposer get supplierId {
    final $$SuppliersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableFilterComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PackingAcknowledgementsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PackingAcknowledgementsTableTable> {
  $$PackingAcknowledgementsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get acknowledgedBy => $composableBuilder(
    column: $table.acknowledgedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get acknowledgedAt => $composableBuilder(
    column: $table.acknowledgedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get revisionAcknowledged => $composableBuilder(
    column: $table.revisionAcknowledged,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$PackingInstructionsTableTableOrderingComposer get instructionId {
    final $$PackingInstructionsTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.instructionId,
          referencedTable: $db.packingInstructionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingInstructionsTableTableOrderingComposer(
                $db: $db,
                $table: $db.packingInstructionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$PurchaseOrdersTableTableOrderingComposer get poId {
    final $$PurchaseOrdersTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.poId,
          referencedTable: $db.purchaseOrdersTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchaseOrdersTableTableOrderingComposer(
                $db: $db,
                $table: $db.purchaseOrdersTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SuppliersTableTableOrderingComposer get supplierId {
    final $$SuppliersTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableOrderingComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PackingAcknowledgementsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PackingAcknowledgementsTableTable> {
  $$PackingAcknowledgementsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<String> get acknowledgedBy => $composableBuilder(
    column: $table.acknowledgedBy,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get acknowledgedAt => $composableBuilder(
    column: $table.acknowledgedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get revisionAcknowledged => $composableBuilder(
    column: $table.revisionAcknowledged,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  $$PackingInstructionsTableTableAnnotationComposer get instructionId {
    final $$PackingInstructionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.instructionId,
          referencedTable: $db.packingInstructionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingInstructionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.packingInstructionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$PurchaseOrdersTableTableAnnotationComposer get poId {
    final $$PurchaseOrdersTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.poId,
          referencedTable: $db.purchaseOrdersTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchaseOrdersTableTableAnnotationComposer(
                $db: $db,
                $table: $db.purchaseOrdersTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SuppliersTableTableAnnotationComposer get supplierId {
    final $$SuppliersTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PackingAcknowledgementsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PackingAcknowledgementsTableTable,
          PackingAcknowledgementRow,
          $$PackingAcknowledgementsTableTableFilterComposer,
          $$PackingAcknowledgementsTableTableOrderingComposer,
          $$PackingAcknowledgementsTableTableAnnotationComposer,
          $$PackingAcknowledgementsTableTableCreateCompanionBuilder,
          $$PackingAcknowledgementsTableTableUpdateCompanionBuilder,
          (
            PackingAcknowledgementRow,
            $$PackingAcknowledgementsTableTableReferences,
          ),
          PackingAcknowledgementRow,
          PrefetchHooks Function({
            bool instructionId,
            bool poId,
            bool supplierId,
          })
        > {
  $$PackingAcknowledgementsTableTableTableManager(
    _$AppDatabase db,
    $PackingAcknowledgementsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$PackingAcknowledgementsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$PackingAcknowledgementsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$PackingAcknowledgementsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> eventId = const Value.absent(),
                Value<String> instructionId = const Value.absent(),
                Value<String> poId = const Value.absent(),
                Value<String> supplierId = const Value.absent(),
                Value<String> acknowledgedBy = const Value.absent(),
                Value<DateTime> acknowledgedAt = const Value.absent(),
                Value<String> revisionAcknowledged = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PackingAcknowledgementsTableCompanion(
                id: id,
                eventId: eventId,
                instructionId: instructionId,
                poId: poId,
                supplierId: supplierId,
                acknowledgedBy: acknowledgedBy,
                acknowledgedAt: acknowledgedAt,
                revisionAcknowledged: revisionAcknowledged,
                notes: notes,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String eventId,
                required String instructionId,
                required String poId,
                required String supplierId,
                required String acknowledgedBy,
                required DateTime acknowledgedAt,
                required String revisionAcknowledged,
                Value<String> notes = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PackingAcknowledgementsTableCompanion.insert(
                id: id,
                eventId: eventId,
                instructionId: instructionId,
                poId: poId,
                supplierId: supplierId,
                acknowledgedBy: acknowledgedBy,
                acknowledgedAt: acknowledgedAt,
                revisionAcknowledged: revisionAcknowledged,
                notes: notes,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<
                            $PackingAcknowledgementsTableTable,
                            PackingAcknowledgementRow
                          >(table),
                          $$PackingAcknowledgementsTableTableReferences(
                            db,
                            table,
                            e,
                          ),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            instructionId = false,
            poId = false,
            supplierId = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (instructionId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.instructionId,
                            referencedTable:
                                $$PackingAcknowledgementsTableTableReferences
                                    ._instructionIdTable(db),
                            referencedColumn:
                                $$PackingAcknowledgementsTableTableReferences
                                    ._instructionIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (poId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.poId,
                            referencedTable:
                                $$PackingAcknowledgementsTableTableReferences
                                    ._poIdTable(db),
                            referencedColumn:
                                $$PackingAcknowledgementsTableTableReferences
                                    ._poIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (supplierId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierId,
                            referencedTable:
                                $$PackingAcknowledgementsTableTableReferences
                                    ._supplierIdTable(db),
                            referencedColumn:
                                $$PackingAcknowledgementsTableTableReferences
                                    ._supplierIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PackingAcknowledgementsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PackingAcknowledgementsTableTable,
      PackingAcknowledgementRow,
      $$PackingAcknowledgementsTableTableFilterComposer,
      $$PackingAcknowledgementsTableTableOrderingComposer,
      $$PackingAcknowledgementsTableTableAnnotationComposer,
      $$PackingAcknowledgementsTableTableCreateCompanionBuilder,
      $$PackingAcknowledgementsTableTableUpdateCompanionBuilder,
      (
        PackingAcknowledgementRow,
        $$PackingAcknowledgementsTableTableReferences,
      ),
      PackingAcknowledgementRow,
      PrefetchHooks Function({bool instructionId, bool poId, bool supplierId})
    >;
typedef $$ShipmentsTableTableCreateCompanionBuilder =
    ShipmentsTableCompanion Function({
      required String id,
      required String shipmentRef,
      required String poId,
      required String poNumber,
      required String supplierId,
      required String facilityId,
      required String destinationFacility,
      Value<String> stage,
      required DateTime dispatchDate,
      required DateTime expectedDeliveryDate,
      Value<DateTime?> actualArrivalDate,
      required String carrierName,
      required String vehicleNumber,
      required String driverName,
      required String driverPhone,
      Value<String?> dockBay,
      Value<String?> proofOfDeliveryRef,
      Value<String?> proofOfDeliveryNote,
      Value<bool> isDelayed,
      Value<String?> delayReason,
      required String materialId,
      required int expectedQuantity,
      required int dispatchedQuantity,
      Value<int> acceptedQuantity,
      Value<int> rejectedQuantity,
      required String unit,
      required int packageCount,
      required String qrIdentifier,
      Value<int> version,
      required DateTime updatedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });
typedef $$ShipmentsTableTableUpdateCompanionBuilder =
    ShipmentsTableCompanion Function({
      Value<String> id,
      Value<String> shipmentRef,
      Value<String> poId,
      Value<String> poNumber,
      Value<String> supplierId,
      Value<String> facilityId,
      Value<String> destinationFacility,
      Value<String> stage,
      Value<DateTime> dispatchDate,
      Value<DateTime> expectedDeliveryDate,
      Value<DateTime?> actualArrivalDate,
      Value<String> carrierName,
      Value<String> vehicleNumber,
      Value<String> driverName,
      Value<String> driverPhone,
      Value<String?> dockBay,
      Value<String?> proofOfDeliveryRef,
      Value<String?> proofOfDeliveryNote,
      Value<bool> isDelayed,
      Value<String?> delayReason,
      Value<String> materialId,
      Value<int> expectedQuantity,
      Value<int> dispatchedQuantity,
      Value<int> acceptedQuantity,
      Value<int> rejectedQuantity,
      Value<String> unit,
      Value<int> packageCount,
      Value<String> qrIdentifier,
      Value<int> version,
      Value<DateTime> updatedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });

final class $$ShipmentsTableTableReferences
    extends BaseReferences<_$AppDatabase, $ShipmentsTableTable, ShipmentRow> {
  $$ShipmentsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PurchaseOrdersTableTable _poIdTable(_$AppDatabase db) => db
      .purchaseOrdersTable
      .createAlias('shipments_table__po_id__purchase_orders_table__id');

  $$PurchaseOrdersTableTableProcessedTableManager get poId {
    final $_column = $_itemColumn<String>('po_id')!;

    final manager = $$PurchaseOrdersTableTableTableManager(
      $_db,
      $_db.purchaseOrdersTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_poIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SuppliersTableTable _supplierIdTable(_$AppDatabase db) => db
      .suppliersTable
      .createAlias('shipments_table__supplier_id__suppliers_table__id');

  $$SuppliersTableTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<String>('supplier_id')!;

    final manager = $$SuppliersTableTableTableManager(
      $_db,
      $_db.suppliersTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MaterialsTableTable _materialIdTable(_$AppDatabase db) => db
      .materialsTable
      .createAlias('shipments_table__material_id__materials_table__id');

  $$MaterialsTableTableProcessedTableManager get materialId {
    final $_column = $_itemColumn<String>('material_id')!;

    final manager = $$MaterialsTableTableTableManager(
      $_db,
      $_db.materialsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materialIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ShipmentCheckpointsTableTable,
    List<ShipmentCheckpointRow>
  >
  _shipmentCheckpointsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.shipmentCheckpointsTable,
        aliasName:
            'shipments_table__id__shipment_checkpoints_table__shipment_id',
      );

  $$ShipmentCheckpointsTableTableProcessedTableManager
  get shipmentCheckpointsTableRefs {
    final manager = $$ShipmentCheckpointsTableTableTableManager(
      $_db,
      $_db.shipmentCheckpointsTable,
    ).filter((f) => f.shipmentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _shipmentCheckpointsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $VehicleArrivalsTableTable,
    List<VehicleArrivalRow>
  >
  _vehicleArrivalsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.vehicleArrivalsTable,
        aliasName: 'shipments_table__id__vehicle_arrivals_table__shipment_id',
      );

  $$VehicleArrivalsTableTableProcessedTableManager
  get vehicleArrivalsTableRefs {
    final manager = $$VehicleArrivalsTableTableTableManager(
      $_db,
      $_db.vehicleArrivalsTable,
    ).filter((f) => f.shipmentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _vehicleArrivalsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $InspectionRecordsTableTable,
    List<InspectionRecordRow>
  >
  _inspectionRecordsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inspectionRecordsTable,
        aliasName: 'shipments_table__id__inspection_records_table__shipment_id',
      );

  $$InspectionRecordsTableTableProcessedTableManager
  get inspectionRecordsTableRefs {
    final manager = $$InspectionRecordsTableTableTableManager(
      $_db,
      $_db.inspectionRecordsTable,
    ).filter((f) => f.shipmentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inspectionRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $QuarantineRecordsTableTable,
    List<QuarantineRecordRow>
  >
  _quarantineRecordsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.quarantineRecordsTable,
        aliasName: 'shipments_table__id__quarantine_records_table__shipment_id',
      );

  $$QuarantineRecordsTableTableProcessedTableManager
  get quarantineRecordsTableRefs {
    final manager = $$QuarantineRecordsTableTableTableManager(
      $_db,
      $_db.quarantineRecordsTable,
    ).filter((f) => f.shipmentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _quarantineRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ShipmentsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ShipmentsTableTable> {
  $$ShipmentsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shipmentRef => $composableBuilder(
    column: $table.shipmentRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get poNumber => $composableBuilder(
    column: $table.poNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationFacility => $composableBuilder(
    column: $table.destinationFacility,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dispatchDate => $composableBuilder(
    column: $table.dispatchDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expectedDeliveryDate => $composableBuilder(
    column: $table.expectedDeliveryDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualArrivalDate => $composableBuilder(
    column: $table.actualArrivalDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get carrierName => $composableBuilder(
    column: $table.carrierName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vehicleNumber => $composableBuilder(
    column: $table.vehicleNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get driverPhone => $composableBuilder(
    column: $table.driverPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dockBay => $composableBuilder(
    column: $table.dockBay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get proofOfDeliveryRef => $composableBuilder(
    column: $table.proofOfDeliveryRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get proofOfDeliveryNote => $composableBuilder(
    column: $table.proofOfDeliveryNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDelayed => $composableBuilder(
    column: $table.isDelayed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get delayReason => $composableBuilder(
    column: $table.delayReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedQuantity => $composableBuilder(
    column: $table.expectedQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dispatchedQuantity => $composableBuilder(
    column: $table.dispatchedQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get acceptedQuantity => $composableBuilder(
    column: $table.acceptedQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rejectedQuantity => $composableBuilder(
    column: $table.rejectedQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get packageCount => $composableBuilder(
    column: $table.packageCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get qrIdentifier => $composableBuilder(
    column: $table.qrIdentifier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$PurchaseOrdersTableTableFilterComposer get poId {
    final $$PurchaseOrdersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.poId,
      referencedTable: $db.purchaseOrdersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableTableFilterComposer(
            $db: $db,
            $table: $db.purchaseOrdersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableTableFilterComposer get supplierId {
    final $$SuppliersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableFilterComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaterialsTableTableFilterComposer get materialId {
    final $$MaterialsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableFilterComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> shipmentCheckpointsTableRefs(
    Expression<bool> Function($$ShipmentCheckpointsTableTableFilterComposer f)
    f,
  ) {
    final $$ShipmentCheckpointsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shipmentCheckpointsTable,
          getReferencedColumn: (t) => t.shipmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShipmentCheckpointsTableTableFilterComposer(
                $db: $db,
                $table: $db.shipmentCheckpointsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> vehicleArrivalsTableRefs(
    Expression<bool> Function($$VehicleArrivalsTableTableFilterComposer f) f,
  ) {
    final $$VehicleArrivalsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicleArrivalsTable,
      getReferencedColumn: (t) => t.shipmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleArrivalsTableTableFilterComposer(
            $db: $db,
            $table: $db.vehicleArrivalsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> inspectionRecordsTableRefs(
    Expression<bool> Function($$InspectionRecordsTableTableFilterComposer f) f,
  ) {
    final $$InspectionRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.shipmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> quarantineRecordsTableRefs(
    Expression<bool> Function($$QuarantineRecordsTableTableFilterComposer f) f,
  ) {
    final $$QuarantineRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.quarantineRecordsTable,
          getReferencedColumn: (t) => t.shipmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuarantineRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.quarantineRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ShipmentsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ShipmentsTableTable> {
  $$ShipmentsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shipmentRef => $composableBuilder(
    column: $table.shipmentRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get poNumber => $composableBuilder(
    column: $table.poNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationFacility => $composableBuilder(
    column: $table.destinationFacility,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dispatchDate => $composableBuilder(
    column: $table.dispatchDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expectedDeliveryDate => $composableBuilder(
    column: $table.expectedDeliveryDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualArrivalDate => $composableBuilder(
    column: $table.actualArrivalDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get carrierName => $composableBuilder(
    column: $table.carrierName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vehicleNumber => $composableBuilder(
    column: $table.vehicleNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get driverPhone => $composableBuilder(
    column: $table.driverPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dockBay => $composableBuilder(
    column: $table.dockBay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get proofOfDeliveryRef => $composableBuilder(
    column: $table.proofOfDeliveryRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get proofOfDeliveryNote => $composableBuilder(
    column: $table.proofOfDeliveryNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDelayed => $composableBuilder(
    column: $table.isDelayed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get delayReason => $composableBuilder(
    column: $table.delayReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedQuantity => $composableBuilder(
    column: $table.expectedQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dispatchedQuantity => $composableBuilder(
    column: $table.dispatchedQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get acceptedQuantity => $composableBuilder(
    column: $table.acceptedQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rejectedQuantity => $composableBuilder(
    column: $table.rejectedQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get packageCount => $composableBuilder(
    column: $table.packageCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get qrIdentifier => $composableBuilder(
    column: $table.qrIdentifier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$PurchaseOrdersTableTableOrderingComposer get poId {
    final $$PurchaseOrdersTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.poId,
          referencedTable: $db.purchaseOrdersTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchaseOrdersTableTableOrderingComposer(
                $db: $db,
                $table: $db.purchaseOrdersTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SuppliersTableTableOrderingComposer get supplierId {
    final $$SuppliersTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableOrderingComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaterialsTableTableOrderingComposer get materialId {
    final $$MaterialsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableOrderingComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShipmentsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShipmentsTableTable> {
  $$ShipmentsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get shipmentRef => $composableBuilder(
    column: $table.shipmentRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get poNumber =>
      $composableBuilder(column: $table.poNumber, builder: (column) => column);

  GeneratedColumn<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationFacility => $composableBuilder(
    column: $table.destinationFacility,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumn<DateTime> get dispatchDate => $composableBuilder(
    column: $table.dispatchDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expectedDeliveryDate => $composableBuilder(
    column: $table.expectedDeliveryDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get actualArrivalDate => $composableBuilder(
    column: $table.actualArrivalDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get carrierName => $composableBuilder(
    column: $table.carrierName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vehicleNumber => $composableBuilder(
    column: $table.vehicleNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get driverPhone => $composableBuilder(
    column: $table.driverPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dockBay =>
      $composableBuilder(column: $table.dockBay, builder: (column) => column);

  GeneratedColumn<String> get proofOfDeliveryRef => $composableBuilder(
    column: $table.proofOfDeliveryRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get proofOfDeliveryNote => $composableBuilder(
    column: $table.proofOfDeliveryNote,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDelayed =>
      $composableBuilder(column: $table.isDelayed, builder: (column) => column);

  GeneratedColumn<String> get delayReason => $composableBuilder(
    column: $table.delayReason,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expectedQuantity => $composableBuilder(
    column: $table.expectedQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dispatchedQuantity => $composableBuilder(
    column: $table.dispatchedQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get acceptedQuantity => $composableBuilder(
    column: $table.acceptedQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rejectedQuantity => $composableBuilder(
    column: $table.rejectedQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<int> get packageCount => $composableBuilder(
    column: $table.packageCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get qrIdentifier => $composableBuilder(
    column: $table.qrIdentifier,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  $$PurchaseOrdersTableTableAnnotationComposer get poId {
    final $$PurchaseOrdersTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.poId,
          referencedTable: $db.purchaseOrdersTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchaseOrdersTableTableAnnotationComposer(
                $db: $db,
                $table: $db.purchaseOrdersTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SuppliersTableTableAnnotationComposer get supplierId {
    final $$SuppliersTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaterialsTableTableAnnotationComposer get materialId {
    final $$MaterialsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> shipmentCheckpointsTableRefs<T extends Object>(
    Expression<T> Function($$ShipmentCheckpointsTableTableAnnotationComposer a)
    f,
  ) {
    final $$ShipmentCheckpointsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shipmentCheckpointsTable,
          getReferencedColumn: (t) => t.shipmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShipmentCheckpointsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.shipmentCheckpointsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> vehicleArrivalsTableRefs<T extends Object>(
    Expression<T> Function($$VehicleArrivalsTableTableAnnotationComposer a) f,
  ) {
    final $$VehicleArrivalsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.vehicleArrivalsTable,
          getReferencedColumn: (t) => t.shipmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleArrivalsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.vehicleArrivalsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> inspectionRecordsTableRefs<T extends Object>(
    Expression<T> Function($$InspectionRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$InspectionRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.shipmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> quarantineRecordsTableRefs<T extends Object>(
    Expression<T> Function($$QuarantineRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$QuarantineRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.quarantineRecordsTable,
          getReferencedColumn: (t) => t.shipmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuarantineRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.quarantineRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ShipmentsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShipmentsTableTable,
          ShipmentRow,
          $$ShipmentsTableTableFilterComposer,
          $$ShipmentsTableTableOrderingComposer,
          $$ShipmentsTableTableAnnotationComposer,
          $$ShipmentsTableTableCreateCompanionBuilder,
          $$ShipmentsTableTableUpdateCompanionBuilder,
          (ShipmentRow, $$ShipmentsTableTableReferences),
          ShipmentRow,
          PrefetchHooks Function({
            bool poId,
            bool supplierId,
            bool materialId,
            bool shipmentCheckpointsTableRefs,
            bool vehicleArrivalsTableRefs,
            bool inspectionRecordsTableRefs,
            bool quarantineRecordsTableRefs,
          })
        > {
  $$ShipmentsTableTableTableManager(
    _$AppDatabase db,
    $ShipmentsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ShipmentsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$ShipmentsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ShipmentsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> shipmentRef = const Value.absent(),
                Value<String> poId = const Value.absent(),
                Value<String> poNumber = const Value.absent(),
                Value<String> supplierId = const Value.absent(),
                Value<String> facilityId = const Value.absent(),
                Value<String> destinationFacility = const Value.absent(),
                Value<String> stage = const Value.absent(),
                Value<DateTime> dispatchDate = const Value.absent(),
                Value<DateTime> expectedDeliveryDate = const Value.absent(),
                Value<DateTime?> actualArrivalDate = const Value.absent(),
                Value<String> carrierName = const Value.absent(),
                Value<String> vehicleNumber = const Value.absent(),
                Value<String> driverName = const Value.absent(),
                Value<String> driverPhone = const Value.absent(),
                Value<String?> dockBay = const Value.absent(),
                Value<String?> proofOfDeliveryRef = const Value.absent(),
                Value<String?> proofOfDeliveryNote = const Value.absent(),
                Value<bool> isDelayed = const Value.absent(),
                Value<String?> delayReason = const Value.absent(),
                Value<String> materialId = const Value.absent(),
                Value<int> expectedQuantity = const Value.absent(),
                Value<int> dispatchedQuantity = const Value.absent(),
                Value<int> acceptedQuantity = const Value.absent(),
                Value<int> rejectedQuantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<int> packageCount = const Value.absent(),
                Value<String> qrIdentifier = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShipmentsTableCompanion(
                id: id,
                shipmentRef: shipmentRef,
                poId: poId,
                poNumber: poNumber,
                supplierId: supplierId,
                facilityId: facilityId,
                destinationFacility: destinationFacility,
                stage: stage,
                dispatchDate: dispatchDate,
                expectedDeliveryDate: expectedDeliveryDate,
                actualArrivalDate: actualArrivalDate,
                carrierName: carrierName,
                vehicleNumber: vehicleNumber,
                driverName: driverName,
                driverPhone: driverPhone,
                dockBay: dockBay,
                proofOfDeliveryRef: proofOfDeliveryRef,
                proofOfDeliveryNote: proofOfDeliveryNote,
                isDelayed: isDelayed,
                delayReason: delayReason,
                materialId: materialId,
                expectedQuantity: expectedQuantity,
                dispatchedQuantity: dispatchedQuantity,
                acceptedQuantity: acceptedQuantity,
                rejectedQuantity: rejectedQuantity,
                unit: unit,
                packageCount: packageCount,
                qrIdentifier: qrIdentifier,
                version: version,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String shipmentRef,
                required String poId,
                required String poNumber,
                required String supplierId,
                required String facilityId,
                required String destinationFacility,
                Value<String> stage = const Value.absent(),
                required DateTime dispatchDate,
                required DateTime expectedDeliveryDate,
                Value<DateTime?> actualArrivalDate = const Value.absent(),
                required String carrierName,
                required String vehicleNumber,
                required String driverName,
                required String driverPhone,
                Value<String?> dockBay = const Value.absent(),
                Value<String?> proofOfDeliveryRef = const Value.absent(),
                Value<String?> proofOfDeliveryNote = const Value.absent(),
                Value<bool> isDelayed = const Value.absent(),
                Value<String?> delayReason = const Value.absent(),
                required String materialId,
                required int expectedQuantity,
                required int dispatchedQuantity,
                Value<int> acceptedQuantity = const Value.absent(),
                Value<int> rejectedQuantity = const Value.absent(),
                required String unit,
                required int packageCount,
                required String qrIdentifier,
                Value<int> version = const Value.absent(),
                required DateTime updatedAt,
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShipmentsTableCompanion.insert(
                id: id,
                shipmentRef: shipmentRef,
                poId: poId,
                poNumber: poNumber,
                supplierId: supplierId,
                facilityId: facilityId,
                destinationFacility: destinationFacility,
                stage: stage,
                dispatchDate: dispatchDate,
                expectedDeliveryDate: expectedDeliveryDate,
                actualArrivalDate: actualArrivalDate,
                carrierName: carrierName,
                vehicleNumber: vehicleNumber,
                driverName: driverName,
                driverPhone: driverPhone,
                dockBay: dockBay,
                proofOfDeliveryRef: proofOfDeliveryRef,
                proofOfDeliveryNote: proofOfDeliveryNote,
                isDelayed: isDelayed,
                delayReason: delayReason,
                materialId: materialId,
                expectedQuantity: expectedQuantity,
                dispatchedQuantity: dispatchedQuantity,
                acceptedQuantity: acceptedQuantity,
                rejectedQuantity: rejectedQuantity,
                unit: unit,
                packageCount: packageCount,
                qrIdentifier: qrIdentifier,
                version: version,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$ShipmentsTableTable, ShipmentRow>(table),
                          $$ShipmentsTableTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            poId = false,
            supplierId = false,
            materialId = false,
            shipmentCheckpointsTableRefs = false,
            vehicleArrivalsTableRefs = false,
            inspectionRecordsTableRefs = false,
            quarantineRecordsTableRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (shipmentCheckpointsTableRefs) db.shipmentCheckpointsTable,
                if (vehicleArrivalsTableRefs) db.vehicleArrivalsTable,
                if (inspectionRecordsTableRefs) db.inspectionRecordsTable,
                if (quarantineRecordsTableRefs) db.quarantineRecordsTable,
              ],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (poId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.poId,
                            referencedTable: $$ShipmentsTableTableReferences
                                ._poIdTable(db),
                            referencedColumn:
                                $$ShipmentsTableTableReferences
                                    ._poIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (supplierId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierId,
                            referencedTable: $$ShipmentsTableTableReferences
                                ._supplierIdTable(db),
                            referencedColumn:
                                $$ShipmentsTableTableReferences
                                    ._supplierIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (materialId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.materialId,
                            referencedTable: $$ShipmentsTableTableReferences
                                ._materialIdTable(db),
                            referencedColumn:
                                $$ShipmentsTableTableReferences
                                    ._materialIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (shipmentCheckpointsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      ShipmentRow,
                      $ShipmentsTableTable,
                      ShipmentCheckpointRow,
                      $ShipmentCheckpointsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$ShipmentsTableTableReferences
                          ._shipmentCheckpointsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$ShipmentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).shipmentCheckpointsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'shipment_id',
                      typedResults: items,
                    ),
                  if (vehicleArrivalsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      ShipmentRow,
                      $ShipmentsTableTable,
                      VehicleArrivalRow,
                      $VehicleArrivalsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$ShipmentsTableTableReferences
                          ._vehicleArrivalsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$ShipmentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).vehicleArrivalsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'shipment_id',
                      typedResults: items,
                    ),
                  if (inspectionRecordsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      ShipmentRow,
                      $ShipmentsTableTable,
                      InspectionRecordRow,
                      $InspectionRecordsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$ShipmentsTableTableReferences
                          ._inspectionRecordsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$ShipmentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectionRecordsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'shipment_id',
                      typedResults: items,
                    ),
                  if (quarantineRecordsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      ShipmentRow,
                      $ShipmentsTableTable,
                      QuarantineRecordRow,
                      $QuarantineRecordsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$ShipmentsTableTableReferences
                          ._quarantineRecordsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$ShipmentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).quarantineRecordsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'shipment_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ShipmentsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShipmentsTableTable,
      ShipmentRow,
      $$ShipmentsTableTableFilterComposer,
      $$ShipmentsTableTableOrderingComposer,
      $$ShipmentsTableTableAnnotationComposer,
      $$ShipmentsTableTableCreateCompanionBuilder,
      $$ShipmentsTableTableUpdateCompanionBuilder,
      (ShipmentRow, $$ShipmentsTableTableReferences),
      ShipmentRow,
      PrefetchHooks Function({
        bool poId,
        bool supplierId,
        bool materialId,
        bool shipmentCheckpointsTableRefs,
        bool vehicleArrivalsTableRefs,
        bool inspectionRecordsTableRefs,
        bool quarantineRecordsTableRefs,
      })
    >;
typedef $$ShipmentCheckpointsTableTableCreateCompanionBuilder =
    ShipmentCheckpointsTableCompanion Function({
      required String eventId,
      required String shipmentId,
      required String supplierId,
      required String stage,
      required DateTime occurredAt,
      required String actorName,
      required String note,
      Value<bool> isDelayEvent,
      Value<int> rowid,
    });
typedef $$ShipmentCheckpointsTableTableUpdateCompanionBuilder =
    ShipmentCheckpointsTableCompanion Function({
      Value<String> eventId,
      Value<String> shipmentId,
      Value<String> supplierId,
      Value<String> stage,
      Value<DateTime> occurredAt,
      Value<String> actorName,
      Value<String> note,
      Value<bool> isDelayEvent,
      Value<int> rowid,
    });

final class $$ShipmentCheckpointsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ShipmentCheckpointsTableTable,
          ShipmentCheckpointRow
        > {
  $$ShipmentCheckpointsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ShipmentsTableTable _shipmentIdTable(_$AppDatabase db) =>
      db.shipmentsTable.createAlias(
        'shipment_checkpoints_table__shipment_id__shipments_table__id',
      );

  $$ShipmentsTableTableProcessedTableManager get shipmentId {
    final $_column = $_itemColumn<String>('shipment_id')!;

    final manager = $$ShipmentsTableTableTableManager(
      $_db,
      $_db.shipmentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_shipmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SuppliersTableTable _supplierIdTable(_$AppDatabase db) =>
      db.suppliersTable.createAlias(
        'shipment_checkpoints_table__supplier_id__suppliers_table__id',
      );

  $$SuppliersTableTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<String>('supplier_id')!;

    final manager = $$SuppliersTableTableTableManager(
      $_db,
      $_db.suppliersTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ShipmentCheckpointsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ShipmentCheckpointsTableTable> {
  $$ShipmentCheckpointsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorName => $composableBuilder(
    column: $table.actorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDelayEvent => $composableBuilder(
    column: $table.isDelayEvent,
    builder: (column) => ColumnFilters(column),
  );

  $$ShipmentsTableTableFilterComposer get shipmentId {
    final $$ShipmentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shipmentId,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableFilterComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableTableFilterComposer get supplierId {
    final $$SuppliersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableFilterComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShipmentCheckpointsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ShipmentCheckpointsTableTable> {
  $$ShipmentCheckpointsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorName => $composableBuilder(
    column: $table.actorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDelayEvent => $composableBuilder(
    column: $table.isDelayEvent,
    builder: (column) => ColumnOrderings(column),
  );

  $$ShipmentsTableTableOrderingComposer get shipmentId {
    final $$ShipmentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shipmentId,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableTableOrderingComposer get supplierId {
    final $$SuppliersTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableOrderingComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShipmentCheckpointsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShipmentCheckpointsTableTable> {
  $$ShipmentCheckpointsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<String> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actorName =>
      $composableBuilder(column: $table.actorName, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get isDelayEvent => $composableBuilder(
    column: $table.isDelayEvent,
    builder: (column) => column,
  );

  $$ShipmentsTableTableAnnotationComposer get shipmentId {
    final $$ShipmentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shipmentId,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableTableAnnotationComposer get supplierId {
    final $$SuppliersTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShipmentCheckpointsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShipmentCheckpointsTableTable,
          ShipmentCheckpointRow,
          $$ShipmentCheckpointsTableTableFilterComposer,
          $$ShipmentCheckpointsTableTableOrderingComposer,
          $$ShipmentCheckpointsTableTableAnnotationComposer,
          $$ShipmentCheckpointsTableTableCreateCompanionBuilder,
          $$ShipmentCheckpointsTableTableUpdateCompanionBuilder,
          (ShipmentCheckpointRow, $$ShipmentCheckpointsTableTableReferences),
          ShipmentCheckpointRow,
          PrefetchHooks Function({bool shipmentId, bool supplierId})
        > {
  $$ShipmentCheckpointsTableTableTableManager(
    _$AppDatabase db,
    $ShipmentCheckpointsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ShipmentCheckpointsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$ShipmentCheckpointsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$ShipmentCheckpointsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> eventId = const Value.absent(),
                Value<String> shipmentId = const Value.absent(),
                Value<String> supplierId = const Value.absent(),
                Value<String> stage = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<String> actorName = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<bool> isDelayEvent = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShipmentCheckpointsTableCompanion(
                eventId: eventId,
                shipmentId: shipmentId,
                supplierId: supplierId,
                stage: stage,
                occurredAt: occurredAt,
                actorName: actorName,
                note: note,
                isDelayEvent: isDelayEvent,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String eventId,
                required String shipmentId,
                required String supplierId,
                required String stage,
                required DateTime occurredAt,
                required String actorName,
                required String note,
                Value<bool> isDelayEvent = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShipmentCheckpointsTableCompanion.insert(
                eventId: eventId,
                shipmentId: shipmentId,
                supplierId: supplierId,
                stage: stage,
                occurredAt: occurredAt,
                actorName: actorName,
                note: note,
                isDelayEvent: isDelayEvent,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<
                            $ShipmentCheckpointsTableTable,
                            ShipmentCheckpointRow
                          >(table),
                          $$ShipmentCheckpointsTableTableReferences(
                            db,
                            table,
                            e,
                          ),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({shipmentId = false, supplierId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (shipmentId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.shipmentId,
                            referencedTable:
                                $$ShipmentCheckpointsTableTableReferences
                                    ._shipmentIdTable(db),
                            referencedColumn:
                                $$ShipmentCheckpointsTableTableReferences
                                    ._shipmentIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (supplierId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierId,
                            referencedTable:
                                $$ShipmentCheckpointsTableTableReferences
                                    ._supplierIdTable(db),
                            referencedColumn:
                                $$ShipmentCheckpointsTableTableReferences
                                    ._supplierIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ShipmentCheckpointsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShipmentCheckpointsTableTable,
      ShipmentCheckpointRow,
      $$ShipmentCheckpointsTableTableFilterComposer,
      $$ShipmentCheckpointsTableTableOrderingComposer,
      $$ShipmentCheckpointsTableTableAnnotationComposer,
      $$ShipmentCheckpointsTableTableCreateCompanionBuilder,
      $$ShipmentCheckpointsTableTableUpdateCompanionBuilder,
      (ShipmentCheckpointRow, $$ShipmentCheckpointsTableTableReferences),
      ShipmentCheckpointRow,
      PrefetchHooks Function({bool shipmentId, bool supplierId})
    >;
typedef $$VehicleArrivalsTableTableCreateCompanionBuilder =
    VehicleArrivalsTableCompanion Function({
      required String id,
      required String shipmentId,
      required String poId,
      required String supplierId,
      required String facilityId,
      required String vehicleNumber,
      required String driverName,
      required String driverPhone,
      required String dockBay,
      required DateTime gateInAt,
      Value<DateTime?> verificationStartedAt,
      Value<DateTime?> verificationCompletedAt,
      Value<DateTime?> gateExitAt,
      Value<int?> turnaroundMinutes,
      required String podRef,
      Value<String> notes,
      required String recordedBy,
      Value<int> version,
      required DateTime updatedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });
typedef $$VehicleArrivalsTableTableUpdateCompanionBuilder =
    VehicleArrivalsTableCompanion Function({
      Value<String> id,
      Value<String> shipmentId,
      Value<String> poId,
      Value<String> supplierId,
      Value<String> facilityId,
      Value<String> vehicleNumber,
      Value<String> driverName,
      Value<String> driverPhone,
      Value<String> dockBay,
      Value<DateTime> gateInAt,
      Value<DateTime?> verificationStartedAt,
      Value<DateTime?> verificationCompletedAt,
      Value<DateTime?> gateExitAt,
      Value<int?> turnaroundMinutes,
      Value<String> podRef,
      Value<String> notes,
      Value<String> recordedBy,
      Value<int> version,
      Value<DateTime> updatedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });

final class $$VehicleArrivalsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $VehicleArrivalsTableTable,
          VehicleArrivalRow
        > {
  $$VehicleArrivalsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ShipmentsTableTable _shipmentIdTable(_$AppDatabase db) => db
      .shipmentsTable
      .createAlias('vehicle_arrivals_table__shipment_id__shipments_table__id');

  $$ShipmentsTableTableProcessedTableManager get shipmentId {
    final $_column = $_itemColumn<String>('shipment_id')!;

    final manager = $$ShipmentsTableTableTableManager(
      $_db,
      $_db.shipmentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_shipmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PurchaseOrdersTableTable _poIdTable(_$AppDatabase db) => db
      .purchaseOrdersTable
      .createAlias('vehicle_arrivals_table__po_id__purchase_orders_table__id');

  $$PurchaseOrdersTableTableProcessedTableManager get poId {
    final $_column = $_itemColumn<String>('po_id')!;

    final manager = $$PurchaseOrdersTableTableTableManager(
      $_db,
      $_db.purchaseOrdersTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_poIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SuppliersTableTable _supplierIdTable(_$AppDatabase db) => db
      .suppliersTable
      .createAlias('vehicle_arrivals_table__supplier_id__suppliers_table__id');

  $$SuppliersTableTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<String>('supplier_id')!;

    final manager = $$SuppliersTableTableTableManager(
      $_db,
      $_db.suppliersTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VehicleArrivalsTableTableFilterComposer
    extends Composer<_$AppDatabase, $VehicleArrivalsTableTable> {
  $$VehicleArrivalsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vehicleNumber => $composableBuilder(
    column: $table.vehicleNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get driverPhone => $composableBuilder(
    column: $table.driverPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dockBay => $composableBuilder(
    column: $table.dockBay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get gateInAt => $composableBuilder(
    column: $table.gateInAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get verificationStartedAt => $composableBuilder(
    column: $table.verificationStartedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get verificationCompletedAt => $composableBuilder(
    column: $table.verificationCompletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get gateExitAt => $composableBuilder(
    column: $table.gateExitAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get turnaroundMinutes => $composableBuilder(
    column: $table.turnaroundMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get podRef => $composableBuilder(
    column: $table.podRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$ShipmentsTableTableFilterComposer get shipmentId {
    final $$ShipmentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shipmentId,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableFilterComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchaseOrdersTableTableFilterComposer get poId {
    final $$PurchaseOrdersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.poId,
      referencedTable: $db.purchaseOrdersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableTableFilterComposer(
            $db: $db,
            $table: $db.purchaseOrdersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableTableFilterComposer get supplierId {
    final $$SuppliersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableFilterComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleArrivalsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $VehicleArrivalsTableTable> {
  $$VehicleArrivalsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vehicleNumber => $composableBuilder(
    column: $table.vehicleNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get driverPhone => $composableBuilder(
    column: $table.driverPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dockBay => $composableBuilder(
    column: $table.dockBay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get gateInAt => $composableBuilder(
    column: $table.gateInAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get verificationStartedAt => $composableBuilder(
    column: $table.verificationStartedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get verificationCompletedAt => $composableBuilder(
    column: $table.verificationCompletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get gateExitAt => $composableBuilder(
    column: $table.gateExitAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get turnaroundMinutes => $composableBuilder(
    column: $table.turnaroundMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get podRef => $composableBuilder(
    column: $table.podRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$ShipmentsTableTableOrderingComposer get shipmentId {
    final $$ShipmentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shipmentId,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchaseOrdersTableTableOrderingComposer get poId {
    final $$PurchaseOrdersTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.poId,
          referencedTable: $db.purchaseOrdersTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchaseOrdersTableTableOrderingComposer(
                $db: $db,
                $table: $db.purchaseOrdersTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SuppliersTableTableOrderingComposer get supplierId {
    final $$SuppliersTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableOrderingComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleArrivalsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehicleArrivalsTableTable> {
  $$VehicleArrivalsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vehicleNumber => $composableBuilder(
    column: $table.vehicleNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get driverPhone => $composableBuilder(
    column: $table.driverPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dockBay =>
      $composableBuilder(column: $table.dockBay, builder: (column) => column);

  GeneratedColumn<DateTime> get gateInAt =>
      $composableBuilder(column: $table.gateInAt, builder: (column) => column);

  GeneratedColumn<DateTime> get verificationStartedAt => $composableBuilder(
    column: $table.verificationStartedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get verificationCompletedAt => $composableBuilder(
    column: $table.verificationCompletedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get gateExitAt => $composableBuilder(
    column: $table.gateExitAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get turnaroundMinutes => $composableBuilder(
    column: $table.turnaroundMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get podRef =>
      $composableBuilder(column: $table.podRef, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get recordedBy => $composableBuilder(
    column: $table.recordedBy,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  $$ShipmentsTableTableAnnotationComposer get shipmentId {
    final $$ShipmentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shipmentId,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchaseOrdersTableTableAnnotationComposer get poId {
    final $$PurchaseOrdersTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.poId,
          referencedTable: $db.purchaseOrdersTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchaseOrdersTableTableAnnotationComposer(
                $db: $db,
                $table: $db.purchaseOrdersTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SuppliersTableTableAnnotationComposer get supplierId {
    final $$SuppliersTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleArrivalsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehicleArrivalsTableTable,
          VehicleArrivalRow,
          $$VehicleArrivalsTableTableFilterComposer,
          $$VehicleArrivalsTableTableOrderingComposer,
          $$VehicleArrivalsTableTableAnnotationComposer,
          $$VehicleArrivalsTableTableCreateCompanionBuilder,
          $$VehicleArrivalsTableTableUpdateCompanionBuilder,
          (VehicleArrivalRow, $$VehicleArrivalsTableTableReferences),
          VehicleArrivalRow,
          PrefetchHooks Function({bool shipmentId, bool poId, bool supplierId})
        > {
  $$VehicleArrivalsTableTableTableManager(
    _$AppDatabase db,
    $VehicleArrivalsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$VehicleArrivalsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$VehicleArrivalsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$VehicleArrivalsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> shipmentId = const Value.absent(),
                Value<String> poId = const Value.absent(),
                Value<String> supplierId = const Value.absent(),
                Value<String> facilityId = const Value.absent(),
                Value<String> vehicleNumber = const Value.absent(),
                Value<String> driverName = const Value.absent(),
                Value<String> driverPhone = const Value.absent(),
                Value<String> dockBay = const Value.absent(),
                Value<DateTime> gateInAt = const Value.absent(),
                Value<DateTime?> verificationStartedAt = const Value.absent(),
                Value<DateTime?> verificationCompletedAt = const Value.absent(),
                Value<DateTime?> gateExitAt = const Value.absent(),
                Value<int?> turnaroundMinutes = const Value.absent(),
                Value<String> podRef = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> recordedBy = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleArrivalsTableCompanion(
                id: id,
                shipmentId: shipmentId,
                poId: poId,
                supplierId: supplierId,
                facilityId: facilityId,
                vehicleNumber: vehicleNumber,
                driverName: driverName,
                driverPhone: driverPhone,
                dockBay: dockBay,
                gateInAt: gateInAt,
                verificationStartedAt: verificationStartedAt,
                verificationCompletedAt: verificationCompletedAt,
                gateExitAt: gateExitAt,
                turnaroundMinutes: turnaroundMinutes,
                podRef: podRef,
                notes: notes,
                recordedBy: recordedBy,
                version: version,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String shipmentId,
                required String poId,
                required String supplierId,
                required String facilityId,
                required String vehicleNumber,
                required String driverName,
                required String driverPhone,
                required String dockBay,
                required DateTime gateInAt,
                Value<DateTime?> verificationStartedAt = const Value.absent(),
                Value<DateTime?> verificationCompletedAt = const Value.absent(),
                Value<DateTime?> gateExitAt = const Value.absent(),
                Value<int?> turnaroundMinutes = const Value.absent(),
                required String podRef,
                Value<String> notes = const Value.absent(),
                required String recordedBy,
                Value<int> version = const Value.absent(),
                required DateTime updatedAt,
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleArrivalsTableCompanion.insert(
                id: id,
                shipmentId: shipmentId,
                poId: poId,
                supplierId: supplierId,
                facilityId: facilityId,
                vehicleNumber: vehicleNumber,
                driverName: driverName,
                driverPhone: driverPhone,
                dockBay: dockBay,
                gateInAt: gateInAt,
                verificationStartedAt: verificationStartedAt,
                verificationCompletedAt: verificationCompletedAt,
                gateExitAt: gateExitAt,
                turnaroundMinutes: turnaroundMinutes,
                podRef: podRef,
                notes: notes,
                recordedBy: recordedBy,
                version: version,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<
                            $VehicleArrivalsTableTable,
                            VehicleArrivalRow
                          >(table),
                          $$VehicleArrivalsTableTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            shipmentId = false,
            poId = false,
            supplierId = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (shipmentId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.shipmentId,
                            referencedTable:
                                $$VehicleArrivalsTableTableReferences
                                    ._shipmentIdTable(db),
                            referencedColumn:
                                $$VehicleArrivalsTableTableReferences
                                    ._shipmentIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (poId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.poId,
                            referencedTable:
                                $$VehicleArrivalsTableTableReferences
                                    ._poIdTable(db),
                            referencedColumn:
                                $$VehicleArrivalsTableTableReferences
                                    ._poIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (supplierId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierId,
                            referencedTable:
                                $$VehicleArrivalsTableTableReferences
                                    ._supplierIdTable(db),
                            referencedColumn:
                                $$VehicleArrivalsTableTableReferences
                                    ._supplierIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VehicleArrivalsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehicleArrivalsTableTable,
      VehicleArrivalRow,
      $$VehicleArrivalsTableTableFilterComposer,
      $$VehicleArrivalsTableTableOrderingComposer,
      $$VehicleArrivalsTableTableAnnotationComposer,
      $$VehicleArrivalsTableTableCreateCompanionBuilder,
      $$VehicleArrivalsTableTableUpdateCompanionBuilder,
      (VehicleArrivalRow, $$VehicleArrivalsTableTableReferences),
      VehicleArrivalRow,
      PrefetchHooks Function({bool shipmentId, bool poId, bool supplierId})
    >;
typedef $$ScanHistoryTableTableCreateCompanionBuilder =
    ScanHistoryTableCompanion Function({
      required String id,
      required String eventId,
      required String rawValue,
      required String format,
      required String source,
      required String outcome,
      Value<String?> matchedEntityType,
      Value<String?> matchedEntityId,
      Value<String?> matchedEntityRef,
      required String actorUid,
      required String actorName,
      required String facilityId,
      Value<String?> supplierId,
      required DateTime scannedAt,
      Value<String> notes,
      Value<int> rowid,
    });
typedef $$ScanHistoryTableTableUpdateCompanionBuilder =
    ScanHistoryTableCompanion Function({
      Value<String> id,
      Value<String> eventId,
      Value<String> rawValue,
      Value<String> format,
      Value<String> source,
      Value<String> outcome,
      Value<String?> matchedEntityType,
      Value<String?> matchedEntityId,
      Value<String?> matchedEntityRef,
      Value<String> actorUid,
      Value<String> actorName,
      Value<String> facilityId,
      Value<String?> supplierId,
      Value<DateTime> scannedAt,
      Value<String> notes,
      Value<int> rowid,
    });

class $$ScanHistoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $ScanHistoryTableTable> {
  $$ScanHistoryTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawValue => $composableBuilder(
    column: $table.rawValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get format => $composableBuilder(
    column: $table.format,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get matchedEntityType => $composableBuilder(
    column: $table.matchedEntityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get matchedEntityId => $composableBuilder(
    column: $table.matchedEntityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get matchedEntityRef => $composableBuilder(
    column: $table.matchedEntityRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorUid => $composableBuilder(
    column: $table.actorUid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorName => $composableBuilder(
    column: $table.actorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supplierId => $composableBuilder(
    column: $table.supplierId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scannedAt => $composableBuilder(
    column: $table.scannedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ScanHistoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ScanHistoryTableTable> {
  $$ScanHistoryTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawValue => $composableBuilder(
    column: $table.rawValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get format => $composableBuilder(
    column: $table.format,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get matchedEntityType => $composableBuilder(
    column: $table.matchedEntityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get matchedEntityId => $composableBuilder(
    column: $table.matchedEntityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get matchedEntityRef => $composableBuilder(
    column: $table.matchedEntityRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorUid => $composableBuilder(
    column: $table.actorUid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorName => $composableBuilder(
    column: $table.actorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supplierId => $composableBuilder(
    column: $table.supplierId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scannedAt => $composableBuilder(
    column: $table.scannedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ScanHistoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScanHistoryTableTable> {
  $$ScanHistoryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<String> get rawValue =>
      $composableBuilder(column: $table.rawValue, builder: (column) => column);

  GeneratedColumn<String> get format =>
      $composableBuilder(column: $table.format, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  GeneratedColumn<String> get matchedEntityType => $composableBuilder(
    column: $table.matchedEntityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get matchedEntityId => $composableBuilder(
    column: $table.matchedEntityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get matchedEntityRef => $composableBuilder(
    column: $table.matchedEntityRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actorUid =>
      $composableBuilder(column: $table.actorUid, builder: (column) => column);

  GeneratedColumn<String> get actorName =>
      $composableBuilder(column: $table.actorName, builder: (column) => column);

  GeneratedColumn<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get supplierId => $composableBuilder(
    column: $table.supplierId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get scannedAt =>
      $composableBuilder(column: $table.scannedAt, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$ScanHistoryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScanHistoryTableTable,
          ScanHistoryRow,
          $$ScanHistoryTableTableFilterComposer,
          $$ScanHistoryTableTableOrderingComposer,
          $$ScanHistoryTableTableAnnotationComposer,
          $$ScanHistoryTableTableCreateCompanionBuilder,
          $$ScanHistoryTableTableUpdateCompanionBuilder,
          (
            ScanHistoryRow,
            BaseReferences<
              _$AppDatabase,
              $ScanHistoryTableTable,
              ScanHistoryRow
            >,
          ),
          ScanHistoryRow,
          PrefetchHooks Function()
        > {
  $$ScanHistoryTableTableTableManager(
    _$AppDatabase db,
    $ScanHistoryTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$ScanHistoryTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ScanHistoryTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$ScanHistoryTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> eventId = const Value.absent(),
                Value<String> rawValue = const Value.absent(),
                Value<String> format = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> outcome = const Value.absent(),
                Value<String?> matchedEntityType = const Value.absent(),
                Value<String?> matchedEntityId = const Value.absent(),
                Value<String?> matchedEntityRef = const Value.absent(),
                Value<String> actorUid = const Value.absent(),
                Value<String> actorName = const Value.absent(),
                Value<String> facilityId = const Value.absent(),
                Value<String?> supplierId = const Value.absent(),
                Value<DateTime> scannedAt = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScanHistoryTableCompanion(
                id: id,
                eventId: eventId,
                rawValue: rawValue,
                format: format,
                source: source,
                outcome: outcome,
                matchedEntityType: matchedEntityType,
                matchedEntityId: matchedEntityId,
                matchedEntityRef: matchedEntityRef,
                actorUid: actorUid,
                actorName: actorName,
                facilityId: facilityId,
                supplierId: supplierId,
                scannedAt: scannedAt,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String eventId,
                required String rawValue,
                required String format,
                required String source,
                required String outcome,
                Value<String?> matchedEntityType = const Value.absent(),
                Value<String?> matchedEntityId = const Value.absent(),
                Value<String?> matchedEntityRef = const Value.absent(),
                required String actorUid,
                required String actorName,
                required String facilityId,
                Value<String?> supplierId = const Value.absent(),
                required DateTime scannedAt,
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScanHistoryTableCompanion.insert(
                id: id,
                eventId: eventId,
                rawValue: rawValue,
                format: format,
                source: source,
                outcome: outcome,
                matchedEntityType: matchedEntityType,
                matchedEntityId: matchedEntityId,
                matchedEntityRef: matchedEntityRef,
                actorUid: actorUid,
                actorName: actorName,
                facilityId: facilityId,
                supplierId: supplierId,
                scannedAt: scannedAt,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$ScanHistoryTableTable, ScanHistoryRow>(
                            table,
                          ),
                          BaseReferences<
                            _$AppDatabase,
                            $ScanHistoryTableTable,
                            ScanHistoryRow
                          >(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ScanHistoryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScanHistoryTableTable,
      ScanHistoryRow,
      $$ScanHistoryTableTableFilterComposer,
      $$ScanHistoryTableTableOrderingComposer,
      $$ScanHistoryTableTableAnnotationComposer,
      $$ScanHistoryTableTableCreateCompanionBuilder,
      $$ScanHistoryTableTableUpdateCompanionBuilder,
      (
        ScanHistoryRow,
        BaseReferences<_$AppDatabase, $ScanHistoryTableTable, ScanHistoryRow>,
      ),
      ScanHistoryRow,
      PrefetchHooks Function()
    >;
typedef $$InspectionRecordsTableTableCreateCompanionBuilder =
    InspectionRecordsTableCompanion Function({
      required String id,
      required String inspectionRef,
      required String shipmentId,
      required String shipmentRef,
      required String materialId,
      required String supplierId,
      required String facilityId,
      required String packingInstructionId,
      required String packingSnapshotJson,
      required int expectedQuantity,
      required int receivedQuantity,
      required int acceptedQuantity,
      required int rejectedQuantity,
      Value<String> packagingCondition,
      Value<bool> physicalDamageObserved,
      Value<bool> specificationCompliant,
      Value<bool> packingStandardCompliant,
      Value<String> packingAbnormalities,
      Value<String> decision,
      Value<String> rejectionReason,
      required String inspectorName,
      required String checklistJson,
      required DateTime createdAt,
      Value<DateTime?> inspectedAt,
      Value<int> version,
      Value<String> syncStatus,
      Value<int> rowid,
    });
typedef $$InspectionRecordsTableTableUpdateCompanionBuilder =
    InspectionRecordsTableCompanion Function({
      Value<String> id,
      Value<String> inspectionRef,
      Value<String> shipmentId,
      Value<String> shipmentRef,
      Value<String> materialId,
      Value<String> supplierId,
      Value<String> facilityId,
      Value<String> packingInstructionId,
      Value<String> packingSnapshotJson,
      Value<int> expectedQuantity,
      Value<int> receivedQuantity,
      Value<int> acceptedQuantity,
      Value<int> rejectedQuantity,
      Value<String> packagingCondition,
      Value<bool> physicalDamageObserved,
      Value<bool> specificationCompliant,
      Value<bool> packingStandardCompliant,
      Value<String> packingAbnormalities,
      Value<String> decision,
      Value<String> rejectionReason,
      Value<String> inspectorName,
      Value<String> checklistJson,
      Value<DateTime> createdAt,
      Value<DateTime?> inspectedAt,
      Value<int> version,
      Value<String> syncStatus,
      Value<int> rowid,
    });

final class $$InspectionRecordsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InspectionRecordsTableTable,
          InspectionRecordRow
        > {
  $$InspectionRecordsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ShipmentsTableTable _shipmentIdTable(_$AppDatabase db) =>
      db.shipmentsTable.createAlias(
        'inspection_records_table__shipment_id__shipments_table__id',
      );

  $$ShipmentsTableTableProcessedTableManager get shipmentId {
    final $_column = $_itemColumn<String>('shipment_id')!;

    final manager = $$ShipmentsTableTableTableManager(
      $_db,
      $_db.shipmentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_shipmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MaterialsTableTable _materialIdTable(_$AppDatabase db) =>
      db.materialsTable.createAlias(
        'inspection_records_table__material_id__materials_table__id',
      );

  $$MaterialsTableTableProcessedTableManager get materialId {
    final $_column = $_itemColumn<String>('material_id')!;

    final manager = $$MaterialsTableTableTableManager(
      $_db,
      $_db.materialsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materialIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SuppliersTableTable _supplierIdTable(_$AppDatabase db) =>
      db.suppliersTable.createAlias(
        'inspection_records_table__supplier_id__suppliers_table__id',
      );

  $$SuppliersTableTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<String>('supplier_id')!;

    final manager = $$SuppliersTableTableTableManager(
      $_db,
      $_db.suppliersTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PackingInstructionsTableTable _packingInstructionIdTable(
    _$AppDatabase db,
  ) => db.packingInstructionsTable.createAlias(
    'inspection_records_table__packing_instruction_id__packing_instructions_table__id',
  );

  $$PackingInstructionsTableTableProcessedTableManager
  get packingInstructionId {
    final $_column = $_itemColumn<String>('packing_instruction_id')!;

    final manager = $$PackingInstructionsTableTableTableManager(
      $_db,
      $_db.packingInstructionsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _packingInstructionIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $InspectionEvidenceTableTable,
    List<InspectionEvidenceRow>
  >
  _inspectionEvidenceTableRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.inspectionEvidenceTable,
    aliasName:
        'inspection_records_table__id__inspection_evidence_table__inspection_id',
  );

  $$InspectionEvidenceTableTableProcessedTableManager
  get inspectionEvidenceTableRefs {
    final manager = $$InspectionEvidenceTableTableTableManager(
      $_db,
      $_db.inspectionEvidenceTable,
    ).filter((f) => f.inspectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inspectionEvidenceTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $QuarantineRecordsTableTable,
    List<QuarantineRecordRow>
  >
  _quarantineRecordsTableRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.quarantineRecordsTable,
    aliasName:
        'inspection_records_table__id__quarantine_records_table__inspection_id',
  );

  $$QuarantineRecordsTableTableProcessedTableManager
  get quarantineRecordsTableRefs {
    final manager = $$QuarantineRecordsTableTableTableManager(
      $_db,
      $_db.quarantineRecordsTable,
    ).filter((f) => f.inspectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _quarantineRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$InspectionRecordsTableTableFilterComposer
    extends Composer<_$AppDatabase, $InspectionRecordsTableTable> {
  $$InspectionRecordsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inspectionRef => $composableBuilder(
    column: $table.inspectionRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shipmentRef => $composableBuilder(
    column: $table.shipmentRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packingSnapshotJson => $composableBuilder(
    column: $table.packingSnapshotJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedQuantity => $composableBuilder(
    column: $table.expectedQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get receivedQuantity => $composableBuilder(
    column: $table.receivedQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get acceptedQuantity => $composableBuilder(
    column: $table.acceptedQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rejectedQuantity => $composableBuilder(
    column: $table.rejectedQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packagingCondition => $composableBuilder(
    column: $table.packagingCondition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get physicalDamageObserved => $composableBuilder(
    column: $table.physicalDamageObserved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get specificationCompliant => $composableBuilder(
    column: $table.specificationCompliant,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get packingStandardCompliant => $composableBuilder(
    column: $table.packingStandardCompliant,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packingAbnormalities => $composableBuilder(
    column: $table.packingAbnormalities,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get decision => $composableBuilder(
    column: $table.decision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rejectionReason => $composableBuilder(
    column: $table.rejectionReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inspectorName => $composableBuilder(
    column: $table.inspectorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checklistJson => $composableBuilder(
    column: $table.checklistJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get inspectedAt => $composableBuilder(
    column: $table.inspectedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$ShipmentsTableTableFilterComposer get shipmentId {
    final $$ShipmentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shipmentId,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableFilterComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaterialsTableTableFilterComposer get materialId {
    final $$MaterialsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableFilterComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableTableFilterComposer get supplierId {
    final $$SuppliersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableFilterComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PackingInstructionsTableTableFilterComposer get packingInstructionId {
    final $$PackingInstructionsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.packingInstructionId,
          referencedTable: $db.packingInstructionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingInstructionsTableTableFilterComposer(
                $db: $db,
                $table: $db.packingInstructionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<bool> inspectionEvidenceTableRefs(
    Expression<bool> Function($$InspectionEvidenceTableTableFilterComposer f) f,
  ) {
    final $$InspectionEvidenceTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inspectionEvidenceTable,
          getReferencedColumn: (t) => t.inspectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionEvidenceTableTableFilterComposer(
                $db: $db,
                $table: $db.inspectionEvidenceTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> quarantineRecordsTableRefs(
    Expression<bool> Function($$QuarantineRecordsTableTableFilterComposer f) f,
  ) {
    final $$QuarantineRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.quarantineRecordsTable,
          getReferencedColumn: (t) => t.inspectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuarantineRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.quarantineRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$InspectionRecordsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $InspectionRecordsTableTable> {
  $$InspectionRecordsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inspectionRef => $composableBuilder(
    column: $table.inspectionRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shipmentRef => $composableBuilder(
    column: $table.shipmentRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packingSnapshotJson => $composableBuilder(
    column: $table.packingSnapshotJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedQuantity => $composableBuilder(
    column: $table.expectedQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get receivedQuantity => $composableBuilder(
    column: $table.receivedQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get acceptedQuantity => $composableBuilder(
    column: $table.acceptedQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rejectedQuantity => $composableBuilder(
    column: $table.rejectedQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packagingCondition => $composableBuilder(
    column: $table.packagingCondition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get physicalDamageObserved => $composableBuilder(
    column: $table.physicalDamageObserved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get specificationCompliant => $composableBuilder(
    column: $table.specificationCompliant,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get packingStandardCompliant => $composableBuilder(
    column: $table.packingStandardCompliant,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packingAbnormalities => $composableBuilder(
    column: $table.packingAbnormalities,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get decision => $composableBuilder(
    column: $table.decision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rejectionReason => $composableBuilder(
    column: $table.rejectionReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inspectorName => $composableBuilder(
    column: $table.inspectorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checklistJson => $composableBuilder(
    column: $table.checklistJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get inspectedAt => $composableBuilder(
    column: $table.inspectedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$ShipmentsTableTableOrderingComposer get shipmentId {
    final $$ShipmentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shipmentId,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaterialsTableTableOrderingComposer get materialId {
    final $$MaterialsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableOrderingComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableTableOrderingComposer get supplierId {
    final $$SuppliersTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableOrderingComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PackingInstructionsTableTableOrderingComposer get packingInstructionId {
    final $$PackingInstructionsTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.packingInstructionId,
          referencedTable: $db.packingInstructionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingInstructionsTableTableOrderingComposer(
                $db: $db,
                $table: $db.packingInstructionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$InspectionRecordsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $InspectionRecordsTableTable> {
  $$InspectionRecordsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get inspectionRef => $composableBuilder(
    column: $table.inspectionRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get shipmentRef => $composableBuilder(
    column: $table.shipmentRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get packingSnapshotJson => $composableBuilder(
    column: $table.packingSnapshotJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expectedQuantity => $composableBuilder(
    column: $table.expectedQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get receivedQuantity => $composableBuilder(
    column: $table.receivedQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get acceptedQuantity => $composableBuilder(
    column: $table.acceptedQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rejectedQuantity => $composableBuilder(
    column: $table.rejectedQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get packagingCondition => $composableBuilder(
    column: $table.packagingCondition,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get physicalDamageObserved => $composableBuilder(
    column: $table.physicalDamageObserved,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get specificationCompliant => $composableBuilder(
    column: $table.specificationCompliant,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get packingStandardCompliant => $composableBuilder(
    column: $table.packingStandardCompliant,
    builder: (column) => column,
  );

  GeneratedColumn<String> get packingAbnormalities => $composableBuilder(
    column: $table.packingAbnormalities,
    builder: (column) => column,
  );

  GeneratedColumn<String> get decision =>
      $composableBuilder(column: $table.decision, builder: (column) => column);

  GeneratedColumn<String> get rejectionReason => $composableBuilder(
    column: $table.rejectionReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get inspectorName => $composableBuilder(
    column: $table.inspectorName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get checklistJson => $composableBuilder(
    column: $table.checklistJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get inspectedAt => $composableBuilder(
    column: $table.inspectedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  $$ShipmentsTableTableAnnotationComposer get shipmentId {
    final $$ShipmentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shipmentId,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaterialsTableTableAnnotationComposer get materialId {
    final $$MaterialsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableTableAnnotationComposer get supplierId {
    final $$SuppliersTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PackingInstructionsTableTableAnnotationComposer get packingInstructionId {
    final $$PackingInstructionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.packingInstructionId,
          referencedTable: $db.packingInstructionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PackingInstructionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.packingInstructionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> inspectionEvidenceTableRefs<T extends Object>(
    Expression<T> Function($$InspectionEvidenceTableTableAnnotationComposer a)
    f,
  ) {
    final $$InspectionEvidenceTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inspectionEvidenceTable,
          getReferencedColumn: (t) => t.inspectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionEvidenceTableTableAnnotationComposer(
                $db: $db,
                $table: $db.inspectionEvidenceTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> quarantineRecordsTableRefs<T extends Object>(
    Expression<T> Function($$QuarantineRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$QuarantineRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.quarantineRecordsTable,
          getReferencedColumn: (t) => t.inspectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuarantineRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.quarantineRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$InspectionRecordsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InspectionRecordsTableTable,
          InspectionRecordRow,
          $$InspectionRecordsTableTableFilterComposer,
          $$InspectionRecordsTableTableOrderingComposer,
          $$InspectionRecordsTableTableAnnotationComposer,
          $$InspectionRecordsTableTableCreateCompanionBuilder,
          $$InspectionRecordsTableTableUpdateCompanionBuilder,
          (InspectionRecordRow, $$InspectionRecordsTableTableReferences),
          InspectionRecordRow,
          PrefetchHooks Function({
            bool shipmentId,
            bool materialId,
            bool supplierId,
            bool packingInstructionId,
            bool inspectionEvidenceTableRefs,
            bool quarantineRecordsTableRefs,
          })
        > {
  $$InspectionRecordsTableTableTableManager(
    _$AppDatabase db,
    $InspectionRecordsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$InspectionRecordsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$InspectionRecordsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$InspectionRecordsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> inspectionRef = const Value.absent(),
                Value<String> shipmentId = const Value.absent(),
                Value<String> shipmentRef = const Value.absent(),
                Value<String> materialId = const Value.absent(),
                Value<String> supplierId = const Value.absent(),
                Value<String> facilityId = const Value.absent(),
                Value<String> packingInstructionId = const Value.absent(),
                Value<String> packingSnapshotJson = const Value.absent(),
                Value<int> expectedQuantity = const Value.absent(),
                Value<int> receivedQuantity = const Value.absent(),
                Value<int> acceptedQuantity = const Value.absent(),
                Value<int> rejectedQuantity = const Value.absent(),
                Value<String> packagingCondition = const Value.absent(),
                Value<bool> physicalDamageObserved = const Value.absent(),
                Value<bool> specificationCompliant = const Value.absent(),
                Value<bool> packingStandardCompliant = const Value.absent(),
                Value<String> packingAbnormalities = const Value.absent(),
                Value<String> decision = const Value.absent(),
                Value<String> rejectionReason = const Value.absent(),
                Value<String> inspectorName = const Value.absent(),
                Value<String> checklistJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> inspectedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InspectionRecordsTableCompanion(
                id: id,
                inspectionRef: inspectionRef,
                shipmentId: shipmentId,
                shipmentRef: shipmentRef,
                materialId: materialId,
                supplierId: supplierId,
                facilityId: facilityId,
                packingInstructionId: packingInstructionId,
                packingSnapshotJson: packingSnapshotJson,
                expectedQuantity: expectedQuantity,
                receivedQuantity: receivedQuantity,
                acceptedQuantity: acceptedQuantity,
                rejectedQuantity: rejectedQuantity,
                packagingCondition: packagingCondition,
                physicalDamageObserved: physicalDamageObserved,
                specificationCompliant: specificationCompliant,
                packingStandardCompliant: packingStandardCompliant,
                packingAbnormalities: packingAbnormalities,
                decision: decision,
                rejectionReason: rejectionReason,
                inspectorName: inspectorName,
                checklistJson: checklistJson,
                createdAt: createdAt,
                inspectedAt: inspectedAt,
                version: version,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String inspectionRef,
                required String shipmentId,
                required String shipmentRef,
                required String materialId,
                required String supplierId,
                required String facilityId,
                required String packingInstructionId,
                required String packingSnapshotJson,
                required int expectedQuantity,
                required int receivedQuantity,
                required int acceptedQuantity,
                required int rejectedQuantity,
                Value<String> packagingCondition = const Value.absent(),
                Value<bool> physicalDamageObserved = const Value.absent(),
                Value<bool> specificationCompliant = const Value.absent(),
                Value<bool> packingStandardCompliant = const Value.absent(),
                Value<String> packingAbnormalities = const Value.absent(),
                Value<String> decision = const Value.absent(),
                Value<String> rejectionReason = const Value.absent(),
                required String inspectorName,
                required String checklistJson,
                required DateTime createdAt,
                Value<DateTime?> inspectedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InspectionRecordsTableCompanion.insert(
                id: id,
                inspectionRef: inspectionRef,
                shipmentId: shipmentId,
                shipmentRef: shipmentRef,
                materialId: materialId,
                supplierId: supplierId,
                facilityId: facilityId,
                packingInstructionId: packingInstructionId,
                packingSnapshotJson: packingSnapshotJson,
                expectedQuantity: expectedQuantity,
                receivedQuantity: receivedQuantity,
                acceptedQuantity: acceptedQuantity,
                rejectedQuantity: rejectedQuantity,
                packagingCondition: packagingCondition,
                physicalDamageObserved: physicalDamageObserved,
                specificationCompliant: specificationCompliant,
                packingStandardCompliant: packingStandardCompliant,
                packingAbnormalities: packingAbnormalities,
                decision: decision,
                rejectionReason: rejectionReason,
                inspectorName: inspectorName,
                checklistJson: checklistJson,
                createdAt: createdAt,
                inspectedAt: inspectedAt,
                version: version,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<
                            $InspectionRecordsTableTable,
                            InspectionRecordRow
                          >(table),
                          $$InspectionRecordsTableTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            shipmentId = false,
            materialId = false,
            supplierId = false,
            packingInstructionId = false,
            inspectionEvidenceTableRefs = false,
            quarantineRecordsTableRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (inspectionEvidenceTableRefs) db.inspectionEvidenceTable,
                if (quarantineRecordsTableRefs) db.quarantineRecordsTable,
              ],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (shipmentId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.shipmentId,
                            referencedTable:
                                $$InspectionRecordsTableTableReferences
                                    ._shipmentIdTable(db),
                            referencedColumn:
                                $$InspectionRecordsTableTableReferences
                                    ._shipmentIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (materialId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.materialId,
                            referencedTable:
                                $$InspectionRecordsTableTableReferences
                                    ._materialIdTable(db),
                            referencedColumn:
                                $$InspectionRecordsTableTableReferences
                                    ._materialIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (supplierId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierId,
                            referencedTable:
                                $$InspectionRecordsTableTableReferences
                                    ._supplierIdTable(db),
                            referencedColumn:
                                $$InspectionRecordsTableTableReferences
                                    ._supplierIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (packingInstructionId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.packingInstructionId,
                            referencedTable:
                                $$InspectionRecordsTableTableReferences
                                    ._packingInstructionIdTable(db),
                            referencedColumn:
                                $$InspectionRecordsTableTableReferences
                                    ._packingInstructionIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (inspectionEvidenceTableRefs)
                    await $_getPrefetchedDataByColumns<
                      InspectionRecordRow,
                      $InspectionRecordsTableTable,
                      InspectionEvidenceRow,
                      $InspectionEvidenceTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$InspectionRecordsTableTableReferences
                          ._inspectionEvidenceTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$InspectionRecordsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectionEvidenceTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'inspection_id',
                      typedResults: items,
                    ),
                  if (quarantineRecordsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      InspectionRecordRow,
                      $InspectionRecordsTableTable,
                      QuarantineRecordRow,
                      $QuarantineRecordsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$InspectionRecordsTableTableReferences
                          ._quarantineRecordsTableRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$InspectionRecordsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).quarantineRecordsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'inspection_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$InspectionRecordsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InspectionRecordsTableTable,
      InspectionRecordRow,
      $$InspectionRecordsTableTableFilterComposer,
      $$InspectionRecordsTableTableOrderingComposer,
      $$InspectionRecordsTableTableAnnotationComposer,
      $$InspectionRecordsTableTableCreateCompanionBuilder,
      $$InspectionRecordsTableTableUpdateCompanionBuilder,
      (InspectionRecordRow, $$InspectionRecordsTableTableReferences),
      InspectionRecordRow,
      PrefetchHooks Function({
        bool shipmentId,
        bool materialId,
        bool supplierId,
        bool packingInstructionId,
        bool inspectionEvidenceTableRefs,
        bool quarantineRecordsTableRefs,
      })
    >;
typedef $$InspectionEvidenceTableTableCreateCompanionBuilder =
    InspectionEvidenceTableCompanion Function({
      required String id,
      required String inspectionId,
      required String localFilePath,
      required String mimeType,
      Value<String> caption,
      required String capturedBy,
      required DateTime capturedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });
typedef $$InspectionEvidenceTableTableUpdateCompanionBuilder =
    InspectionEvidenceTableCompanion Function({
      Value<String> id,
      Value<String> inspectionId,
      Value<String> localFilePath,
      Value<String> mimeType,
      Value<String> caption,
      Value<String> capturedBy,
      Value<DateTime> capturedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });

final class $$InspectionEvidenceTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InspectionEvidenceTableTable,
          InspectionEvidenceRow
        > {
  $$InspectionEvidenceTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InspectionRecordsTableTable _inspectionIdTable(
    _$AppDatabase db,
  ) => db.inspectionRecordsTable.createAlias(
    'inspection_evidence_table__inspection_id__inspection_records_table__id',
  );

  $$InspectionRecordsTableTableProcessedTableManager get inspectionId {
    final $_column = $_itemColumn<String>('inspection_id')!;

    final manager = $$InspectionRecordsTableTableTableManager(
      $_db,
      $_db.inspectionRecordsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InspectionEvidenceTableTableFilterComposer
    extends Composer<_$AppDatabase, $InspectionEvidenceTableTable> {
  $$InspectionEvidenceTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get capturedBy => $composableBuilder(
    column: $table.capturedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$InspectionRecordsTableTableFilterComposer get inspectionId {
    final $$InspectionRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.inspectionId,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$InspectionEvidenceTableTableOrderingComposer
    extends Composer<_$AppDatabase, $InspectionEvidenceTableTable> {
  $$InspectionEvidenceTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get capturedBy => $composableBuilder(
    column: $table.capturedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$InspectionRecordsTableTableOrderingComposer get inspectionId {
    final $$InspectionRecordsTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.inspectionId,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableOrderingComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$InspectionEvidenceTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $InspectionEvidenceTableTable> {
  $$InspectionEvidenceTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  GeneratedColumn<String> get capturedBy => $composableBuilder(
    column: $table.capturedBy,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  $$InspectionRecordsTableTableAnnotationComposer get inspectionId {
    final $$InspectionRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.inspectionId,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$InspectionEvidenceTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InspectionEvidenceTableTable,
          InspectionEvidenceRow,
          $$InspectionEvidenceTableTableFilterComposer,
          $$InspectionEvidenceTableTableOrderingComposer,
          $$InspectionEvidenceTableTableAnnotationComposer,
          $$InspectionEvidenceTableTableCreateCompanionBuilder,
          $$InspectionEvidenceTableTableUpdateCompanionBuilder,
          (InspectionEvidenceRow, $$InspectionEvidenceTableTableReferences),
          InspectionEvidenceRow,
          PrefetchHooks Function({bool inspectionId})
        > {
  $$InspectionEvidenceTableTableTableManager(
    _$AppDatabase db,
    $InspectionEvidenceTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$InspectionEvidenceTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$InspectionEvidenceTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$InspectionEvidenceTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> inspectionId = const Value.absent(),
                Value<String> localFilePath = const Value.absent(),
                Value<String> mimeType = const Value.absent(),
                Value<String> caption = const Value.absent(),
                Value<String> capturedBy = const Value.absent(),
                Value<DateTime> capturedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InspectionEvidenceTableCompanion(
                id: id,
                inspectionId: inspectionId,
                localFilePath: localFilePath,
                mimeType: mimeType,
                caption: caption,
                capturedBy: capturedBy,
                capturedAt: capturedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String inspectionId,
                required String localFilePath,
                required String mimeType,
                Value<String> caption = const Value.absent(),
                required String capturedBy,
                required DateTime capturedAt,
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InspectionEvidenceTableCompanion.insert(
                id: id,
                inspectionId: inspectionId,
                localFilePath: localFilePath,
                mimeType: mimeType,
                caption: caption,
                capturedBy: capturedBy,
                capturedAt: capturedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<
                            $InspectionEvidenceTableTable,
                            InspectionEvidenceRow
                          >(table),
                          $$InspectionEvidenceTableTableReferences(
                            db,
                            table,
                            e,
                          ),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({inspectionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (inspectionId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.inspectionId,
                            referencedTable:
                                $$InspectionEvidenceTableTableReferences
                                    ._inspectionIdTable(db),
                            referencedColumn:
                                $$InspectionEvidenceTableTableReferences
                                    ._inspectionIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$InspectionEvidenceTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InspectionEvidenceTableTable,
      InspectionEvidenceRow,
      $$InspectionEvidenceTableTableFilterComposer,
      $$InspectionEvidenceTableTableOrderingComposer,
      $$InspectionEvidenceTableTableAnnotationComposer,
      $$InspectionEvidenceTableTableCreateCompanionBuilder,
      $$InspectionEvidenceTableTableUpdateCompanionBuilder,
      (InspectionEvidenceRow, $$InspectionEvidenceTableTableReferences),
      InspectionEvidenceRow,
      PrefetchHooks Function({bool inspectionId})
    >;
typedef $$QuarantineRecordsTableTableCreateCompanionBuilder =
    QuarantineRecordsTableCompanion Function({
      required String id,
      required String materialId,
      required String shipmentId,
      required String shipmentRef,
      required String inspectionId,
      required String supplierId,
      required String facilityId,
      required String quarantineZoneCode,
      required int quantity,
      required String unit,
      required String reason,
      Value<String> dispositionStatus,
      required DateTime createdAt,
      Value<int> version,
      Value<String> syncStatus,
      Value<int> rowid,
    });
typedef $$QuarantineRecordsTableTableUpdateCompanionBuilder =
    QuarantineRecordsTableCompanion Function({
      Value<String> id,
      Value<String> materialId,
      Value<String> shipmentId,
      Value<String> shipmentRef,
      Value<String> inspectionId,
      Value<String> supplierId,
      Value<String> facilityId,
      Value<String> quarantineZoneCode,
      Value<int> quantity,
      Value<String> unit,
      Value<String> reason,
      Value<String> dispositionStatus,
      Value<DateTime> createdAt,
      Value<int> version,
      Value<String> syncStatus,
      Value<int> rowid,
    });

final class $$QuarantineRecordsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $QuarantineRecordsTableTable,
          QuarantineRecordRow
        > {
  $$QuarantineRecordsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MaterialsTableTable _materialIdTable(_$AppDatabase db) =>
      db.materialsTable.createAlias(
        'quarantine_records_table__material_id__materials_table__id',
      );

  $$MaterialsTableTableProcessedTableManager get materialId {
    final $_column = $_itemColumn<String>('material_id')!;

    final manager = $$MaterialsTableTableTableManager(
      $_db,
      $_db.materialsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materialIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ShipmentsTableTable _shipmentIdTable(_$AppDatabase db) =>
      db.shipmentsTable.createAlias(
        'quarantine_records_table__shipment_id__shipments_table__id',
      );

  $$ShipmentsTableTableProcessedTableManager get shipmentId {
    final $_column = $_itemColumn<String>('shipment_id')!;

    final manager = $$ShipmentsTableTableTableManager(
      $_db,
      $_db.shipmentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_shipmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $InspectionRecordsTableTable _inspectionIdTable(_$AppDatabase db) =>
      db.inspectionRecordsTable.createAlias(
        'quarantine_records_table__inspection_id__inspection_records_table__id',
      );

  $$InspectionRecordsTableTableProcessedTableManager get inspectionId {
    final $_column = $_itemColumn<String>('inspection_id')!;

    final manager = $$InspectionRecordsTableTableTableManager(
      $_db,
      $_db.inspectionRecordsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SuppliersTableTable _supplierIdTable(_$AppDatabase db) =>
      db.suppliersTable.createAlias(
        'quarantine_records_table__supplier_id__suppliers_table__id',
      );

  $$SuppliersTableTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<String>('supplier_id')!;

    final manager = $$SuppliersTableTableTableManager(
      $_db,
      $_db.suppliersTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$QuarantineRecordsTableTableFilterComposer
    extends Composer<_$AppDatabase, $QuarantineRecordsTableTable> {
  $$QuarantineRecordsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shipmentRef => $composableBuilder(
    column: $table.shipmentRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quarantineZoneCode => $composableBuilder(
    column: $table.quarantineZoneCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dispositionStatus => $composableBuilder(
    column: $table.dispositionStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$MaterialsTableTableFilterComposer get materialId {
    final $$MaterialsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableFilterComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ShipmentsTableTableFilterComposer get shipmentId {
    final $$ShipmentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shipmentId,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableFilterComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InspectionRecordsTableTableFilterComposer get inspectionId {
    final $$InspectionRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.inspectionId,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SuppliersTableTableFilterComposer get supplierId {
    final $$SuppliersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableFilterComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuarantineRecordsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $QuarantineRecordsTableTable> {
  $$QuarantineRecordsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shipmentRef => $composableBuilder(
    column: $table.shipmentRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quarantineZoneCode => $composableBuilder(
    column: $table.quarantineZoneCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dispositionStatus => $composableBuilder(
    column: $table.dispositionStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$MaterialsTableTableOrderingComposer get materialId {
    final $$MaterialsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableOrderingComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ShipmentsTableTableOrderingComposer get shipmentId {
    final $$ShipmentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shipmentId,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InspectionRecordsTableTableOrderingComposer get inspectionId {
    final $$InspectionRecordsTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.inspectionId,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableOrderingComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SuppliersTableTableOrderingComposer get supplierId {
    final $$SuppliersTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableOrderingComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuarantineRecordsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuarantineRecordsTableTable> {
  $$QuarantineRecordsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get shipmentRef => $composableBuilder(
    column: $table.shipmentRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get facilityId => $composableBuilder(
    column: $table.facilityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get quarantineZoneCode => $composableBuilder(
    column: $table.quarantineZoneCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get dispositionStatus => $composableBuilder(
    column: $table.dispositionStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  $$MaterialsTableTableAnnotationComposer get materialId {
    final $$MaterialsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materialsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.materialsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ShipmentsTableTableAnnotationComposer get shipmentId {
    final $$ShipmentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shipmentId,
      referencedTable: $db.shipmentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShipmentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.shipmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InspectionRecordsTableTableAnnotationComposer get inspectionId {
    final $$InspectionRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.inspectionId,
          referencedTable: $db.inspectionRecordsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.inspectionRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$SuppliersTableTableAnnotationComposer get supplierId {
    final $$SuppliersTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliersTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuarantineRecordsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuarantineRecordsTableTable,
          QuarantineRecordRow,
          $$QuarantineRecordsTableTableFilterComposer,
          $$QuarantineRecordsTableTableOrderingComposer,
          $$QuarantineRecordsTableTableAnnotationComposer,
          $$QuarantineRecordsTableTableCreateCompanionBuilder,
          $$QuarantineRecordsTableTableUpdateCompanionBuilder,
          (QuarantineRecordRow, $$QuarantineRecordsTableTableReferences),
          QuarantineRecordRow,
          PrefetchHooks Function({
            bool materialId,
            bool shipmentId,
            bool inspectionId,
            bool supplierId,
          })
        > {
  $$QuarantineRecordsTableTableTableManager(
    _$AppDatabase db,
    $QuarantineRecordsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$QuarantineRecordsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$QuarantineRecordsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$QuarantineRecordsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> materialId = const Value.absent(),
                Value<String> shipmentId = const Value.absent(),
                Value<String> shipmentRef = const Value.absent(),
                Value<String> inspectionId = const Value.absent(),
                Value<String> supplierId = const Value.absent(),
                Value<String> facilityId = const Value.absent(),
                Value<String> quarantineZoneCode = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<String> dispositionStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => QuarantineRecordsTableCompanion(
                id: id,
                materialId: materialId,
                shipmentId: shipmentId,
                shipmentRef: shipmentRef,
                inspectionId: inspectionId,
                supplierId: supplierId,
                facilityId: facilityId,
                quarantineZoneCode: quarantineZoneCode,
                quantity: quantity,
                unit: unit,
                reason: reason,
                dispositionStatus: dispositionStatus,
                createdAt: createdAt,
                version: version,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String materialId,
                required String shipmentId,
                required String shipmentRef,
                required String inspectionId,
                required String supplierId,
                required String facilityId,
                required String quarantineZoneCode,
                required int quantity,
                required String unit,
                required String reason,
                Value<String> dispositionStatus = const Value.absent(),
                required DateTime createdAt,
                Value<int> version = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => QuarantineRecordsTableCompanion.insert(
                id: id,
                materialId: materialId,
                shipmentId: shipmentId,
                shipmentRef: shipmentRef,
                inspectionId: inspectionId,
                supplierId: supplierId,
                facilityId: facilityId,
                quarantineZoneCode: quarantineZoneCode,
                quantity: quantity,
                unit: unit,
                reason: reason,
                dispositionStatus: dispositionStatus,
                createdAt: createdAt,
                version: version,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<
                            $QuarantineRecordsTableTable,
                            QuarantineRecordRow
                          >(table),
                          $$QuarantineRecordsTableTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            materialId = false,
            shipmentId = false,
            inspectionId = false,
            supplierId = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (materialId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.materialId,
                            referencedTable:
                                $$QuarantineRecordsTableTableReferences
                                    ._materialIdTable(db),
                            referencedColumn:
                                $$QuarantineRecordsTableTableReferences
                                    ._materialIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (shipmentId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.shipmentId,
                            referencedTable:
                                $$QuarantineRecordsTableTableReferences
                                    ._shipmentIdTable(db),
                            referencedColumn:
                                $$QuarantineRecordsTableTableReferences
                                    ._shipmentIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (inspectionId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.inspectionId,
                            referencedTable:
                                $$QuarantineRecordsTableTableReferences
                                    ._inspectionIdTable(db),
                            referencedColumn:
                                $$QuarantineRecordsTableTableReferences
                                    ._inspectionIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (supplierId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierId,
                            referencedTable:
                                $$QuarantineRecordsTableTableReferences
                                    ._supplierIdTable(db),
                            referencedColumn:
                                $$QuarantineRecordsTableTableReferences
                                    ._supplierIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$QuarantineRecordsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuarantineRecordsTableTable,
      QuarantineRecordRow,
      $$QuarantineRecordsTableTableFilterComposer,
      $$QuarantineRecordsTableTableOrderingComposer,
      $$QuarantineRecordsTableTableAnnotationComposer,
      $$QuarantineRecordsTableTableCreateCompanionBuilder,
      $$QuarantineRecordsTableTableUpdateCompanionBuilder,
      (QuarantineRecordRow, $$QuarantineRecordsTableTableReferences),
      QuarantineRecordRow,
      PrefetchHooks Function({
        bool materialId,
        bool shipmentId,
        bool inspectionId,
        bool supplierId,
      })
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db, _db.usersTable);
  $$SuppliersTableTableTableManager get suppliersTable =>
      $$SuppliersTableTableTableManager(_db, _db.suppliersTable);
  $$WarehouseLocationsTableTableTableManager get warehouseLocationsTable =>
      $$WarehouseLocationsTableTableTableManager(
        _db,
        _db.warehouseLocationsTable,
      );
  $$MaterialsTableTableTableManager get materialsTable =>
      $$MaterialsTableTableTableManager(_db, _db.materialsTable);
  $$SyncOutboxTableTableTableManager get syncOutboxTable =>
      $$SyncOutboxTableTableTableManager(_db, _db.syncOutboxTable);
  $$AuditEventsTableTableTableManager get auditEventsTable =>
      $$AuditEventsTableTableTableManager(_db, _db.auditEventsTable);
  $$PackingInstructionsTableTableTableManager get packingInstructionsTable =>
      $$PackingInstructionsTableTableTableManager(
        _db,
        _db.packingInstructionsTable,
      );
  $$PurchaseOrdersTableTableTableManager get purchaseOrdersTable =>
      $$PurchaseOrdersTableTableTableManager(_db, _db.purchaseOrdersTable);
  $$PackingAcknowledgementsTableTableTableManager
  get packingAcknowledgementsTable =>
      $$PackingAcknowledgementsTableTableTableManager(
        _db,
        _db.packingAcknowledgementsTable,
      );
  $$ShipmentsTableTableTableManager get shipmentsTable =>
      $$ShipmentsTableTableTableManager(_db, _db.shipmentsTable);
  $$ShipmentCheckpointsTableTableTableManager get shipmentCheckpointsTable =>
      $$ShipmentCheckpointsTableTableTableManager(
        _db,
        _db.shipmentCheckpointsTable,
      );
  $$VehicleArrivalsTableTableTableManager get vehicleArrivalsTable =>
      $$VehicleArrivalsTableTableTableManager(_db, _db.vehicleArrivalsTable);
  $$ScanHistoryTableTableTableManager get scanHistoryTable =>
      $$ScanHistoryTableTableTableManager(_db, _db.scanHistoryTable);
  $$InspectionRecordsTableTableTableManager get inspectionRecordsTable =>
      $$InspectionRecordsTableTableTableManager(
        _db,
        _db.inspectionRecordsTable,
      );
  $$InspectionEvidenceTableTableTableManager get inspectionEvidenceTable =>
      $$InspectionEvidenceTableTableTableManager(
        _db,
        _db.inspectionEvidenceTable,
      );
  $$QuarantineRecordsTableTableTableManager get quarantineRecordsTable =>
      $$QuarantineRecordsTableTableTableManager(
        _db,
        _db.quarantineRecordsTable,
      );
}

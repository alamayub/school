// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SchoolsTable extends Schools with TableInfo<$SchoolsTable, SchoolsData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SchoolsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logoPathMeta = const VerificationMeta(
    'logoPath',
  );
  @override
  late final GeneratedColumn<String> logoPath = GeneratedColumn<String>(
    'logo_path',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    address,
    phone,
    logoPath,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schools';
  @override
  VerificationContext validateIntegrity(
    Insertable<SchoolsData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('logo_path')) {
      context.handle(
        _logoPathMeta,
        logoPath.isAcceptableOrUnknown(data['logo_path']!, _logoPathMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SchoolsData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SchoolsData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      logoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_path'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SchoolsTable createAlias(String alias) {
    return $SchoolsTable(attachedDatabase, alias);
  }
}

class SchoolsData extends DataClass implements Insertable<SchoolsData> {
  final int id;
  final String name;
  final String? address;
  final String? phone;
  final String? logoPath;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SchoolsData({
    required this.id,
    required this.name,
    this.address,
    this.phone,
    this.logoPath,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || logoPath != null) {
      map['logo_path'] = Variable<String>(logoPath);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SchoolsCompanion toCompanion(bool nullToAbsent) {
    return SchoolsCompanion(
      id: Value(id),
      name: Value(name),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      logoPath: logoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(logoPath),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SchoolsData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SchoolsData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      address: serializer.fromJson<String?>(json['address']),
      phone: serializer.fromJson<String?>(json['phone']),
      logoPath: serializer.fromJson<String?>(json['logoPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'address': serializer.toJson<String?>(address),
      'phone': serializer.toJson<String?>(phone),
      'logoPath': serializer.toJson<String?>(logoPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SchoolsData copyWith({
    int? id,
    String? name,
    Value<String?> address = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<String?> logoPath = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SchoolsData(
    id: id ?? this.id,
    name: name ?? this.name,
    address: address.present ? address.value : this.address,
    phone: phone.present ? phone.value : this.phone,
    logoPath: logoPath.present ? logoPath.value : this.logoPath,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SchoolsData copyWithCompanion(SchoolsCompanion data) {
    return SchoolsData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      address: data.address.present ? data.address.value : this.address,
      phone: data.phone.present ? data.phone.value : this.phone,
      logoPath: data.logoPath.present ? data.logoPath.value : this.logoPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SchoolsData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('phone: $phone, ')
          ..write('logoPath: $logoPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, address, phone, logoPath, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SchoolsData &&
          other.id == this.id &&
          other.name == this.name &&
          other.address == this.address &&
          other.phone == this.phone &&
          other.logoPath == this.logoPath &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SchoolsCompanion extends UpdateCompanion<SchoolsData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> address;
  final Value<String?> phone;
  final Value<String?> logoPath;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SchoolsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.address = const Value.absent(),
    this.phone = const Value.absent(),
    this.logoPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SchoolsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.address = const Value.absent(),
    this.phone = const Value.absent(),
    this.logoPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<SchoolsData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? address,
    Expression<String>? phone,
    Expression<String>? logoPath,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (address != null) 'address': address,
      if (phone != null) 'phone': phone,
      if (logoPath != null) 'logo_path': logoPath,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SchoolsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? address,
    Value<String?>? phone,
    Value<String?>? logoPath,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return SchoolsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      logoPath: logoPath ?? this.logoPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (logoPath.present) {
      map['logo_path'] = Variable<String>(logoPath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SchoolsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('phone: $phone, ')
          ..write('logoPath: $logoPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $RolesTable extends Roles with TableInfo<$RolesTable, RolesData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RolesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, description, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'roles';
  @override
  VerificationContext validateIntegrity(
    Insertable<RolesData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RolesData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RolesData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $RolesTable createAlias(String alias) {
    return $RolesTable(attachedDatabase, alias);
  }
}

class RolesData extends DataClass implements Insertable<RolesData> {
  final int id;
  final String name;
  final String? description;
  final DateTime createdAt;
  const RolesData({
    required this.id,
    required this.name,
    this.description,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RolesCompanion toCompanion(bool nullToAbsent) {
    return RolesCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      createdAt: Value(createdAt),
    );
  }

  factory RolesData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RolesData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RolesData copyWith({
    int? id,
    String? name,
    Value<String?> description = const Value.absent(),
    DateTime? createdAt,
  }) => RolesData(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    createdAt: createdAt ?? this.createdAt,
  );
  RolesData copyWithCompanion(RolesCompanion data) {
    return RolesData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RolesData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, description, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RolesData &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.createdAt == this.createdAt);
}

class RolesCompanion extends UpdateCompanion<RolesData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<DateTime> createdAt;
  const RolesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  RolesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<RolesData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  RolesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<DateTime>? createdAt,
  }) {
    return RolesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RolesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AcademicYearsTable extends AcademicYears
    with TableInfo<$AcademicYearsTable, AcademicYearData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicYearsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isClosedMeta = const VerificationMeta(
    'isClosed',
  );
  @override
  late final GeneratedColumn<bool> isClosed = GeneratedColumn<bool>(
    'is_closed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_closed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    startDate,
    endDate,
    isActive,
    isClosed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_years';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicYearData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('is_closed')) {
      context.handle(
        _isClosedMeta,
        isClosed.isAcceptableOrUnknown(data['is_closed']!, _isClosedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {name},
  ];
  @override
  AcademicYearData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicYearData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      isClosed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_closed'],
      )!,
    );
  }

  @override
  $AcademicYearsTable createAlias(String alias) {
    return $AcademicYearsTable(attachedDatabase, alias);
  }
}

class AcademicYearData extends DataClass
    implements Insertable<AcademicYearData> {
  final int id;
  final String name;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;
  final bool isClosed;
  const AcademicYearData({
    required this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.isActive,
    required this.isClosed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    map['is_active'] = Variable<bool>(isActive);
    map['is_closed'] = Variable<bool>(isClosed);
    return map;
  }

  AcademicYearsCompanion toCompanion(bool nullToAbsent) {
    return AcademicYearsCompanion(
      id: Value(id),
      name: Value(name),
      startDate: Value(startDate),
      endDate: Value(endDate),
      isActive: Value(isActive),
      isClosed: Value(isClosed),
    );
  }

  factory AcademicYearData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicYearData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      isClosed: serializer.fromJson<bool>(json['isClosed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'isActive': serializer.toJson<bool>(isActive),
      'isClosed': serializer.toJson<bool>(isClosed),
    };
  }

  AcademicYearData copyWith({
    int? id,
    String? name,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
    bool? isClosed,
  }) => AcademicYearData(
    id: id ?? this.id,
    name: name ?? this.name,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    isActive: isActive ?? this.isActive,
    isClosed: isClosed ?? this.isClosed,
  );
  AcademicYearData copyWithCompanion(AcademicYearsCompanion data) {
    return AcademicYearData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      isClosed: data.isClosed.present ? data.isClosed.value : this.isClosed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicYearData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isActive: $isActive, ')
          ..write('isClosed: $isClosed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, startDate, endDate, isActive, isClosed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicYearData &&
          other.id == this.id &&
          other.name == this.name &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.isActive == this.isActive &&
          other.isClosed == this.isClosed);
}

class AcademicYearsCompanion extends UpdateCompanion<AcademicYearData> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<bool> isActive;
  final Value<bool> isClosed;
  const AcademicYearsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isClosed = const Value.absent(),
  });
  AcademicYearsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime startDate,
    required DateTime endDate,
    this.isActive = const Value.absent(),
    this.isClosed = const Value.absent(),
  }) : name = Value(name),
       startDate = Value(startDate),
       endDate = Value(endDate);
  static Insertable<AcademicYearData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<bool>? isActive,
    Expression<bool>? isClosed,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (isActive != null) 'is_active': isActive,
      if (isClosed != null) 'is_closed': isClosed,
    });
  }

  AcademicYearsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<bool>? isActive,
    Value<bool>? isClosed,
  }) {
    return AcademicYearsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
      isClosed: isClosed ?? this.isClosed,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (isClosed.present) {
      map['is_closed'] = Variable<bool>(isClosed.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicYearsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isActive: $isActive, ')
          ..write('isClosed: $isClosed')
          ..write(')'))
        .toString();
  }
}

class $MasterClassesTable extends MasterClasses
    with TableInfo<$MasterClassesTable, MasterClassData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MasterClassesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _orderMeta = const VerificationMeta('order');
  @override
  late final GeneratedColumn<int> order = GeneratedColumn<int>(
    'order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  @override
  List<GeneratedColumn> get $columns => [id, name, order, isActive];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'master_classes';
  @override
  VerificationContext validateIntegrity(
    Insertable<MasterClassData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('order')) {
      context.handle(
        _orderMeta,
        order.isAcceptableOrUnknown(data['order']!, _orderMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {name},
  ];
  @override
  MasterClassData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MasterClassData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      order: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $MasterClassesTable createAlias(String alias) {
    return $MasterClassesTable(attachedDatabase, alias);
  }
}

class MasterClassData extends DataClass implements Insertable<MasterClassData> {
  final int id;
  final String name;
  final int order;
  final bool isActive;
  const MasterClassData({
    required this.id,
    required this.name,
    required this.order,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['order'] = Variable<int>(order);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  MasterClassesCompanion toCompanion(bool nullToAbsent) {
    return MasterClassesCompanion(
      id: Value(id),
      name: Value(name),
      order: Value(order),
      isActive: Value(isActive),
    );
  }

  factory MasterClassData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MasterClassData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      order: serializer.fromJson<int>(json['order']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'order': serializer.toJson<int>(order),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  MasterClassData copyWith({
    int? id,
    String? name,
    int? order,
    bool? isActive,
  }) => MasterClassData(
    id: id ?? this.id,
    name: name ?? this.name,
    order: order ?? this.order,
    isActive: isActive ?? this.isActive,
  );
  MasterClassData copyWithCompanion(MasterClassesCompanion data) {
    return MasterClassData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      order: data.order.present ? data.order.value : this.order,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MasterClassData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('order: $order, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, order, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MasterClassData &&
          other.id == this.id &&
          other.name == this.name &&
          other.order == this.order &&
          other.isActive == this.isActive);
}

class MasterClassesCompanion extends UpdateCompanion<MasterClassData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> order;
  final Value<bool> isActive;
  const MasterClassesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.order = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  MasterClassesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.order = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : name = Value(name);
  static Insertable<MasterClassData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? order,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (order != null) 'order': order,
      if (isActive != null) 'is_active': isActive,
    });
  }

  MasterClassesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? order,
    Value<bool>? isActive,
  }) {
    return MasterClassesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      order: order ?? this.order,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (order.present) {
      map['order'] = Variable<int>(order.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MasterClassesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('order: $order, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $MasterSubjectsTable extends MasterSubjects
    with TableInfo<$MasterSubjectsTable, MasterSubjectData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MasterSubjectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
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
  @override
  List<GeneratedColumn> get $columns => [id, name, code, description, isActive];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'master_subjects';
  @override
  VerificationContext validateIntegrity(
    Insertable<MasterSubjectData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {name},
  ];
  @override
  MasterSubjectData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MasterSubjectData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $MasterSubjectsTable createAlias(String alias) {
    return $MasterSubjectsTable(attachedDatabase, alias);
  }
}

class MasterSubjectData extends DataClass
    implements Insertable<MasterSubjectData> {
  final int id;
  final String name;
  final String code;
  final String? description;
  final bool isActive;
  const MasterSubjectData({
    required this.id,
    required this.name,
    required this.code,
    this.description,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['code'] = Variable<String>(code);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  MasterSubjectsCompanion toCompanion(bool nullToAbsent) {
    return MasterSubjectsCompanion(
      id: Value(id),
      name: Value(name),
      code: Value(code),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      isActive: Value(isActive),
    );
  }

  factory MasterSubjectData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MasterSubjectData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      code: serializer.fromJson<String>(json['code']),
      description: serializer.fromJson<String?>(json['description']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'code': serializer.toJson<String>(code),
      'description': serializer.toJson<String?>(description),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  MasterSubjectData copyWith({
    int? id,
    String? name,
    String? code,
    Value<String?> description = const Value.absent(),
    bool? isActive,
  }) => MasterSubjectData(
    id: id ?? this.id,
    name: name ?? this.name,
    code: code ?? this.code,
    description: description.present ? description.value : this.description,
    isActive: isActive ?? this.isActive,
  );
  MasterSubjectData copyWithCompanion(MasterSubjectsCompanion data) {
    return MasterSubjectData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      code: data.code.present ? data.code.value : this.code,
      description: data.description.present
          ? data.description.value
          : this.description,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MasterSubjectData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, code, description, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MasterSubjectData &&
          other.id == this.id &&
          other.name == this.name &&
          other.code == this.code &&
          other.description == this.description &&
          other.isActive == this.isActive);
}

class MasterSubjectsCompanion extends UpdateCompanion<MasterSubjectData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> code;
  final Value<String?> description;
  final Value<bool> isActive;
  const MasterSubjectsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.code = const Value.absent(),
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  MasterSubjectsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String code,
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : name = Value(name),
       code = Value(code);
  static Insertable<MasterSubjectData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? code,
    Expression<String>? description,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (code != null) 'code': code,
      if (description != null) 'description': description,
      if (isActive != null) 'is_active': isActive,
    });
  }

  MasterSubjectsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? code,
    Value<String?>? description,
    Value<bool>? isActive,
  }) {
    return MasterSubjectsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MasterSubjectsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $YearClassesTable extends YearClasses
    with TableInfo<$YearClassesTable, YearClassData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $YearClassesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _academicYearIdMeta = const VerificationMeta(
    'academicYearId',
  );
  @override
  late final GeneratedColumn<int> academicYearId = GeneratedColumn<int>(
    'academic_year_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES academic_years (id)',
    ),
  );
  static const VerificationMeta _masterClassIdMeta = const VerificationMeta(
    'masterClassId',
  );
  @override
  late final GeneratedColumn<int> masterClassId = GeneratedColumn<int>(
    'master_class_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES master_classes (id)',
    ),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    academicYearId,
    masterClassId,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'year_classes';
  @override
  VerificationContext validateIntegrity(
    Insertable<YearClassData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('academic_year_id')) {
      context.handle(
        _academicYearIdMeta,
        academicYearId.isAcceptableOrUnknown(
          data['academic_year_id']!,
          _academicYearIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_academicYearIdMeta);
    }
    if (data.containsKey('master_class_id')) {
      context.handle(
        _masterClassIdMeta,
        masterClassId.isAcceptableOrUnknown(
          data['master_class_id']!,
          _masterClassIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_masterClassIdMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {academicYearId, masterClassId},
  ];
  @override
  YearClassData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return YearClassData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      academicYearId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}academic_year_id'],
      )!,
      masterClassId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}master_class_id'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $YearClassesTable createAlias(String alias) {
    return $YearClassesTable(attachedDatabase, alias);
  }
}

class YearClassData extends DataClass implements Insertable<YearClassData> {
  final int id;
  final int academicYearId;
  final int masterClassId;
  final bool isActive;
  const YearClassData({
    required this.id,
    required this.academicYearId,
    required this.masterClassId,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['academic_year_id'] = Variable<int>(academicYearId);
    map['master_class_id'] = Variable<int>(masterClassId);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  YearClassesCompanion toCompanion(bool nullToAbsent) {
    return YearClassesCompanion(
      id: Value(id),
      academicYearId: Value(academicYearId),
      masterClassId: Value(masterClassId),
      isActive: Value(isActive),
    );
  }

  factory YearClassData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return YearClassData(
      id: serializer.fromJson<int>(json['id']),
      academicYearId: serializer.fromJson<int>(json['academicYearId']),
      masterClassId: serializer.fromJson<int>(json['masterClassId']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'academicYearId': serializer.toJson<int>(academicYearId),
      'masterClassId': serializer.toJson<int>(masterClassId),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  YearClassData copyWith({
    int? id,
    int? academicYearId,
    int? masterClassId,
    bool? isActive,
  }) => YearClassData(
    id: id ?? this.id,
    academicYearId: academicYearId ?? this.academicYearId,
    masterClassId: masterClassId ?? this.masterClassId,
    isActive: isActive ?? this.isActive,
  );
  YearClassData copyWithCompanion(YearClassesCompanion data) {
    return YearClassData(
      id: data.id.present ? data.id.value : this.id,
      academicYearId: data.academicYearId.present
          ? data.academicYearId.value
          : this.academicYearId,
      masterClassId: data.masterClassId.present
          ? data.masterClassId.value
          : this.masterClassId,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('YearClassData(')
          ..write('id: $id, ')
          ..write('academicYearId: $academicYearId, ')
          ..write('masterClassId: $masterClassId, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, academicYearId, masterClassId, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is YearClassData &&
          other.id == this.id &&
          other.academicYearId == this.academicYearId &&
          other.masterClassId == this.masterClassId &&
          other.isActive == this.isActive);
}

class YearClassesCompanion extends UpdateCompanion<YearClassData> {
  final Value<int> id;
  final Value<int> academicYearId;
  final Value<int> masterClassId;
  final Value<bool> isActive;
  const YearClassesCompanion({
    this.id = const Value.absent(),
    this.academicYearId = const Value.absent(),
    this.masterClassId = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  YearClassesCompanion.insert({
    this.id = const Value.absent(),
    required int academicYearId,
    required int masterClassId,
    this.isActive = const Value.absent(),
  }) : academicYearId = Value(academicYearId),
       masterClassId = Value(masterClassId);
  static Insertable<YearClassData> custom({
    Expression<int>? id,
    Expression<int>? academicYearId,
    Expression<int>? masterClassId,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (academicYearId != null) 'academic_year_id': academicYearId,
      if (masterClassId != null) 'master_class_id': masterClassId,
      if (isActive != null) 'is_active': isActive,
    });
  }

  YearClassesCompanion copyWith({
    Value<int>? id,
    Value<int>? academicYearId,
    Value<int>? masterClassId,
    Value<bool>? isActive,
  }) {
    return YearClassesCompanion(
      id: id ?? this.id,
      academicYearId: academicYearId ?? this.academicYearId,
      masterClassId: masterClassId ?? this.masterClassId,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (academicYearId.present) {
      map['academic_year_id'] = Variable<int>(academicYearId.value);
    }
    if (masterClassId.present) {
      map['master_class_id'] = Variable<int>(masterClassId.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('YearClassesCompanion(')
          ..write('id: $id, ')
          ..write('academicYearId: $academicYearId, ')
          ..write('masterClassId: $masterClassId, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $SectionsTable extends Sections
    with TableInfo<$SectionsTable, SectionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _yearClassIdMeta = const VerificationMeta(
    'yearClassId',
  );
  @override
  late final GeneratedColumn<int> yearClassId = GeneratedColumn<int>(
    'year_class_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES year_classes (id)',
    ),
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
  @override
  List<GeneratedColumn> get $columns => [id, yearClassId, name, isActive];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sections';
  @override
  VerificationContext validateIntegrity(
    Insertable<SectionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('year_class_id')) {
      context.handle(
        _yearClassIdMeta,
        yearClassId.isAcceptableOrUnknown(
          data['year_class_id']!,
          _yearClassIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_yearClassIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {yearClassId, name},
  ];
  @override
  SectionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SectionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      yearClassId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year_class_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $SectionsTable createAlias(String alias) {
    return $SectionsTable(attachedDatabase, alias);
  }
}

class SectionData extends DataClass implements Insertable<SectionData> {
  final int id;
  final int yearClassId;
  final String name;
  final bool isActive;
  const SectionData({
    required this.id,
    required this.yearClassId,
    required this.name,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['year_class_id'] = Variable<int>(yearClassId);
    map['name'] = Variable<String>(name);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  SectionsCompanion toCompanion(bool nullToAbsent) {
    return SectionsCompanion(
      id: Value(id),
      yearClassId: Value(yearClassId),
      name: Value(name),
      isActive: Value(isActive),
    );
  }

  factory SectionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SectionData(
      id: serializer.fromJson<int>(json['id']),
      yearClassId: serializer.fromJson<int>(json['yearClassId']),
      name: serializer.fromJson<String>(json['name']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'yearClassId': serializer.toJson<int>(yearClassId),
      'name': serializer.toJson<String>(name),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  SectionData copyWith({
    int? id,
    int? yearClassId,
    String? name,
    bool? isActive,
  }) => SectionData(
    id: id ?? this.id,
    yearClassId: yearClassId ?? this.yearClassId,
    name: name ?? this.name,
    isActive: isActive ?? this.isActive,
  );
  SectionData copyWithCompanion(SectionsCompanion data) {
    return SectionData(
      id: data.id.present ? data.id.value : this.id,
      yearClassId: data.yearClassId.present
          ? data.yearClassId.value
          : this.yearClassId,
      name: data.name.present ? data.name.value : this.name,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SectionData(')
          ..write('id: $id, ')
          ..write('yearClassId: $yearClassId, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, yearClassId, name, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SectionData &&
          other.id == this.id &&
          other.yearClassId == this.yearClassId &&
          other.name == this.name &&
          other.isActive == this.isActive);
}

class SectionsCompanion extends UpdateCompanion<SectionData> {
  final Value<int> id;
  final Value<int> yearClassId;
  final Value<String> name;
  final Value<bool> isActive;
  const SectionsCompanion({
    this.id = const Value.absent(),
    this.yearClassId = const Value.absent(),
    this.name = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  SectionsCompanion.insert({
    this.id = const Value.absent(),
    required int yearClassId,
    required String name,
    this.isActive = const Value.absent(),
  }) : yearClassId = Value(yearClassId),
       name = Value(name);
  static Insertable<SectionData> custom({
    Expression<int>? id,
    Expression<int>? yearClassId,
    Expression<String>? name,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (yearClassId != null) 'year_class_id': yearClassId,
      if (name != null) 'name': name,
      if (isActive != null) 'is_active': isActive,
    });
  }

  SectionsCompanion copyWith({
    Value<int>? id,
    Value<int>? yearClassId,
    Value<String>? name,
    Value<bool>? isActive,
  }) {
    return SectionsCompanion(
      id: id ?? this.id,
      yearClassId: yearClassId ?? this.yearClassId,
      name: name ?? this.name,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (yearClassId.present) {
      map['year_class_id'] = Variable<int>(yearClassId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SectionsCompanion(')
          ..write('id: $id, ')
          ..write('yearClassId: $yearClassId, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $YearClassSubjectsTable extends YearClassSubjects
    with TableInfo<$YearClassSubjectsTable, YearClassSubjectData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $YearClassSubjectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _yearClassIdMeta = const VerificationMeta(
    'yearClassId',
  );
  @override
  late final GeneratedColumn<int> yearClassId = GeneratedColumn<int>(
    'year_class_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES year_classes (id)',
    ),
  );
  static const VerificationMeta _masterSubjectIdMeta = const VerificationMeta(
    'masterSubjectId',
  );
  @override
  late final GeneratedColumn<int> masterSubjectId = GeneratedColumn<int>(
    'master_subject_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES master_subjects (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, yearClassId, masterSubjectId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'year_class_subjects';
  @override
  VerificationContext validateIntegrity(
    Insertable<YearClassSubjectData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('year_class_id')) {
      context.handle(
        _yearClassIdMeta,
        yearClassId.isAcceptableOrUnknown(
          data['year_class_id']!,
          _yearClassIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_yearClassIdMeta);
    }
    if (data.containsKey('master_subject_id')) {
      context.handle(
        _masterSubjectIdMeta,
        masterSubjectId.isAcceptableOrUnknown(
          data['master_subject_id']!,
          _masterSubjectIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_masterSubjectIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {yearClassId, masterSubjectId},
  ];
  @override
  YearClassSubjectData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return YearClassSubjectData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      yearClassId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year_class_id'],
      )!,
      masterSubjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}master_subject_id'],
      )!,
    );
  }

  @override
  $YearClassSubjectsTable createAlias(String alias) {
    return $YearClassSubjectsTable(attachedDatabase, alias);
  }
}

class YearClassSubjectData extends DataClass
    implements Insertable<YearClassSubjectData> {
  final int id;
  final int yearClassId;
  final int masterSubjectId;
  const YearClassSubjectData({
    required this.id,
    required this.yearClassId,
    required this.masterSubjectId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['year_class_id'] = Variable<int>(yearClassId);
    map['master_subject_id'] = Variable<int>(masterSubjectId);
    return map;
  }

  YearClassSubjectsCompanion toCompanion(bool nullToAbsent) {
    return YearClassSubjectsCompanion(
      id: Value(id),
      yearClassId: Value(yearClassId),
      masterSubjectId: Value(masterSubjectId),
    );
  }

  factory YearClassSubjectData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return YearClassSubjectData(
      id: serializer.fromJson<int>(json['id']),
      yearClassId: serializer.fromJson<int>(json['yearClassId']),
      masterSubjectId: serializer.fromJson<int>(json['masterSubjectId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'yearClassId': serializer.toJson<int>(yearClassId),
      'masterSubjectId': serializer.toJson<int>(masterSubjectId),
    };
  }

  YearClassSubjectData copyWith({
    int? id,
    int? yearClassId,
    int? masterSubjectId,
  }) => YearClassSubjectData(
    id: id ?? this.id,
    yearClassId: yearClassId ?? this.yearClassId,
    masterSubjectId: masterSubjectId ?? this.masterSubjectId,
  );
  YearClassSubjectData copyWithCompanion(YearClassSubjectsCompanion data) {
    return YearClassSubjectData(
      id: data.id.present ? data.id.value : this.id,
      yearClassId: data.yearClassId.present
          ? data.yearClassId.value
          : this.yearClassId,
      masterSubjectId: data.masterSubjectId.present
          ? data.masterSubjectId.value
          : this.masterSubjectId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('YearClassSubjectData(')
          ..write('id: $id, ')
          ..write('yearClassId: $yearClassId, ')
          ..write('masterSubjectId: $masterSubjectId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, yearClassId, masterSubjectId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is YearClassSubjectData &&
          other.id == this.id &&
          other.yearClassId == this.yearClassId &&
          other.masterSubjectId == this.masterSubjectId);
}

class YearClassSubjectsCompanion extends UpdateCompanion<YearClassSubjectData> {
  final Value<int> id;
  final Value<int> yearClassId;
  final Value<int> masterSubjectId;
  const YearClassSubjectsCompanion({
    this.id = const Value.absent(),
    this.yearClassId = const Value.absent(),
    this.masterSubjectId = const Value.absent(),
  });
  YearClassSubjectsCompanion.insert({
    this.id = const Value.absent(),
    required int yearClassId,
    required int masterSubjectId,
  }) : yearClassId = Value(yearClassId),
       masterSubjectId = Value(masterSubjectId);
  static Insertable<YearClassSubjectData> custom({
    Expression<int>? id,
    Expression<int>? yearClassId,
    Expression<int>? masterSubjectId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (yearClassId != null) 'year_class_id': yearClassId,
      if (masterSubjectId != null) 'master_subject_id': masterSubjectId,
    });
  }

  YearClassSubjectsCompanion copyWith({
    Value<int>? id,
    Value<int>? yearClassId,
    Value<int>? masterSubjectId,
  }) {
    return YearClassSubjectsCompanion(
      id: id ?? this.id,
      yearClassId: yearClassId ?? this.yearClassId,
      masterSubjectId: masterSubjectId ?? this.masterSubjectId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (yearClassId.present) {
      map['year_class_id'] = Variable<int>(yearClassId.value);
    }
    if (masterSubjectId.present) {
      map['master_subject_id'] = Variable<int>(masterSubjectId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('YearClassSubjectsCompanion(')
          ..write('id: $id, ')
          ..write('yearClassId: $yearClassId, ')
          ..write('masterSubjectId: $masterSubjectId')
          ..write(')'))
        .toString();
  }
}

class $StudentsTable extends Students
    with TableInfo<$StudentsTable, StudentsData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _registrationNoMeta = const VerificationMeta(
    'registrationNo',
  );
  @override
  late final GeneratedColumn<String> registrationNo = GeneratedColumn<String>(
    'registration_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _firstNameMeta = const VerificationMeta(
    'firstName',
  );
  @override
  late final GeneratedColumn<String> firstName = GeneratedColumn<String>(
    'first_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastNameMeta = const VerificationMeta(
    'lastName',
  );
  @override
  late final GeneratedColumn<String> lastName = GeneratedColumn<String>(
    'last_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dobMeta = const VerificationMeta('dob');
  @override
  late final GeneratedColumn<DateTime> dob = GeneratedColumn<DateTime>(
    'dob',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    registrationNo,
    firstName,
    lastName,
    dob,
    gender,
    phone,
    address,
    imageUrl,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'students';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentsData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('registration_no')) {
      context.handle(
        _registrationNoMeta,
        registrationNo.isAcceptableOrUnknown(
          data['registration_no']!,
          _registrationNoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_registrationNoMeta);
    }
    if (data.containsKey('first_name')) {
      context.handle(
        _firstNameMeta,
        firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta),
      );
    } else if (isInserting) {
      context.missing(_firstNameMeta);
    }
    if (data.containsKey('last_name')) {
      context.handle(
        _lastNameMeta,
        lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta),
      );
    }
    if (data.containsKey('dob')) {
      context.handle(
        _dobMeta,
        dob.isAcceptableOrUnknown(data['dob']!, _dobMeta),
      );
    } else if (isInserting) {
      context.missing(_dobMeta);
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    } else if (isInserting) {
      context.missing(_genderMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {registrationNo},
  ];
  @override
  StudentsData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentsData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      registrationNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}registration_no'],
      )!,
      firstName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_name'],
      )!,
      lastName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_name'],
      ),
      dob: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}dob'],
      )!,
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $StudentsTable createAlias(String alias) {
    return $StudentsTable(attachedDatabase, alias);
  }
}

class StudentsData extends DataClass implements Insertable<StudentsData> {
  final int id;
  final String registrationNo;
  final String firstName;
  final String? lastName;
  final DateTime dob;
  final String gender;
  final String? phone;
  final String? address;
  final String? imageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  const StudentsData({
    required this.id,
    required this.registrationNo,
    required this.firstName,
    this.lastName,
    required this.dob,
    required this.gender,
    this.phone,
    this.address,
    this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['registration_no'] = Variable<String>(registrationNo);
    map['first_name'] = Variable<String>(firstName);
    if (!nullToAbsent || lastName != null) {
      map['last_name'] = Variable<String>(lastName);
    }
    map['dob'] = Variable<DateTime>(dob);
    map['gender'] = Variable<String>(gender);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  StudentsCompanion toCompanion(bool nullToAbsent) {
    return StudentsCompanion(
      id: Value(id),
      registrationNo: Value(registrationNo),
      firstName: Value(firstName),
      lastName: lastName == null && nullToAbsent
          ? const Value.absent()
          : Value(lastName),
      dob: Value(dob),
      gender: Value(gender),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory StudentsData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentsData(
      id: serializer.fromJson<int>(json['id']),
      registrationNo: serializer.fromJson<String>(json['registrationNo']),
      firstName: serializer.fromJson<String>(json['firstName']),
      lastName: serializer.fromJson<String?>(json['lastName']),
      dob: serializer.fromJson<DateTime>(json['dob']),
      gender: serializer.fromJson<String>(json['gender']),
      phone: serializer.fromJson<String?>(json['phone']),
      address: serializer.fromJson<String?>(json['address']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'registrationNo': serializer.toJson<String>(registrationNo),
      'firstName': serializer.toJson<String>(firstName),
      'lastName': serializer.toJson<String?>(lastName),
      'dob': serializer.toJson<DateTime>(dob),
      'gender': serializer.toJson<String>(gender),
      'phone': serializer.toJson<String?>(phone),
      'address': serializer.toJson<String?>(address),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  StudentsData copyWith({
    int? id,
    String? registrationNo,
    String? firstName,
    Value<String?> lastName = const Value.absent(),
    DateTime? dob,
    String? gender,
    Value<String?> phone = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => StudentsData(
    id: id ?? this.id,
    registrationNo: registrationNo ?? this.registrationNo,
    firstName: firstName ?? this.firstName,
    lastName: lastName.present ? lastName.value : this.lastName,
    dob: dob ?? this.dob,
    gender: gender ?? this.gender,
    phone: phone.present ? phone.value : this.phone,
    address: address.present ? address.value : this.address,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  StudentsData copyWithCompanion(StudentsCompanion data) {
    return StudentsData(
      id: data.id.present ? data.id.value : this.id,
      registrationNo: data.registrationNo.present
          ? data.registrationNo.value
          : this.registrationNo,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      dob: data.dob.present ? data.dob.value : this.dob,
      gender: data.gender.present ? data.gender.value : this.gender,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentsData(')
          ..write('id: $id, ')
          ..write('registrationNo: $registrationNo, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('dob: $dob, ')
          ..write('gender: $gender, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    registrationNo,
    firstName,
    lastName,
    dob,
    gender,
    phone,
    address,
    imageUrl,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentsData &&
          other.id == this.id &&
          other.registrationNo == this.registrationNo &&
          other.firstName == this.firstName &&
          other.lastName == this.lastName &&
          other.dob == this.dob &&
          other.gender == this.gender &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.imageUrl == this.imageUrl &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class StudentsCompanion extends UpdateCompanion<StudentsData> {
  final Value<int> id;
  final Value<String> registrationNo;
  final Value<String> firstName;
  final Value<String?> lastName;
  final Value<DateTime> dob;
  final Value<String> gender;
  final Value<String?> phone;
  final Value<String?> address;
  final Value<String?> imageUrl;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const StudentsCompanion({
    this.id = const Value.absent(),
    this.registrationNo = const Value.absent(),
    this.firstName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.dob = const Value.absent(),
    this.gender = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  StudentsCompanion.insert({
    this.id = const Value.absent(),
    required String registrationNo,
    required String firstName,
    this.lastName = const Value.absent(),
    required DateTime dob,
    required String gender,
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : registrationNo = Value(registrationNo),
       firstName = Value(firstName),
       dob = Value(dob),
       gender = Value(gender);
  static Insertable<StudentsData> custom({
    Expression<int>? id,
    Expression<String>? registrationNo,
    Expression<String>? firstName,
    Expression<String>? lastName,
    Expression<DateTime>? dob,
    Expression<String>? gender,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? imageUrl,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (registrationNo != null) 'registration_no': registrationNo,
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (dob != null) 'dob': dob,
      if (gender != null) 'gender': gender,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (imageUrl != null) 'image_url': imageUrl,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  StudentsCompanion copyWith({
    Value<int>? id,
    Value<String>? registrationNo,
    Value<String>? firstName,
    Value<String?>? lastName,
    Value<DateTime>? dob,
    Value<String>? gender,
    Value<String?>? phone,
    Value<String?>? address,
    Value<String?>? imageUrl,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return StudentsCompanion(
      id: id ?? this.id,
      registrationNo: registrationNo ?? this.registrationNo,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      dob: dob ?? this.dob,
      gender: gender ?? this.gender,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (registrationNo.present) {
      map['registration_no'] = Variable<String>(registrationNo.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (dob.present) {
      map['dob'] = Variable<DateTime>(dob.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentsCompanion(')
          ..write('id: $id, ')
          ..write('registrationNo: $registrationNo, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('dob: $dob, ')
          ..write('gender: $gender, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $StudentEnrollmentsTable extends StudentEnrollments
    with TableInfo<$StudentEnrollmentsTable, StudentsEnrollmentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentEnrollmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<int> studentId = GeneratedColumn<int>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id)',
    ),
  );
  static const VerificationMeta _academicYearIdMeta = const VerificationMeta(
    'academicYearId',
  );
  @override
  late final GeneratedColumn<int> academicYearId = GeneratedColumn<int>(
    'academic_year_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES academic_years (id)',
    ),
  );
  static const VerificationMeta _yearClassIdMeta = const VerificationMeta(
    'yearClassId',
  );
  @override
  late final GeneratedColumn<int> yearClassId = GeneratedColumn<int>(
    'year_class_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES year_classes (id)',
    ),
  );
  static const VerificationMeta _sectionIdMeta = const VerificationMeta(
    'sectionId',
  );
  @override
  late final GeneratedColumn<int> sectionId = GeneratedColumn<int>(
    'section_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sections (id)',
    ),
  );
  static const VerificationMeta _rollNoMeta = const VerificationMeta('rollNo');
  @override
  late final GeneratedColumn<int> rollNo = GeneratedColumn<int>(
    'roll_no',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isPromotedMeta = const VerificationMeta(
    'isPromoted',
  );
  @override
  late final GeneratedColumn<bool> isPromoted = GeneratedColumn<bool>(
    'is_promoted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_promoted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _enrolledAtMeta = const VerificationMeta(
    'enrolledAt',
  );
  @override
  late final GeneratedColumn<DateTime> enrolledAt = GeneratedColumn<DateTime>(
    'enrolled_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    studentId,
    academicYearId,
    yearClassId,
    sectionId,
    rollNo,
    isPromoted,
    enrolledAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student_enrollments';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentsEnrollmentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('academic_year_id')) {
      context.handle(
        _academicYearIdMeta,
        academicYearId.isAcceptableOrUnknown(
          data['academic_year_id']!,
          _academicYearIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_academicYearIdMeta);
    }
    if (data.containsKey('year_class_id')) {
      context.handle(
        _yearClassIdMeta,
        yearClassId.isAcceptableOrUnknown(
          data['year_class_id']!,
          _yearClassIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_yearClassIdMeta);
    }
    if (data.containsKey('section_id')) {
      context.handle(
        _sectionIdMeta,
        sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    if (data.containsKey('roll_no')) {
      context.handle(
        _rollNoMeta,
        rollNo.isAcceptableOrUnknown(data['roll_no']!, _rollNoMeta),
      );
    } else if (isInserting) {
      context.missing(_rollNoMeta);
    }
    if (data.containsKey('is_promoted')) {
      context.handle(
        _isPromotedMeta,
        isPromoted.isAcceptableOrUnknown(data['is_promoted']!, _isPromotedMeta),
      );
    }
    if (data.containsKey('enrolled_at')) {
      context.handle(
        _enrolledAtMeta,
        enrolledAt.isAcceptableOrUnknown(data['enrolled_at']!, _enrolledAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {studentId, academicYearId},
  ];
  @override
  StudentsEnrollmentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentsEnrollmentData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}student_id'],
      )!,
      academicYearId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}academic_year_id'],
      )!,
      yearClassId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year_class_id'],
      )!,
      sectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}section_id'],
      )!,
      rollNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}roll_no'],
      )!,
      isPromoted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_promoted'],
      )!,
      enrolledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}enrolled_at'],
      )!,
    );
  }

  @override
  $StudentEnrollmentsTable createAlias(String alias) {
    return $StudentEnrollmentsTable(attachedDatabase, alias);
  }
}

class StudentsEnrollmentData extends DataClass
    implements Insertable<StudentsEnrollmentData> {
  final int id;
  final int studentId;
  final int academicYearId;
  final int yearClassId;
  final int sectionId;
  final int rollNo;
  final bool isPromoted;
  final DateTime enrolledAt;
  const StudentsEnrollmentData({
    required this.id,
    required this.studentId,
    required this.academicYearId,
    required this.yearClassId,
    required this.sectionId,
    required this.rollNo,
    required this.isPromoted,
    required this.enrolledAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_id'] = Variable<int>(studentId);
    map['academic_year_id'] = Variable<int>(academicYearId);
    map['year_class_id'] = Variable<int>(yearClassId);
    map['section_id'] = Variable<int>(sectionId);
    map['roll_no'] = Variable<int>(rollNo);
    map['is_promoted'] = Variable<bool>(isPromoted);
    map['enrolled_at'] = Variable<DateTime>(enrolledAt);
    return map;
  }

  StudentEnrollmentsCompanion toCompanion(bool nullToAbsent) {
    return StudentEnrollmentsCompanion(
      id: Value(id),
      studentId: Value(studentId),
      academicYearId: Value(academicYearId),
      yearClassId: Value(yearClassId),
      sectionId: Value(sectionId),
      rollNo: Value(rollNo),
      isPromoted: Value(isPromoted),
      enrolledAt: Value(enrolledAt),
    );
  }

  factory StudentsEnrollmentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentsEnrollmentData(
      id: serializer.fromJson<int>(json['id']),
      studentId: serializer.fromJson<int>(json['studentId']),
      academicYearId: serializer.fromJson<int>(json['academicYearId']),
      yearClassId: serializer.fromJson<int>(json['yearClassId']),
      sectionId: serializer.fromJson<int>(json['sectionId']),
      rollNo: serializer.fromJson<int>(json['rollNo']),
      isPromoted: serializer.fromJson<bool>(json['isPromoted']),
      enrolledAt: serializer.fromJson<DateTime>(json['enrolledAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentId': serializer.toJson<int>(studentId),
      'academicYearId': serializer.toJson<int>(academicYearId),
      'yearClassId': serializer.toJson<int>(yearClassId),
      'sectionId': serializer.toJson<int>(sectionId),
      'rollNo': serializer.toJson<int>(rollNo),
      'isPromoted': serializer.toJson<bool>(isPromoted),
      'enrolledAt': serializer.toJson<DateTime>(enrolledAt),
    };
  }

  StudentsEnrollmentData copyWith({
    int? id,
    int? studentId,
    int? academicYearId,
    int? yearClassId,
    int? sectionId,
    int? rollNo,
    bool? isPromoted,
    DateTime? enrolledAt,
  }) => StudentsEnrollmentData(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    academicYearId: academicYearId ?? this.academicYearId,
    yearClassId: yearClassId ?? this.yearClassId,
    sectionId: sectionId ?? this.sectionId,
    rollNo: rollNo ?? this.rollNo,
    isPromoted: isPromoted ?? this.isPromoted,
    enrolledAt: enrolledAt ?? this.enrolledAt,
  );
  StudentsEnrollmentData copyWithCompanion(StudentEnrollmentsCompanion data) {
    return StudentsEnrollmentData(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      academicYearId: data.academicYearId.present
          ? data.academicYearId.value
          : this.academicYearId,
      yearClassId: data.yearClassId.present
          ? data.yearClassId.value
          : this.yearClassId,
      sectionId: data.sectionId.present ? data.sectionId.value : this.sectionId,
      rollNo: data.rollNo.present ? data.rollNo.value : this.rollNo,
      isPromoted: data.isPromoted.present
          ? data.isPromoted.value
          : this.isPromoted,
      enrolledAt: data.enrolledAt.present
          ? data.enrolledAt.value
          : this.enrolledAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentsEnrollmentData(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('academicYearId: $academicYearId, ')
          ..write('yearClassId: $yearClassId, ')
          ..write('sectionId: $sectionId, ')
          ..write('rollNo: $rollNo, ')
          ..write('isPromoted: $isPromoted, ')
          ..write('enrolledAt: $enrolledAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    studentId,
    academicYearId,
    yearClassId,
    sectionId,
    rollNo,
    isPromoted,
    enrolledAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentsEnrollmentData &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.academicYearId == this.academicYearId &&
          other.yearClassId == this.yearClassId &&
          other.sectionId == this.sectionId &&
          other.rollNo == this.rollNo &&
          other.isPromoted == this.isPromoted &&
          other.enrolledAt == this.enrolledAt);
}

class StudentEnrollmentsCompanion
    extends UpdateCompanion<StudentsEnrollmentData> {
  final Value<int> id;
  final Value<int> studentId;
  final Value<int> academicYearId;
  final Value<int> yearClassId;
  final Value<int> sectionId;
  final Value<int> rollNo;
  final Value<bool> isPromoted;
  final Value<DateTime> enrolledAt;
  const StudentEnrollmentsCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.academicYearId = const Value.absent(),
    this.yearClassId = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.rollNo = const Value.absent(),
    this.isPromoted = const Value.absent(),
    this.enrolledAt = const Value.absent(),
  });
  StudentEnrollmentsCompanion.insert({
    this.id = const Value.absent(),
    required int studentId,
    required int academicYearId,
    required int yearClassId,
    required int sectionId,
    required int rollNo,
    this.isPromoted = const Value.absent(),
    this.enrolledAt = const Value.absent(),
  }) : studentId = Value(studentId),
       academicYearId = Value(academicYearId),
       yearClassId = Value(yearClassId),
       sectionId = Value(sectionId),
       rollNo = Value(rollNo);
  static Insertable<StudentsEnrollmentData> custom({
    Expression<int>? id,
    Expression<int>? studentId,
    Expression<int>? academicYearId,
    Expression<int>? yearClassId,
    Expression<int>? sectionId,
    Expression<int>? rollNo,
    Expression<bool>? isPromoted,
    Expression<DateTime>? enrolledAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (academicYearId != null) 'academic_year_id': academicYearId,
      if (yearClassId != null) 'year_class_id': yearClassId,
      if (sectionId != null) 'section_id': sectionId,
      if (rollNo != null) 'roll_no': rollNo,
      if (isPromoted != null) 'is_promoted': isPromoted,
      if (enrolledAt != null) 'enrolled_at': enrolledAt,
    });
  }

  StudentEnrollmentsCompanion copyWith({
    Value<int>? id,
    Value<int>? studentId,
    Value<int>? academicYearId,
    Value<int>? yearClassId,
    Value<int>? sectionId,
    Value<int>? rollNo,
    Value<bool>? isPromoted,
    Value<DateTime>? enrolledAt,
  }) {
    return StudentEnrollmentsCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      academicYearId: academicYearId ?? this.academicYearId,
      yearClassId: yearClassId ?? this.yearClassId,
      sectionId: sectionId ?? this.sectionId,
      rollNo: rollNo ?? this.rollNo,
      isPromoted: isPromoted ?? this.isPromoted,
      enrolledAt: enrolledAt ?? this.enrolledAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<int>(studentId.value);
    }
    if (academicYearId.present) {
      map['academic_year_id'] = Variable<int>(academicYearId.value);
    }
    if (yearClassId.present) {
      map['year_class_id'] = Variable<int>(yearClassId.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<int>(sectionId.value);
    }
    if (rollNo.present) {
      map['roll_no'] = Variable<int>(rollNo.value);
    }
    if (isPromoted.present) {
      map['is_promoted'] = Variable<bool>(isPromoted.value);
    }
    if (enrolledAt.present) {
      map['enrolled_at'] = Variable<DateTime>(enrolledAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentEnrollmentsCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('academicYearId: $academicYearId, ')
          ..write('yearClassId: $yearClassId, ')
          ..write('sectionId: $sectionId, ')
          ..write('rollNo: $rollNo, ')
          ..write('isPromoted: $isPromoted, ')
          ..write('enrolledAt: $enrolledAt')
          ..write(')'))
        .toString();
  }
}

class $FeeTypesTable extends FeeTypes
    with TableInfo<$FeeTypesTable, FeeTypesData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeeTypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fee_types';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeeTypesData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {name},
  ];
  @override
  FeeTypesData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeeTypesData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $FeeTypesTable createAlias(String alias) {
    return $FeeTypesTable(attachedDatabase, alias);
  }
}

class FeeTypesData extends DataClass implements Insertable<FeeTypesData> {
  final int id;
  final String name;
  const FeeTypesData({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  FeeTypesCompanion toCompanion(bool nullToAbsent) {
    return FeeTypesCompanion(id: Value(id), name: Value(name));
  }

  factory FeeTypesData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeeTypesData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  FeeTypesData copyWith({int? id, String? name}) =>
      FeeTypesData(id: id ?? this.id, name: name ?? this.name);
  FeeTypesData copyWithCompanion(FeeTypesCompanion data) {
    return FeeTypesData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeeTypesData(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeeTypesData && other.id == this.id && other.name == this.name);
}

class FeeTypesCompanion extends UpdateCompanion<FeeTypesData> {
  final Value<int> id;
  final Value<String> name;
  const FeeTypesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  FeeTypesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<FeeTypesData> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  FeeTypesCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return FeeTypesCompanion(id: id ?? this.id, name: name ?? this.name);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeeTypesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $FeeStructuresTable extends FeeStructures
    with TableInfo<$FeeStructuresTable, FeeStructuresData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeeStructuresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _academicYearIdMeta = const VerificationMeta(
    'academicYearId',
  );
  @override
  late final GeneratedColumn<int> academicYearId = GeneratedColumn<int>(
    'academic_year_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES academic_years (id)',
    ),
  );
  static const VerificationMeta _yearClassIdMeta = const VerificationMeta(
    'yearClassId',
  );
  @override
  late final GeneratedColumn<int> yearClassId = GeneratedColumn<int>(
    'year_class_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES year_classes (id)',
    ),
  );
  static const VerificationMeta _feeTypeIdMeta = const VerificationMeta(
    'feeTypeId',
  );
  @override
  late final GeneratedColumn<int> feeTypeId = GeneratedColumn<int>(
    'fee_type_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES fee_types (id)',
    ),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isMonthlyMeta = const VerificationMeta(
    'isMonthly',
  );
  @override
  late final GeneratedColumn<bool> isMonthly = GeneratedColumn<bool>(
    'is_monthly',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_monthly" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
    'month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    academicYearId,
    yearClassId,
    feeTypeId,
    amount,
    isMonthly,
    month,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fee_structures';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeeStructuresData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('academic_year_id')) {
      context.handle(
        _academicYearIdMeta,
        academicYearId.isAcceptableOrUnknown(
          data['academic_year_id']!,
          _academicYearIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_academicYearIdMeta);
    }
    if (data.containsKey('year_class_id')) {
      context.handle(
        _yearClassIdMeta,
        yearClassId.isAcceptableOrUnknown(
          data['year_class_id']!,
          _yearClassIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_yearClassIdMeta);
    }
    if (data.containsKey('fee_type_id')) {
      context.handle(
        _feeTypeIdMeta,
        feeTypeId.isAcceptableOrUnknown(data['fee_type_id']!, _feeTypeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_feeTypeIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('is_monthly')) {
      context.handle(
        _isMonthlyMeta,
        isMonthly.isAcceptableOrUnknown(data['is_monthly']!, _isMonthlyMeta),
      );
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FeeStructuresData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeeStructuresData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      academicYearId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}academic_year_id'],
      )!,
      yearClassId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year_class_id'],
      )!,
      feeTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fee_type_id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      isMonthly: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_monthly'],
      )!,
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month'],
      ),
    );
  }

  @override
  $FeeStructuresTable createAlias(String alias) {
    return $FeeStructuresTable(attachedDatabase, alias);
  }
}

class FeeStructuresData extends DataClass
    implements Insertable<FeeStructuresData> {
  final int id;
  final int academicYearId;
  final int yearClassId;
  final int feeTypeId;
  final double amount;
  final bool isMonthly;
  final int? month;
  const FeeStructuresData({
    required this.id,
    required this.academicYearId,
    required this.yearClassId,
    required this.feeTypeId,
    required this.amount,
    required this.isMonthly,
    this.month,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['academic_year_id'] = Variable<int>(academicYearId);
    map['year_class_id'] = Variable<int>(yearClassId);
    map['fee_type_id'] = Variable<int>(feeTypeId);
    map['amount'] = Variable<double>(amount);
    map['is_monthly'] = Variable<bool>(isMonthly);
    if (!nullToAbsent || month != null) {
      map['month'] = Variable<int>(month);
    }
    return map;
  }

  FeeStructuresCompanion toCompanion(bool nullToAbsent) {
    return FeeStructuresCompanion(
      id: Value(id),
      academicYearId: Value(academicYearId),
      yearClassId: Value(yearClassId),
      feeTypeId: Value(feeTypeId),
      amount: Value(amount),
      isMonthly: Value(isMonthly),
      month: month == null && nullToAbsent
          ? const Value.absent()
          : Value(month),
    );
  }

  factory FeeStructuresData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeeStructuresData(
      id: serializer.fromJson<int>(json['id']),
      academicYearId: serializer.fromJson<int>(json['academicYearId']),
      yearClassId: serializer.fromJson<int>(json['yearClassId']),
      feeTypeId: serializer.fromJson<int>(json['feeTypeId']),
      amount: serializer.fromJson<double>(json['amount']),
      isMonthly: serializer.fromJson<bool>(json['isMonthly']),
      month: serializer.fromJson<int?>(json['month']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'academicYearId': serializer.toJson<int>(academicYearId),
      'yearClassId': serializer.toJson<int>(yearClassId),
      'feeTypeId': serializer.toJson<int>(feeTypeId),
      'amount': serializer.toJson<double>(amount),
      'isMonthly': serializer.toJson<bool>(isMonthly),
      'month': serializer.toJson<int?>(month),
    };
  }

  FeeStructuresData copyWith({
    int? id,
    int? academicYearId,
    int? yearClassId,
    int? feeTypeId,
    double? amount,
    bool? isMonthly,
    Value<int?> month = const Value.absent(),
  }) => FeeStructuresData(
    id: id ?? this.id,
    academicYearId: academicYearId ?? this.academicYearId,
    yearClassId: yearClassId ?? this.yearClassId,
    feeTypeId: feeTypeId ?? this.feeTypeId,
    amount: amount ?? this.amount,
    isMonthly: isMonthly ?? this.isMonthly,
    month: month.present ? month.value : this.month,
  );
  FeeStructuresData copyWithCompanion(FeeStructuresCompanion data) {
    return FeeStructuresData(
      id: data.id.present ? data.id.value : this.id,
      academicYearId: data.academicYearId.present
          ? data.academicYearId.value
          : this.academicYearId,
      yearClassId: data.yearClassId.present
          ? data.yearClassId.value
          : this.yearClassId,
      feeTypeId: data.feeTypeId.present ? data.feeTypeId.value : this.feeTypeId,
      amount: data.amount.present ? data.amount.value : this.amount,
      isMonthly: data.isMonthly.present ? data.isMonthly.value : this.isMonthly,
      month: data.month.present ? data.month.value : this.month,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeeStructuresData(')
          ..write('id: $id, ')
          ..write('academicYearId: $academicYearId, ')
          ..write('yearClassId: $yearClassId, ')
          ..write('feeTypeId: $feeTypeId, ')
          ..write('amount: $amount, ')
          ..write('isMonthly: $isMonthly, ')
          ..write('month: $month')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    academicYearId,
    yearClassId,
    feeTypeId,
    amount,
    isMonthly,
    month,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeeStructuresData &&
          other.id == this.id &&
          other.academicYearId == this.academicYearId &&
          other.yearClassId == this.yearClassId &&
          other.feeTypeId == this.feeTypeId &&
          other.amount == this.amount &&
          other.isMonthly == this.isMonthly &&
          other.month == this.month);
}

class FeeStructuresCompanion extends UpdateCompanion<FeeStructuresData> {
  final Value<int> id;
  final Value<int> academicYearId;
  final Value<int> yearClassId;
  final Value<int> feeTypeId;
  final Value<double> amount;
  final Value<bool> isMonthly;
  final Value<int?> month;
  const FeeStructuresCompanion({
    this.id = const Value.absent(),
    this.academicYearId = const Value.absent(),
    this.yearClassId = const Value.absent(),
    this.feeTypeId = const Value.absent(),
    this.amount = const Value.absent(),
    this.isMonthly = const Value.absent(),
    this.month = const Value.absent(),
  });
  FeeStructuresCompanion.insert({
    this.id = const Value.absent(),
    required int academicYearId,
    required int yearClassId,
    required int feeTypeId,
    required double amount,
    this.isMonthly = const Value.absent(),
    this.month = const Value.absent(),
  }) : academicYearId = Value(academicYearId),
       yearClassId = Value(yearClassId),
       feeTypeId = Value(feeTypeId),
       amount = Value(amount);
  static Insertable<FeeStructuresData> custom({
    Expression<int>? id,
    Expression<int>? academicYearId,
    Expression<int>? yearClassId,
    Expression<int>? feeTypeId,
    Expression<double>? amount,
    Expression<bool>? isMonthly,
    Expression<int>? month,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (academicYearId != null) 'academic_year_id': academicYearId,
      if (yearClassId != null) 'year_class_id': yearClassId,
      if (feeTypeId != null) 'fee_type_id': feeTypeId,
      if (amount != null) 'amount': amount,
      if (isMonthly != null) 'is_monthly': isMonthly,
      if (month != null) 'month': month,
    });
  }

  FeeStructuresCompanion copyWith({
    Value<int>? id,
    Value<int>? academicYearId,
    Value<int>? yearClassId,
    Value<int>? feeTypeId,
    Value<double>? amount,
    Value<bool>? isMonthly,
    Value<int?>? month,
  }) {
    return FeeStructuresCompanion(
      id: id ?? this.id,
      academicYearId: academicYearId ?? this.academicYearId,
      yearClassId: yearClassId ?? this.yearClassId,
      feeTypeId: feeTypeId ?? this.feeTypeId,
      amount: amount ?? this.amount,
      isMonthly: isMonthly ?? this.isMonthly,
      month: month ?? this.month,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (academicYearId.present) {
      map['academic_year_id'] = Variable<int>(academicYearId.value);
    }
    if (yearClassId.present) {
      map['year_class_id'] = Variable<int>(yearClassId.value);
    }
    if (feeTypeId.present) {
      map['fee_type_id'] = Variable<int>(feeTypeId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (isMonthly.present) {
      map['is_monthly'] = Variable<bool>(isMonthly.value);
    }
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeeStructuresCompanion(')
          ..write('id: $id, ')
          ..write('academicYearId: $academicYearId, ')
          ..write('yearClassId: $yearClassId, ')
          ..write('feeTypeId: $feeTypeId, ')
          ..write('amount: $amount, ')
          ..write('isMonthly: $isMonthly, ')
          ..write('month: $month')
          ..write(')'))
        .toString();
  }
}

class $StudentFeesTable extends StudentFees
    with TableInfo<$StudentFeesTable, StudentFeesData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentFeesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<int> studentId = GeneratedColumn<int>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id)',
    ),
  );
  static const VerificationMeta _academicYearIdMeta = const VerificationMeta(
    'academicYearId',
  );
  @override
  late final GeneratedColumn<int> academicYearId = GeneratedColumn<int>(
    'academic_year_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES academic_years (id)',
    ),
  );
  static const VerificationMeta _yearClassIdMeta = const VerificationMeta(
    'yearClassId',
  );
  @override
  late final GeneratedColumn<int> yearClassId = GeneratedColumn<int>(
    'year_class_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES year_classes (id)',
    ),
  );
  static const VerificationMeta _feeTypeIdMeta = const VerificationMeta(
    'feeTypeId',
  );
  @override
  late final GeneratedColumn<int> feeTypeId = GeneratedColumn<int>(
    'fee_type_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES fee_types (id)',
    ),
  );
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
    'month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalAmountMeta = const VerificationMeta(
    'totalAmount',
  );
  @override
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
    'total_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidAmountMeta = const VerificationMeta(
    'paidAmount',
  );
  @override
  late final GeneratedColumn<double> paidAmount = GeneratedColumn<double>(
    'paid_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _installmentCountMeta = const VerificationMeta(
    'installmentCount',
  );
  @override
  late final GeneratedColumn<int> installmentCount = GeneratedColumn<int>(
    'installment_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _installmentAmountMeta = const VerificationMeta(
    'installmentAmount',
  );
  @override
  late final GeneratedColumn<double> installmentAmount =
      GeneratedColumn<double>(
        'installment_amount',
        aliasedName,
        true,
        type: DriftSqlType.double,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    studentId,
    academicYearId,
    yearClassId,
    feeTypeId,
    month,
    totalAmount,
    paidAmount,
    installmentCount,
    installmentAmount,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student_fees';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentFeesData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('academic_year_id')) {
      context.handle(
        _academicYearIdMeta,
        academicYearId.isAcceptableOrUnknown(
          data['academic_year_id']!,
          _academicYearIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_academicYearIdMeta);
    }
    if (data.containsKey('year_class_id')) {
      context.handle(
        _yearClassIdMeta,
        yearClassId.isAcceptableOrUnknown(
          data['year_class_id']!,
          _yearClassIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_yearClassIdMeta);
    }
    if (data.containsKey('fee_type_id')) {
      context.handle(
        _feeTypeIdMeta,
        feeTypeId.isAcceptableOrUnknown(data['fee_type_id']!, _feeTypeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_feeTypeIdMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    }
    if (data.containsKey('total_amount')) {
      context.handle(
        _totalAmountMeta,
        totalAmount.isAcceptableOrUnknown(
          data['total_amount']!,
          _totalAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalAmountMeta);
    }
    if (data.containsKey('paid_amount')) {
      context.handle(
        _paidAmountMeta,
        paidAmount.isAcceptableOrUnknown(data['paid_amount']!, _paidAmountMeta),
      );
    }
    if (data.containsKey('installment_count')) {
      context.handle(
        _installmentCountMeta,
        installmentCount.isAcceptableOrUnknown(
          data['installment_count']!,
          _installmentCountMeta,
        ),
      );
    }
    if (data.containsKey('installment_amount')) {
      context.handle(
        _installmentAmountMeta,
        installmentAmount.isAcceptableOrUnknown(
          data['installment_amount']!,
          _installmentAmountMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {studentId, academicYearId, feeTypeId, month},
  ];
  @override
  StudentFeesData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentFeesData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}student_id'],
      )!,
      academicYearId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}academic_year_id'],
      )!,
      yearClassId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year_class_id'],
      )!,
      feeTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fee_type_id'],
      )!,
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month'],
      ),
      totalAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_amount'],
      )!,
      paidAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}paid_amount'],
      )!,
      installmentCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}installment_count'],
      ),
      installmentAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}installment_amount'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $StudentFeesTable createAlias(String alias) {
    return $StudentFeesTable(attachedDatabase, alias);
  }
}

class StudentFeesData extends DataClass implements Insertable<StudentFeesData> {
  final int id;
  final int studentId;
  final int academicYearId;
  final int yearClassId;
  final int feeTypeId;
  final int? month;
  final double totalAmount;
  final double paidAmount;
  final int? installmentCount;
  final double? installmentAmount;
  final DateTime createdAt;
  const StudentFeesData({
    required this.id,
    required this.studentId,
    required this.academicYearId,
    required this.yearClassId,
    required this.feeTypeId,
    this.month,
    required this.totalAmount,
    required this.paidAmount,
    this.installmentCount,
    this.installmentAmount,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_id'] = Variable<int>(studentId);
    map['academic_year_id'] = Variable<int>(academicYearId);
    map['year_class_id'] = Variable<int>(yearClassId);
    map['fee_type_id'] = Variable<int>(feeTypeId);
    if (!nullToAbsent || month != null) {
      map['month'] = Variable<int>(month);
    }
    map['total_amount'] = Variable<double>(totalAmount);
    map['paid_amount'] = Variable<double>(paidAmount);
    if (!nullToAbsent || installmentCount != null) {
      map['installment_count'] = Variable<int>(installmentCount);
    }
    if (!nullToAbsent || installmentAmount != null) {
      map['installment_amount'] = Variable<double>(installmentAmount);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StudentFeesCompanion toCompanion(bool nullToAbsent) {
    return StudentFeesCompanion(
      id: Value(id),
      studentId: Value(studentId),
      academicYearId: Value(academicYearId),
      yearClassId: Value(yearClassId),
      feeTypeId: Value(feeTypeId),
      month: month == null && nullToAbsent
          ? const Value.absent()
          : Value(month),
      totalAmount: Value(totalAmount),
      paidAmount: Value(paidAmount),
      installmentCount: installmentCount == null && nullToAbsent
          ? const Value.absent()
          : Value(installmentCount),
      installmentAmount: installmentAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(installmentAmount),
      createdAt: Value(createdAt),
    );
  }

  factory StudentFeesData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentFeesData(
      id: serializer.fromJson<int>(json['id']),
      studentId: serializer.fromJson<int>(json['studentId']),
      academicYearId: serializer.fromJson<int>(json['academicYearId']),
      yearClassId: serializer.fromJson<int>(json['yearClassId']),
      feeTypeId: serializer.fromJson<int>(json['feeTypeId']),
      month: serializer.fromJson<int?>(json['month']),
      totalAmount: serializer.fromJson<double>(json['totalAmount']),
      paidAmount: serializer.fromJson<double>(json['paidAmount']),
      installmentCount: serializer.fromJson<int?>(json['installmentCount']),
      installmentAmount: serializer.fromJson<double?>(
        json['installmentAmount'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentId': serializer.toJson<int>(studentId),
      'academicYearId': serializer.toJson<int>(academicYearId),
      'yearClassId': serializer.toJson<int>(yearClassId),
      'feeTypeId': serializer.toJson<int>(feeTypeId),
      'month': serializer.toJson<int?>(month),
      'totalAmount': serializer.toJson<double>(totalAmount),
      'paidAmount': serializer.toJson<double>(paidAmount),
      'installmentCount': serializer.toJson<int?>(installmentCount),
      'installmentAmount': serializer.toJson<double?>(installmentAmount),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StudentFeesData copyWith({
    int? id,
    int? studentId,
    int? academicYearId,
    int? yearClassId,
    int? feeTypeId,
    Value<int?> month = const Value.absent(),
    double? totalAmount,
    double? paidAmount,
    Value<int?> installmentCount = const Value.absent(),
    Value<double?> installmentAmount = const Value.absent(),
    DateTime? createdAt,
  }) => StudentFeesData(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    academicYearId: academicYearId ?? this.academicYearId,
    yearClassId: yearClassId ?? this.yearClassId,
    feeTypeId: feeTypeId ?? this.feeTypeId,
    month: month.present ? month.value : this.month,
    totalAmount: totalAmount ?? this.totalAmount,
    paidAmount: paidAmount ?? this.paidAmount,
    installmentCount: installmentCount.present
        ? installmentCount.value
        : this.installmentCount,
    installmentAmount: installmentAmount.present
        ? installmentAmount.value
        : this.installmentAmount,
    createdAt: createdAt ?? this.createdAt,
  );
  StudentFeesData copyWithCompanion(StudentFeesCompanion data) {
    return StudentFeesData(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      academicYearId: data.academicYearId.present
          ? data.academicYearId.value
          : this.academicYearId,
      yearClassId: data.yearClassId.present
          ? data.yearClassId.value
          : this.yearClassId,
      feeTypeId: data.feeTypeId.present ? data.feeTypeId.value : this.feeTypeId,
      month: data.month.present ? data.month.value : this.month,
      totalAmount: data.totalAmount.present
          ? data.totalAmount.value
          : this.totalAmount,
      paidAmount: data.paidAmount.present
          ? data.paidAmount.value
          : this.paidAmount,
      installmentCount: data.installmentCount.present
          ? data.installmentCount.value
          : this.installmentCount,
      installmentAmount: data.installmentAmount.present
          ? data.installmentAmount.value
          : this.installmentAmount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentFeesData(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('academicYearId: $academicYearId, ')
          ..write('yearClassId: $yearClassId, ')
          ..write('feeTypeId: $feeTypeId, ')
          ..write('month: $month, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('installmentCount: $installmentCount, ')
          ..write('installmentAmount: $installmentAmount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    studentId,
    academicYearId,
    yearClassId,
    feeTypeId,
    month,
    totalAmount,
    paidAmount,
    installmentCount,
    installmentAmount,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentFeesData &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.academicYearId == this.academicYearId &&
          other.yearClassId == this.yearClassId &&
          other.feeTypeId == this.feeTypeId &&
          other.month == this.month &&
          other.totalAmount == this.totalAmount &&
          other.paidAmount == this.paidAmount &&
          other.installmentCount == this.installmentCount &&
          other.installmentAmount == this.installmentAmount &&
          other.createdAt == this.createdAt);
}

class StudentFeesCompanion extends UpdateCompanion<StudentFeesData> {
  final Value<int> id;
  final Value<int> studentId;
  final Value<int> academicYearId;
  final Value<int> yearClassId;
  final Value<int> feeTypeId;
  final Value<int?> month;
  final Value<double> totalAmount;
  final Value<double> paidAmount;
  final Value<int?> installmentCount;
  final Value<double?> installmentAmount;
  final Value<DateTime> createdAt;
  const StudentFeesCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.academicYearId = const Value.absent(),
    this.yearClassId = const Value.absent(),
    this.feeTypeId = const Value.absent(),
    this.month = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.paidAmount = const Value.absent(),
    this.installmentCount = const Value.absent(),
    this.installmentAmount = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  StudentFeesCompanion.insert({
    this.id = const Value.absent(),
    required int studentId,
    required int academicYearId,
    required int yearClassId,
    required int feeTypeId,
    this.month = const Value.absent(),
    required double totalAmount,
    this.paidAmount = const Value.absent(),
    this.installmentCount = const Value.absent(),
    this.installmentAmount = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : studentId = Value(studentId),
       academicYearId = Value(academicYearId),
       yearClassId = Value(yearClassId),
       feeTypeId = Value(feeTypeId),
       totalAmount = Value(totalAmount);
  static Insertable<StudentFeesData> custom({
    Expression<int>? id,
    Expression<int>? studentId,
    Expression<int>? academicYearId,
    Expression<int>? yearClassId,
    Expression<int>? feeTypeId,
    Expression<int>? month,
    Expression<double>? totalAmount,
    Expression<double>? paidAmount,
    Expression<int>? installmentCount,
    Expression<double>? installmentAmount,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (academicYearId != null) 'academic_year_id': academicYearId,
      if (yearClassId != null) 'year_class_id': yearClassId,
      if (feeTypeId != null) 'fee_type_id': feeTypeId,
      if (month != null) 'month': month,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (paidAmount != null) 'paid_amount': paidAmount,
      if (installmentCount != null) 'installment_count': installmentCount,
      if (installmentAmount != null) 'installment_amount': installmentAmount,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  StudentFeesCompanion copyWith({
    Value<int>? id,
    Value<int>? studentId,
    Value<int>? academicYearId,
    Value<int>? yearClassId,
    Value<int>? feeTypeId,
    Value<int?>? month,
    Value<double>? totalAmount,
    Value<double>? paidAmount,
    Value<int?>? installmentCount,
    Value<double?>? installmentAmount,
    Value<DateTime>? createdAt,
  }) {
    return StudentFeesCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      academicYearId: academicYearId ?? this.academicYearId,
      yearClassId: yearClassId ?? this.yearClassId,
      feeTypeId: feeTypeId ?? this.feeTypeId,
      month: month ?? this.month,
      totalAmount: totalAmount ?? this.totalAmount,
      paidAmount: paidAmount ?? this.paidAmount,
      installmentCount: installmentCount ?? this.installmentCount,
      installmentAmount: installmentAmount ?? this.installmentAmount,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<int>(studentId.value);
    }
    if (academicYearId.present) {
      map['academic_year_id'] = Variable<int>(academicYearId.value);
    }
    if (yearClassId.present) {
      map['year_class_id'] = Variable<int>(yearClassId.value);
    }
    if (feeTypeId.present) {
      map['fee_type_id'] = Variable<int>(feeTypeId.value);
    }
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (paidAmount.present) {
      map['paid_amount'] = Variable<double>(paidAmount.value);
    }
    if (installmentCount.present) {
      map['installment_count'] = Variable<int>(installmentCount.value);
    }
    if (installmentAmount.present) {
      map['installment_amount'] = Variable<double>(installmentAmount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentFeesCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('academicYearId: $academicYearId, ')
          ..write('yearClassId: $yearClassId, ')
          ..write('feeTypeId: $feeTypeId, ')
          ..write('month: $month, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('installmentCount: $installmentCount, ')
          ..write('installmentAmount: $installmentAmount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ReceiptsTable extends Receipts
    with TableInfo<$ReceiptsTable, ReceiptsData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReceiptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _receiptNoMeta = const VerificationMeta(
    'receiptNo',
  );
  @override
  late final GeneratedColumn<String> receiptNo = GeneratedColumn<String>(
    'receipt_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<int> studentId = GeneratedColumn<int>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id)',
    ),
  );
  static const VerificationMeta _totalAmountMeta = const VerificationMeta(
    'totalAmount',
  );
  @override
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
    'total_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    receiptNo,
    studentId,
    totalAmount,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'receipts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReceiptsData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('receipt_no')) {
      context.handle(
        _receiptNoMeta,
        receiptNo.isAcceptableOrUnknown(data['receipt_no']!, _receiptNoMeta),
      );
    } else if (isInserting) {
      context.missing(_receiptNoMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('total_amount')) {
      context.handle(
        _totalAmountMeta,
        totalAmount.isAcceptableOrUnknown(
          data['total_amount']!,
          _totalAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalAmountMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {receiptNo},
  ];
  @override
  ReceiptsData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReceiptsData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      receiptNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_no'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}student_id'],
      )!,
      totalAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_amount'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ReceiptsTable createAlias(String alias) {
    return $ReceiptsTable(attachedDatabase, alias);
  }
}

class ReceiptsData extends DataClass implements Insertable<ReceiptsData> {
  final int id;
  final String receiptNo;
  final int studentId;
  final double totalAmount;
  final DateTime createdAt;
  const ReceiptsData({
    required this.id,
    required this.receiptNo,
    required this.studentId,
    required this.totalAmount,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['receipt_no'] = Variable<String>(receiptNo);
    map['student_id'] = Variable<int>(studentId);
    map['total_amount'] = Variable<double>(totalAmount);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ReceiptsCompanion toCompanion(bool nullToAbsent) {
    return ReceiptsCompanion(
      id: Value(id),
      receiptNo: Value(receiptNo),
      studentId: Value(studentId),
      totalAmount: Value(totalAmount),
      createdAt: Value(createdAt),
    );
  }

  factory ReceiptsData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReceiptsData(
      id: serializer.fromJson<int>(json['id']),
      receiptNo: serializer.fromJson<String>(json['receiptNo']),
      studentId: serializer.fromJson<int>(json['studentId']),
      totalAmount: serializer.fromJson<double>(json['totalAmount']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'receiptNo': serializer.toJson<String>(receiptNo),
      'studentId': serializer.toJson<int>(studentId),
      'totalAmount': serializer.toJson<double>(totalAmount),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ReceiptsData copyWith({
    int? id,
    String? receiptNo,
    int? studentId,
    double? totalAmount,
    DateTime? createdAt,
  }) => ReceiptsData(
    id: id ?? this.id,
    receiptNo: receiptNo ?? this.receiptNo,
    studentId: studentId ?? this.studentId,
    totalAmount: totalAmount ?? this.totalAmount,
    createdAt: createdAt ?? this.createdAt,
  );
  ReceiptsData copyWithCompanion(ReceiptsCompanion data) {
    return ReceiptsData(
      id: data.id.present ? data.id.value : this.id,
      receiptNo: data.receiptNo.present ? data.receiptNo.value : this.receiptNo,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      totalAmount: data.totalAmount.present
          ? data.totalAmount.value
          : this.totalAmount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReceiptsData(')
          ..write('id: $id, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('studentId: $studentId, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, receiptNo, studentId, totalAmount, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReceiptsData &&
          other.id == this.id &&
          other.receiptNo == this.receiptNo &&
          other.studentId == this.studentId &&
          other.totalAmount == this.totalAmount &&
          other.createdAt == this.createdAt);
}

class ReceiptsCompanion extends UpdateCompanion<ReceiptsData> {
  final Value<int> id;
  final Value<String> receiptNo;
  final Value<int> studentId;
  final Value<double> totalAmount;
  final Value<DateTime> createdAt;
  const ReceiptsCompanion({
    this.id = const Value.absent(),
    this.receiptNo = const Value.absent(),
    this.studentId = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ReceiptsCompanion.insert({
    this.id = const Value.absent(),
    required String receiptNo,
    required int studentId,
    required double totalAmount,
    this.createdAt = const Value.absent(),
  }) : receiptNo = Value(receiptNo),
       studentId = Value(studentId),
       totalAmount = Value(totalAmount);
  static Insertable<ReceiptsData> custom({
    Expression<int>? id,
    Expression<String>? receiptNo,
    Expression<int>? studentId,
    Expression<double>? totalAmount,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (receiptNo != null) 'receipt_no': receiptNo,
      if (studentId != null) 'student_id': studentId,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ReceiptsCompanion copyWith({
    Value<int>? id,
    Value<String>? receiptNo,
    Value<int>? studentId,
    Value<double>? totalAmount,
    Value<DateTime>? createdAt,
  }) {
    return ReceiptsCompanion(
      id: id ?? this.id,
      receiptNo: receiptNo ?? this.receiptNo,
      studentId: studentId ?? this.studentId,
      totalAmount: totalAmount ?? this.totalAmount,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (receiptNo.present) {
      map['receipt_no'] = Variable<String>(receiptNo.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<int>(studentId.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReceiptsCompanion(')
          ..write('id: $id, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('studentId: $studentId, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FeeTransactionsTable extends FeeTransactions
    with TableInfo<$FeeTransactionsTable, FeeTransactionsData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeeTransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _studentFeeIdMeta = const VerificationMeta(
    'studentFeeId',
  );
  @override
  late final GeneratedColumn<int> studentFeeId = GeneratedColumn<int>(
    'student_fee_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES student_fees (id)',
    ),
  );
  static const VerificationMeta _receiptIdMeta = const VerificationMeta(
    'receiptId',
  );
  @override
  late final GeneratedColumn<int> receiptId = GeneratedColumn<int>(
    'receipt_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES receipts (id)',
    ),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentModeMeta = const VerificationMeta(
    'paymentMode',
  );
  @override
  late final GeneratedColumn<String> paymentMode = GeneratedColumn<String>(
    'payment_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<DateTime> paidAt = GeneratedColumn<DateTime>(
    'paid_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    studentFeeId,
    receiptId,
    amount,
    paymentMode,
    paidAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fee_transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeeTransactionsData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_fee_id')) {
      context.handle(
        _studentFeeIdMeta,
        studentFeeId.isAcceptableOrUnknown(
          data['student_fee_id']!,
          _studentFeeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_studentFeeIdMeta);
    }
    if (data.containsKey('receipt_id')) {
      context.handle(
        _receiptIdMeta,
        receiptId.isAcceptableOrUnknown(data['receipt_id']!, _receiptIdMeta),
      );
    } else if (isInserting) {
      context.missing(_receiptIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('payment_mode')) {
      context.handle(
        _paymentModeMeta,
        paymentMode.isAcceptableOrUnknown(
          data['payment_mode']!,
          _paymentModeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentModeMeta);
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FeeTransactionsData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeeTransactionsData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      studentFeeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}student_fee_id'],
      )!,
      receiptId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}receipt_id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      paymentMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_mode'],
      )!,
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paid_at'],
      )!,
    );
  }

  @override
  $FeeTransactionsTable createAlias(String alias) {
    return $FeeTransactionsTable(attachedDatabase, alias);
  }
}

class FeeTransactionsData extends DataClass
    implements Insertable<FeeTransactionsData> {
  final int id;
  final int studentFeeId;
  final int receiptId;
  final double amount;
  final String paymentMode;
  final DateTime paidAt;
  const FeeTransactionsData({
    required this.id,
    required this.studentFeeId,
    required this.receiptId,
    required this.amount,
    required this.paymentMode,
    required this.paidAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_fee_id'] = Variable<int>(studentFeeId);
    map['receipt_id'] = Variable<int>(receiptId);
    map['amount'] = Variable<double>(amount);
    map['payment_mode'] = Variable<String>(paymentMode);
    map['paid_at'] = Variable<DateTime>(paidAt);
    return map;
  }

  FeeTransactionsCompanion toCompanion(bool nullToAbsent) {
    return FeeTransactionsCompanion(
      id: Value(id),
      studentFeeId: Value(studentFeeId),
      receiptId: Value(receiptId),
      amount: Value(amount),
      paymentMode: Value(paymentMode),
      paidAt: Value(paidAt),
    );
  }

  factory FeeTransactionsData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeeTransactionsData(
      id: serializer.fromJson<int>(json['id']),
      studentFeeId: serializer.fromJson<int>(json['studentFeeId']),
      receiptId: serializer.fromJson<int>(json['receiptId']),
      amount: serializer.fromJson<double>(json['amount']),
      paymentMode: serializer.fromJson<String>(json['paymentMode']),
      paidAt: serializer.fromJson<DateTime>(json['paidAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentFeeId': serializer.toJson<int>(studentFeeId),
      'receiptId': serializer.toJson<int>(receiptId),
      'amount': serializer.toJson<double>(amount),
      'paymentMode': serializer.toJson<String>(paymentMode),
      'paidAt': serializer.toJson<DateTime>(paidAt),
    };
  }

  FeeTransactionsData copyWith({
    int? id,
    int? studentFeeId,
    int? receiptId,
    double? amount,
    String? paymentMode,
    DateTime? paidAt,
  }) => FeeTransactionsData(
    id: id ?? this.id,
    studentFeeId: studentFeeId ?? this.studentFeeId,
    receiptId: receiptId ?? this.receiptId,
    amount: amount ?? this.amount,
    paymentMode: paymentMode ?? this.paymentMode,
    paidAt: paidAt ?? this.paidAt,
  );
  FeeTransactionsData copyWithCompanion(FeeTransactionsCompanion data) {
    return FeeTransactionsData(
      id: data.id.present ? data.id.value : this.id,
      studentFeeId: data.studentFeeId.present
          ? data.studentFeeId.value
          : this.studentFeeId,
      receiptId: data.receiptId.present ? data.receiptId.value : this.receiptId,
      amount: data.amount.present ? data.amount.value : this.amount,
      paymentMode: data.paymentMode.present
          ? data.paymentMode.value
          : this.paymentMode,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeeTransactionsData(')
          ..write('id: $id, ')
          ..write('studentFeeId: $studentFeeId, ')
          ..write('receiptId: $receiptId, ')
          ..write('amount: $amount, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('paidAt: $paidAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, studentFeeId, receiptId, amount, paymentMode, paidAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeeTransactionsData &&
          other.id == this.id &&
          other.studentFeeId == this.studentFeeId &&
          other.receiptId == this.receiptId &&
          other.amount == this.amount &&
          other.paymentMode == this.paymentMode &&
          other.paidAt == this.paidAt);
}

class FeeTransactionsCompanion extends UpdateCompanion<FeeTransactionsData> {
  final Value<int> id;
  final Value<int> studentFeeId;
  final Value<int> receiptId;
  final Value<double> amount;
  final Value<String> paymentMode;
  final Value<DateTime> paidAt;
  const FeeTransactionsCompanion({
    this.id = const Value.absent(),
    this.studentFeeId = const Value.absent(),
    this.receiptId = const Value.absent(),
    this.amount = const Value.absent(),
    this.paymentMode = const Value.absent(),
    this.paidAt = const Value.absent(),
  });
  FeeTransactionsCompanion.insert({
    this.id = const Value.absent(),
    required int studentFeeId,
    required int receiptId,
    required double amount,
    required String paymentMode,
    this.paidAt = const Value.absent(),
  }) : studentFeeId = Value(studentFeeId),
       receiptId = Value(receiptId),
       amount = Value(amount),
       paymentMode = Value(paymentMode);
  static Insertable<FeeTransactionsData> custom({
    Expression<int>? id,
    Expression<int>? studentFeeId,
    Expression<int>? receiptId,
    Expression<double>? amount,
    Expression<String>? paymentMode,
    Expression<DateTime>? paidAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentFeeId != null) 'student_fee_id': studentFeeId,
      if (receiptId != null) 'receipt_id': receiptId,
      if (amount != null) 'amount': amount,
      if (paymentMode != null) 'payment_mode': paymentMode,
      if (paidAt != null) 'paid_at': paidAt,
    });
  }

  FeeTransactionsCompanion copyWith({
    Value<int>? id,
    Value<int>? studentFeeId,
    Value<int>? receiptId,
    Value<double>? amount,
    Value<String>? paymentMode,
    Value<DateTime>? paidAt,
  }) {
    return FeeTransactionsCompanion(
      id: id ?? this.id,
      studentFeeId: studentFeeId ?? this.studentFeeId,
      receiptId: receiptId ?? this.receiptId,
      amount: amount ?? this.amount,
      paymentMode: paymentMode ?? this.paymentMode,
      paidAt: paidAt ?? this.paidAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (studentFeeId.present) {
      map['student_fee_id'] = Variable<int>(studentFeeId.value);
    }
    if (receiptId.present) {
      map['receipt_id'] = Variable<int>(receiptId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (paymentMode.present) {
      map['payment_mode'] = Variable<String>(paymentMode.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<DateTime>(paidAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeeTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('studentFeeId: $studentFeeId, ')
          ..write('receiptId: $receiptId, ')
          ..write('amount: $amount, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('paidAt: $paidAt')
          ..write(')'))
        .toString();
  }
}

class $StaffsTable extends Staffs with TableInfo<$StaffsTable, StaffsData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StaffsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _roleIdMeta = const VerificationMeta('roleId');
  @override
  late final GeneratedColumn<int> roleId = GeneratedColumn<int>(
    'role_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES roles (id)',
    ),
  );
  static const VerificationMeta _salaryMeta = const VerificationMeta('salary');
  @override
  late final GeneratedColumn<double> salary = GeneratedColumn<double>(
    'salary',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    roleId,
    salary,
    phone,
    address,
    imageUrl,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'staffs';
  @override
  VerificationContext validateIntegrity(
    Insertable<StaffsData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('role_id')) {
      context.handle(
        _roleIdMeta,
        roleId.isAcceptableOrUnknown(data['role_id']!, _roleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roleIdMeta);
    }
    if (data.containsKey('salary')) {
      context.handle(
        _salaryMeta,
        salary.isAcceptableOrUnknown(data['salary']!, _salaryMeta),
      );
    } else if (isInserting) {
      context.missing(_salaryMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StaffsData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StaffsData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      roleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}role_id'],
      )!,
      salary: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}salary'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $StaffsTable createAlias(String alias) {
    return $StaffsTable(attachedDatabase, alias);
  }
}

class StaffsData extends DataClass implements Insertable<StaffsData> {
  final int id;
  final String name;
  final int roleId;
  final double salary;
  final String? phone;
  final String? address;
  final String? imageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  const StaffsData({
    required this.id,
    required this.name,
    required this.roleId,
    required this.salary,
    this.phone,
    this.address,
    this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['role_id'] = Variable<int>(roleId);
    map['salary'] = Variable<double>(salary);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  StaffsCompanion toCompanion(bool nullToAbsent) {
    return StaffsCompanion(
      id: Value(id),
      name: Value(name),
      roleId: Value(roleId),
      salary: Value(salary),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory StaffsData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StaffsData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      roleId: serializer.fromJson<int>(json['roleId']),
      salary: serializer.fromJson<double>(json['salary']),
      phone: serializer.fromJson<String?>(json['phone']),
      address: serializer.fromJson<String?>(json['address']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'roleId': serializer.toJson<int>(roleId),
      'salary': serializer.toJson<double>(salary),
      'phone': serializer.toJson<String?>(phone),
      'address': serializer.toJson<String?>(address),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  StaffsData copyWith({
    int? id,
    String? name,
    int? roleId,
    double? salary,
    Value<String?> phone = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => StaffsData(
    id: id ?? this.id,
    name: name ?? this.name,
    roleId: roleId ?? this.roleId,
    salary: salary ?? this.salary,
    phone: phone.present ? phone.value : this.phone,
    address: address.present ? address.value : this.address,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  StaffsData copyWithCompanion(StaffsCompanion data) {
    return StaffsData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      roleId: data.roleId.present ? data.roleId.value : this.roleId,
      salary: data.salary.present ? data.salary.value : this.salary,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StaffsData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('roleId: $roleId, ')
          ..write('salary: $salary, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    roleId,
    salary,
    phone,
    address,
    imageUrl,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StaffsData &&
          other.id == this.id &&
          other.name == this.name &&
          other.roleId == this.roleId &&
          other.salary == this.salary &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.imageUrl == this.imageUrl &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class StaffsCompanion extends UpdateCompanion<StaffsData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> roleId;
  final Value<double> salary;
  final Value<String?> phone;
  final Value<String?> address;
  final Value<String?> imageUrl;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const StaffsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.roleId = const Value.absent(),
    this.salary = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  StaffsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int roleId,
    required double salary,
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       roleId = Value(roleId),
       salary = Value(salary);
  static Insertable<StaffsData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? roleId,
    Expression<double>? salary,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? imageUrl,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (roleId != null) 'role_id': roleId,
      if (salary != null) 'salary': salary,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (imageUrl != null) 'image_url': imageUrl,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  StaffsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? roleId,
    Value<double>? salary,
    Value<String?>? phone,
    Value<String?>? address,
    Value<String?>? imageUrl,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return StaffsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      roleId: roleId ?? this.roleId,
      salary: salary ?? this.salary,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (roleId.present) {
      map['role_id'] = Variable<int>(roleId.value);
    }
    if (salary.present) {
      map['salary'] = Variable<double>(salary.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StaffsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('roleId: $roleId, ')
          ..write('salary: $salary, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SalaryRecordsTable extends SalaryRecords
    with TableInfo<$SalaryRecordsTable, SalaryRecordsData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalaryRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _staffIdMeta = const VerificationMeta(
    'staffId',
  );
  @override
  late final GeneratedColumn<int> staffId = GeneratedColumn<int>(
    'staff_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES staffs (id)',
    ),
  );
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
    'month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalSalaryMeta = const VerificationMeta(
    'totalSalary',
  );
  @override
  late final GeneratedColumn<double> totalSalary = GeneratedColumn<double>(
    'total_salary',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidAmountMeta = const VerificationMeta(
    'paidAmount',
  );
  @override
  late final GeneratedColumn<double> paidAmount = GeneratedColumn<double>(
    'paid_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    staffId,
    month,
    totalSalary,
    paidAmount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'salary_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<SalaryRecordsData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('staff_id')) {
      context.handle(
        _staffIdMeta,
        staffId.isAcceptableOrUnknown(data['staff_id']!, _staffIdMeta),
      );
    } else if (isInserting) {
      context.missing(_staffIdMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('total_salary')) {
      context.handle(
        _totalSalaryMeta,
        totalSalary.isAcceptableOrUnknown(
          data['total_salary']!,
          _totalSalaryMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalSalaryMeta);
    }
    if (data.containsKey('paid_amount')) {
      context.handle(
        _paidAmountMeta,
        paidAmount.isAcceptableOrUnknown(data['paid_amount']!, _paidAmountMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {staffId, month},
  ];
  @override
  SalaryRecordsData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalaryRecordsData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      staffId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}staff_id'],
      )!,
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month'],
      )!,
      totalSalary: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_salary'],
      )!,
      paidAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}paid_amount'],
      )!,
    );
  }

  @override
  $SalaryRecordsTable createAlias(String alias) {
    return $SalaryRecordsTable(attachedDatabase, alias);
  }
}

class SalaryRecordsData extends DataClass
    implements Insertable<SalaryRecordsData> {
  final int id;
  final int staffId;
  final int month;
  final double totalSalary;
  final double paidAmount;
  const SalaryRecordsData({
    required this.id,
    required this.staffId,
    required this.month,
    required this.totalSalary,
    required this.paidAmount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['staff_id'] = Variable<int>(staffId);
    map['month'] = Variable<int>(month);
    map['total_salary'] = Variable<double>(totalSalary);
    map['paid_amount'] = Variable<double>(paidAmount);
    return map;
  }

  SalaryRecordsCompanion toCompanion(bool nullToAbsent) {
    return SalaryRecordsCompanion(
      id: Value(id),
      staffId: Value(staffId),
      month: Value(month),
      totalSalary: Value(totalSalary),
      paidAmount: Value(paidAmount),
    );
  }

  factory SalaryRecordsData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SalaryRecordsData(
      id: serializer.fromJson<int>(json['id']),
      staffId: serializer.fromJson<int>(json['staffId']),
      month: serializer.fromJson<int>(json['month']),
      totalSalary: serializer.fromJson<double>(json['totalSalary']),
      paidAmount: serializer.fromJson<double>(json['paidAmount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'staffId': serializer.toJson<int>(staffId),
      'month': serializer.toJson<int>(month),
      'totalSalary': serializer.toJson<double>(totalSalary),
      'paidAmount': serializer.toJson<double>(paidAmount),
    };
  }

  SalaryRecordsData copyWith({
    int? id,
    int? staffId,
    int? month,
    double? totalSalary,
    double? paidAmount,
  }) => SalaryRecordsData(
    id: id ?? this.id,
    staffId: staffId ?? this.staffId,
    month: month ?? this.month,
    totalSalary: totalSalary ?? this.totalSalary,
    paidAmount: paidAmount ?? this.paidAmount,
  );
  SalaryRecordsData copyWithCompanion(SalaryRecordsCompanion data) {
    return SalaryRecordsData(
      id: data.id.present ? data.id.value : this.id,
      staffId: data.staffId.present ? data.staffId.value : this.staffId,
      month: data.month.present ? data.month.value : this.month,
      totalSalary: data.totalSalary.present
          ? data.totalSalary.value
          : this.totalSalary,
      paidAmount: data.paidAmount.present
          ? data.paidAmount.value
          : this.paidAmount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SalaryRecordsData(')
          ..write('id: $id, ')
          ..write('staffId: $staffId, ')
          ..write('month: $month, ')
          ..write('totalSalary: $totalSalary, ')
          ..write('paidAmount: $paidAmount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, staffId, month, totalSalary, paidAmount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SalaryRecordsData &&
          other.id == this.id &&
          other.staffId == this.staffId &&
          other.month == this.month &&
          other.totalSalary == this.totalSalary &&
          other.paidAmount == this.paidAmount);
}

class SalaryRecordsCompanion extends UpdateCompanion<SalaryRecordsData> {
  final Value<int> id;
  final Value<int> staffId;
  final Value<int> month;
  final Value<double> totalSalary;
  final Value<double> paidAmount;
  const SalaryRecordsCompanion({
    this.id = const Value.absent(),
    this.staffId = const Value.absent(),
    this.month = const Value.absent(),
    this.totalSalary = const Value.absent(),
    this.paidAmount = const Value.absent(),
  });
  SalaryRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int staffId,
    required int month,
    required double totalSalary,
    this.paidAmount = const Value.absent(),
  }) : staffId = Value(staffId),
       month = Value(month),
       totalSalary = Value(totalSalary);
  static Insertable<SalaryRecordsData> custom({
    Expression<int>? id,
    Expression<int>? staffId,
    Expression<int>? month,
    Expression<double>? totalSalary,
    Expression<double>? paidAmount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (staffId != null) 'staff_id': staffId,
      if (month != null) 'month': month,
      if (totalSalary != null) 'total_salary': totalSalary,
      if (paidAmount != null) 'paid_amount': paidAmount,
    });
  }

  SalaryRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? staffId,
    Value<int>? month,
    Value<double>? totalSalary,
    Value<double>? paidAmount,
  }) {
    return SalaryRecordsCompanion(
      id: id ?? this.id,
      staffId: staffId ?? this.staffId,
      month: month ?? this.month,
      totalSalary: totalSalary ?? this.totalSalary,
      paidAmount: paidAmount ?? this.paidAmount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (staffId.present) {
      map['staff_id'] = Variable<int>(staffId.value);
    }
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    if (totalSalary.present) {
      map['total_salary'] = Variable<double>(totalSalary.value);
    }
    if (paidAmount.present) {
      map['paid_amount'] = Variable<double>(paidAmount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalaryRecordsCompanion(')
          ..write('id: $id, ')
          ..write('staffId: $staffId, ')
          ..write('month: $month, ')
          ..write('totalSalary: $totalSalary, ')
          ..write('paidAmount: $paidAmount')
          ..write(')'))
        .toString();
  }
}

class $SalaryPaymentsTable extends SalaryPayments
    with TableInfo<$SalaryPaymentsTable, SalaryPaymentsData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalaryPaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _salaryRecordIdMeta = const VerificationMeta(
    'salaryRecordId',
  );
  @override
  late final GeneratedColumn<int> salaryRecordId = GeneratedColumn<int>(
    'salary_record_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES salary_records (id)',
    ),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<DateTime> paidAt = GeneratedColumn<DateTime>(
    'paid_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, salaryRecordId, amount, paidAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'salary_payments';
  @override
  VerificationContext validateIntegrity(
    Insertable<SalaryPaymentsData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('salary_record_id')) {
      context.handle(
        _salaryRecordIdMeta,
        salaryRecordId.isAcceptableOrUnknown(
          data['salary_record_id']!,
          _salaryRecordIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_salaryRecordIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SalaryPaymentsData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalaryPaymentsData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      salaryRecordId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}salary_record_id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paid_at'],
      )!,
    );
  }

  @override
  $SalaryPaymentsTable createAlias(String alias) {
    return $SalaryPaymentsTable(attachedDatabase, alias);
  }
}

class SalaryPaymentsData extends DataClass
    implements Insertable<SalaryPaymentsData> {
  final int id;
  final int salaryRecordId;
  final double amount;
  final DateTime paidAt;
  const SalaryPaymentsData({
    required this.id,
    required this.salaryRecordId,
    required this.amount,
    required this.paidAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['salary_record_id'] = Variable<int>(salaryRecordId);
    map['amount'] = Variable<double>(amount);
    map['paid_at'] = Variable<DateTime>(paidAt);
    return map;
  }

  SalaryPaymentsCompanion toCompanion(bool nullToAbsent) {
    return SalaryPaymentsCompanion(
      id: Value(id),
      salaryRecordId: Value(salaryRecordId),
      amount: Value(amount),
      paidAt: Value(paidAt),
    );
  }

  factory SalaryPaymentsData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SalaryPaymentsData(
      id: serializer.fromJson<int>(json['id']),
      salaryRecordId: serializer.fromJson<int>(json['salaryRecordId']),
      amount: serializer.fromJson<double>(json['amount']),
      paidAt: serializer.fromJson<DateTime>(json['paidAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'salaryRecordId': serializer.toJson<int>(salaryRecordId),
      'amount': serializer.toJson<double>(amount),
      'paidAt': serializer.toJson<DateTime>(paidAt),
    };
  }

  SalaryPaymentsData copyWith({
    int? id,
    int? salaryRecordId,
    double? amount,
    DateTime? paidAt,
  }) => SalaryPaymentsData(
    id: id ?? this.id,
    salaryRecordId: salaryRecordId ?? this.salaryRecordId,
    amount: amount ?? this.amount,
    paidAt: paidAt ?? this.paidAt,
  );
  SalaryPaymentsData copyWithCompanion(SalaryPaymentsCompanion data) {
    return SalaryPaymentsData(
      id: data.id.present ? data.id.value : this.id,
      salaryRecordId: data.salaryRecordId.present
          ? data.salaryRecordId.value
          : this.salaryRecordId,
      amount: data.amount.present ? data.amount.value : this.amount,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SalaryPaymentsData(')
          ..write('id: $id, ')
          ..write('salaryRecordId: $salaryRecordId, ')
          ..write('amount: $amount, ')
          ..write('paidAt: $paidAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, salaryRecordId, amount, paidAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SalaryPaymentsData &&
          other.id == this.id &&
          other.salaryRecordId == this.salaryRecordId &&
          other.amount == this.amount &&
          other.paidAt == this.paidAt);
}

class SalaryPaymentsCompanion extends UpdateCompanion<SalaryPaymentsData> {
  final Value<int> id;
  final Value<int> salaryRecordId;
  final Value<double> amount;
  final Value<DateTime> paidAt;
  const SalaryPaymentsCompanion({
    this.id = const Value.absent(),
    this.salaryRecordId = const Value.absent(),
    this.amount = const Value.absent(),
    this.paidAt = const Value.absent(),
  });
  SalaryPaymentsCompanion.insert({
    this.id = const Value.absent(),
    required int salaryRecordId,
    required double amount,
    this.paidAt = const Value.absent(),
  }) : salaryRecordId = Value(salaryRecordId),
       amount = Value(amount);
  static Insertable<SalaryPaymentsData> custom({
    Expression<int>? id,
    Expression<int>? salaryRecordId,
    Expression<double>? amount,
    Expression<DateTime>? paidAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (salaryRecordId != null) 'salary_record_id': salaryRecordId,
      if (amount != null) 'amount': amount,
      if (paidAt != null) 'paid_at': paidAt,
    });
  }

  SalaryPaymentsCompanion copyWith({
    Value<int>? id,
    Value<int>? salaryRecordId,
    Value<double>? amount,
    Value<DateTime>? paidAt,
  }) {
    return SalaryPaymentsCompanion(
      id: id ?? this.id,
      salaryRecordId: salaryRecordId ?? this.salaryRecordId,
      amount: amount ?? this.amount,
      paidAt: paidAt ?? this.paidAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (salaryRecordId.present) {
      map['salary_record_id'] = Variable<int>(salaryRecordId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<DateTime>(paidAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalaryPaymentsCompanion(')
          ..write('id: $id, ')
          ..write('salaryRecordId: $salaryRecordId, ')
          ..write('amount: $amount, ')
          ..write('paidAt: $paidAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SchoolsTable schools = $SchoolsTable(this);
  late final $RolesTable roles = $RolesTable(this);
  late final $AcademicYearsTable academicYears = $AcademicYearsTable(this);
  late final $MasterClassesTable masterClasses = $MasterClassesTable(this);
  late final $MasterSubjectsTable masterSubjects = $MasterSubjectsTable(this);
  late final $YearClassesTable yearClasses = $YearClassesTable(this);
  late final $SectionsTable sections = $SectionsTable(this);
  late final $YearClassSubjectsTable yearClassSubjects =
      $YearClassSubjectsTable(this);
  late final $StudentsTable students = $StudentsTable(this);
  late final $StudentEnrollmentsTable studentEnrollments =
      $StudentEnrollmentsTable(this);
  late final $FeeTypesTable feeTypes = $FeeTypesTable(this);
  late final $FeeStructuresTable feeStructures = $FeeStructuresTable(this);
  late final $StudentFeesTable studentFees = $StudentFeesTable(this);
  late final $ReceiptsTable receipts = $ReceiptsTable(this);
  late final $FeeTransactionsTable feeTransactions = $FeeTransactionsTable(
    this,
  );
  late final $StaffsTable staffs = $StaffsTable(this);
  late final $SalaryRecordsTable salaryRecords = $SalaryRecordsTable(this);
  late final $SalaryPaymentsTable salaryPayments = $SalaryPaymentsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    schools,
    roles,
    academicYears,
    masterClasses,
    masterSubjects,
    yearClasses,
    sections,
    yearClassSubjects,
    students,
    studentEnrollments,
    feeTypes,
    feeStructures,
    studentFees,
    receipts,
    feeTransactions,
    staffs,
    salaryRecords,
    salaryPayments,
  ];
}

typedef $$SchoolsTableCreateCompanionBuilder =
    SchoolsCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> address,
      Value<String?> phone,
      Value<String?> logoPath,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$SchoolsTableUpdateCompanionBuilder =
    SchoolsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> address,
      Value<String?> phone,
      Value<String?> logoPath,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$SchoolsTableFilterComposer
    extends Composer<_$AppDatabase, $SchoolsTable> {
  $$SchoolsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoPath => $composableBuilder(
    column: $table.logoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SchoolsTableOrderingComposer
    extends Composer<_$AppDatabase, $SchoolsTable> {
  $$SchoolsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoPath => $composableBuilder(
    column: $table.logoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SchoolsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SchoolsTable> {
  $$SchoolsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get logoPath =>
      $composableBuilder(column: $table.logoPath, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SchoolsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SchoolsTable,
          SchoolsData,
          $$SchoolsTableFilterComposer,
          $$SchoolsTableOrderingComposer,
          $$SchoolsTableAnnotationComposer,
          $$SchoolsTableCreateCompanionBuilder,
          $$SchoolsTableUpdateCompanionBuilder,
          (
            SchoolsData,
            BaseReferences<_$AppDatabase, $SchoolsTable, SchoolsData>,
          ),
          SchoolsData,
          PrefetchHooks Function()
        > {
  $$SchoolsTableTableManager(_$AppDatabase db, $SchoolsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SchoolsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SchoolsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SchoolsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> logoPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SchoolsCompanion(
                id: id,
                name: name,
                address: address,
                phone: phone,
                logoPath: logoPath,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> address = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> logoPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SchoolsCompanion.insert(
                id: id,
                name: name,
                address: address,
                phone: phone,
                logoPath: logoPath,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SchoolsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SchoolsTable,
      SchoolsData,
      $$SchoolsTableFilterComposer,
      $$SchoolsTableOrderingComposer,
      $$SchoolsTableAnnotationComposer,
      $$SchoolsTableCreateCompanionBuilder,
      $$SchoolsTableUpdateCompanionBuilder,
      (SchoolsData, BaseReferences<_$AppDatabase, $SchoolsTable, SchoolsData>),
      SchoolsData,
      PrefetchHooks Function()
    >;
typedef $$RolesTableCreateCompanionBuilder =
    RolesCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> description,
      Value<DateTime> createdAt,
    });
typedef $$RolesTableUpdateCompanionBuilder =
    RolesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> description,
      Value<DateTime> createdAt,
    });

final class $$RolesTableReferences
    extends BaseReferences<_$AppDatabase, $RolesTable, RolesData> {
  $$RolesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$StaffsTable, List<StaffsData>> _staffsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.staffs,
    aliasName: $_aliasNameGenerator(db.roles.id, db.staffs.roleId),
  );

  $$StaffsTableProcessedTableManager get staffsRefs {
    final manager = $$StaffsTableTableManager(
      $_db,
      $_db.staffs,
    ).filter((f) => f.roleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_staffsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RolesTableFilterComposer extends Composer<_$AppDatabase, $RolesTable> {
  $$RolesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> staffsRefs(
    Expression<bool> Function($$StaffsTableFilterComposer f) f,
  ) {
    final $$StaffsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.staffs,
      getReferencedColumn: (t) => t.roleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StaffsTableFilterComposer(
            $db: $db,
            $table: $db.staffs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RolesTableOrderingComposer
    extends Composer<_$AppDatabase, $RolesTable> {
  $$RolesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RolesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RolesTable> {
  $$RolesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> staffsRefs<T extends Object>(
    Expression<T> Function($$StaffsTableAnnotationComposer a) f,
  ) {
    final $$StaffsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.staffs,
      getReferencedColumn: (t) => t.roleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StaffsTableAnnotationComposer(
            $db: $db,
            $table: $db.staffs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RolesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RolesTable,
          RolesData,
          $$RolesTableFilterComposer,
          $$RolesTableOrderingComposer,
          $$RolesTableAnnotationComposer,
          $$RolesTableCreateCompanionBuilder,
          $$RolesTableUpdateCompanionBuilder,
          (RolesData, $$RolesTableReferences),
          RolesData,
          PrefetchHooks Function({bool staffsRefs})
        > {
  $$RolesTableTableManager(_$AppDatabase db, $RolesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RolesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RolesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RolesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => RolesCompanion(
                id: id,
                name: name,
                description: description,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> description = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => RolesCompanion.insert(
                id: id,
                name: name,
                description: description,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$RolesTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({staffsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (staffsRefs) db.staffs],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (staffsRefs)
                    await $_getPrefetchedData<
                      RolesData,
                      $RolesTable,
                      StaffsData
                    >(
                      currentTable: table,
                      referencedTable: $$RolesTableReferences._staffsRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$RolesTableReferences(db, table, p0).staffsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.roleId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RolesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RolesTable,
      RolesData,
      $$RolesTableFilterComposer,
      $$RolesTableOrderingComposer,
      $$RolesTableAnnotationComposer,
      $$RolesTableCreateCompanionBuilder,
      $$RolesTableUpdateCompanionBuilder,
      (RolesData, $$RolesTableReferences),
      RolesData,
      PrefetchHooks Function({bool staffsRefs})
    >;
typedef $$AcademicYearsTableCreateCompanionBuilder =
    AcademicYearsCompanion Function({
      Value<int> id,
      required String name,
      required DateTime startDate,
      required DateTime endDate,
      Value<bool> isActive,
      Value<bool> isClosed,
    });
typedef $$AcademicYearsTableUpdateCompanionBuilder =
    AcademicYearsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<bool> isActive,
      Value<bool> isClosed,
    });

final class $$AcademicYearsTableReferences
    extends
        BaseReferences<_$AppDatabase, $AcademicYearsTable, AcademicYearData> {
  $$AcademicYearsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$YearClassesTable, List<YearClassData>>
  _yearClassesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.yearClasses,
    aliasName: $_aliasNameGenerator(
      db.academicYears.id,
      db.yearClasses.academicYearId,
    ),
  );

  $$YearClassesTableProcessedTableManager get yearClassesRefs {
    final manager = $$YearClassesTableTableManager(
      $_db,
      $_db.yearClasses,
    ).filter((f) => f.academicYearId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_yearClassesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $StudentEnrollmentsTable,
    List<StudentsEnrollmentData>
  >
  _studentEnrollmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.studentEnrollments,
        aliasName: $_aliasNameGenerator(
          db.academicYears.id,
          db.studentEnrollments.academicYearId,
        ),
      );

  $$StudentEnrollmentsTableProcessedTableManager get studentEnrollmentsRefs {
    final manager = $$StudentEnrollmentsTableTableManager(
      $_db,
      $_db.studentEnrollments,
    ).filter((f) => f.academicYearId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _studentEnrollmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FeeStructuresTable, List<FeeStructuresData>>
  _feeStructuresRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.feeStructures,
    aliasName: $_aliasNameGenerator(
      db.academicYears.id,
      db.feeStructures.academicYearId,
    ),
  );

  $$FeeStructuresTableProcessedTableManager get feeStructuresRefs {
    final manager = $$FeeStructuresTableTableManager(
      $_db,
      $_db.feeStructures,
    ).filter((f) => f.academicYearId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_feeStructuresRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StudentFeesTable, List<StudentFeesData>>
  _studentFeesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.studentFees,
    aliasName: $_aliasNameGenerator(
      db.academicYears.id,
      db.studentFees.academicYearId,
    ),
  );

  $$StudentFeesTableProcessedTableManager get studentFeesRefs {
    final manager = $$StudentFeesTableTableManager(
      $_db,
      $_db.studentFees,
    ).filter((f) => f.academicYearId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_studentFeesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AcademicYearsTableFilterComposer
    extends Composer<_$AppDatabase, $AcademicYearsTable> {
  $$AcademicYearsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isClosed => $composableBuilder(
    column: $table.isClosed,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> yearClassesRefs(
    Expression<bool> Function($$YearClassesTableFilterComposer f) f,
  ) {
    final $$YearClassesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.academicYearId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableFilterComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> studentEnrollmentsRefs(
    Expression<bool> Function($$StudentEnrollmentsTableFilterComposer f) f,
  ) {
    final $$StudentEnrollmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentEnrollments,
      getReferencedColumn: (t) => t.academicYearId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentEnrollmentsTableFilterComposer(
            $db: $db,
            $table: $db.studentEnrollments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> feeStructuresRefs(
    Expression<bool> Function($$FeeStructuresTableFilterComposer f) f,
  ) {
    final $$FeeStructuresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feeStructures,
      getReferencedColumn: (t) => t.academicYearId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeStructuresTableFilterComposer(
            $db: $db,
            $table: $db.feeStructures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> studentFeesRefs(
    Expression<bool> Function($$StudentFeesTableFilterComposer f) f,
  ) {
    final $$StudentFeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentFees,
      getReferencedColumn: (t) => t.academicYearId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentFeesTableFilterComposer(
            $db: $db,
            $table: $db.studentFees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AcademicYearsTableOrderingComposer
    extends Composer<_$AppDatabase, $AcademicYearsTable> {
  $$AcademicYearsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isClosed => $composableBuilder(
    column: $table.isClosed,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademicYearsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcademicYearsTable> {
  $$AcademicYearsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<bool> get isClosed =>
      $composableBuilder(column: $table.isClosed, builder: (column) => column);

  Expression<T> yearClassesRefs<T extends Object>(
    Expression<T> Function($$YearClassesTableAnnotationComposer a) f,
  ) {
    final $$YearClassesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.academicYearId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableAnnotationComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> studentEnrollmentsRefs<T extends Object>(
    Expression<T> Function($$StudentEnrollmentsTableAnnotationComposer a) f,
  ) {
    final $$StudentEnrollmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.studentEnrollments,
          getReferencedColumn: (t) => t.academicYearId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StudentEnrollmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.studentEnrollments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> feeStructuresRefs<T extends Object>(
    Expression<T> Function($$FeeStructuresTableAnnotationComposer a) f,
  ) {
    final $$FeeStructuresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feeStructures,
      getReferencedColumn: (t) => t.academicYearId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeStructuresTableAnnotationComposer(
            $db: $db,
            $table: $db.feeStructures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> studentFeesRefs<T extends Object>(
    Expression<T> Function($$StudentFeesTableAnnotationComposer a) f,
  ) {
    final $$StudentFeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentFees,
      getReferencedColumn: (t) => t.academicYearId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentFeesTableAnnotationComposer(
            $db: $db,
            $table: $db.studentFees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AcademicYearsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcademicYearsTable,
          AcademicYearData,
          $$AcademicYearsTableFilterComposer,
          $$AcademicYearsTableOrderingComposer,
          $$AcademicYearsTableAnnotationComposer,
          $$AcademicYearsTableCreateCompanionBuilder,
          $$AcademicYearsTableUpdateCompanionBuilder,
          (AcademicYearData, $$AcademicYearsTableReferences),
          AcademicYearData,
          PrefetchHooks Function({
            bool yearClassesRefs,
            bool studentEnrollmentsRefs,
            bool feeStructuresRefs,
            bool studentFeesRefs,
          })
        > {
  $$AcademicYearsTableTableManager(_$AppDatabase db, $AcademicYearsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicYearsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademicYearsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcademicYearsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isClosed = const Value.absent(),
              }) => AcademicYearsCompanion(
                id: id,
                name: name,
                startDate: startDate,
                endDate: endDate,
                isActive: isActive,
                isClosed: isClosed,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime startDate,
                required DateTime endDate,
                Value<bool> isActive = const Value.absent(),
                Value<bool> isClosed = const Value.absent(),
              }) => AcademicYearsCompanion.insert(
                id: id,
                name: name,
                startDate: startDate,
                endDate: endDate,
                isActive: isActive,
                isClosed: isClosed,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AcademicYearsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                yearClassesRefs = false,
                studentEnrollmentsRefs = false,
                feeStructuresRefs = false,
                studentFeesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (yearClassesRefs) db.yearClasses,
                    if (studentEnrollmentsRefs) db.studentEnrollments,
                    if (feeStructuresRefs) db.feeStructures,
                    if (studentFeesRefs) db.studentFees,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (yearClassesRefs)
                        await $_getPrefetchedData<
                          AcademicYearData,
                          $AcademicYearsTable,
                          YearClassData
                        >(
                          currentTable: table,
                          referencedTable: $$AcademicYearsTableReferences
                              ._yearClassesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AcademicYearsTableReferences(
                                db,
                                table,
                                p0,
                              ).yearClassesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.academicYearId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (studentEnrollmentsRefs)
                        await $_getPrefetchedData<
                          AcademicYearData,
                          $AcademicYearsTable,
                          StudentsEnrollmentData
                        >(
                          currentTable: table,
                          referencedTable: $$AcademicYearsTableReferences
                              ._studentEnrollmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AcademicYearsTableReferences(
                                db,
                                table,
                                p0,
                              ).studentEnrollmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.academicYearId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (feeStructuresRefs)
                        await $_getPrefetchedData<
                          AcademicYearData,
                          $AcademicYearsTable,
                          FeeStructuresData
                        >(
                          currentTable: table,
                          referencedTable: $$AcademicYearsTableReferences
                              ._feeStructuresRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AcademicYearsTableReferences(
                                db,
                                table,
                                p0,
                              ).feeStructuresRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.academicYearId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (studentFeesRefs)
                        await $_getPrefetchedData<
                          AcademicYearData,
                          $AcademicYearsTable,
                          StudentFeesData
                        >(
                          currentTable: table,
                          referencedTable: $$AcademicYearsTableReferences
                              ._studentFeesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AcademicYearsTableReferences(
                                db,
                                table,
                                p0,
                              ).studentFeesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.academicYearId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AcademicYearsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcademicYearsTable,
      AcademicYearData,
      $$AcademicYearsTableFilterComposer,
      $$AcademicYearsTableOrderingComposer,
      $$AcademicYearsTableAnnotationComposer,
      $$AcademicYearsTableCreateCompanionBuilder,
      $$AcademicYearsTableUpdateCompanionBuilder,
      (AcademicYearData, $$AcademicYearsTableReferences),
      AcademicYearData,
      PrefetchHooks Function({
        bool yearClassesRefs,
        bool studentEnrollmentsRefs,
        bool feeStructuresRefs,
        bool studentFeesRefs,
      })
    >;
typedef $$MasterClassesTableCreateCompanionBuilder =
    MasterClassesCompanion Function({
      Value<int> id,
      required String name,
      Value<int> order,
      Value<bool> isActive,
    });
typedef $$MasterClassesTableUpdateCompanionBuilder =
    MasterClassesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> order,
      Value<bool> isActive,
    });

final class $$MasterClassesTableReferences
    extends
        BaseReferences<_$AppDatabase, $MasterClassesTable, MasterClassData> {
  $$MasterClassesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$YearClassesTable, List<YearClassData>>
  _yearClassesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.yearClasses,
    aliasName: $_aliasNameGenerator(
      db.masterClasses.id,
      db.yearClasses.masterClassId,
    ),
  );

  $$YearClassesTableProcessedTableManager get yearClassesRefs {
    final manager = $$YearClassesTableTableManager(
      $_db,
      $_db.yearClasses,
    ).filter((f) => f.masterClassId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_yearClassesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MasterClassesTableFilterComposer
    extends Composer<_$AppDatabase, $MasterClassesTable> {
  $$MasterClassesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> yearClassesRefs(
    Expression<bool> Function($$YearClassesTableFilterComposer f) f,
  ) {
    final $$YearClassesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.masterClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableFilterComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MasterClassesTableOrderingComposer
    extends Composer<_$AppDatabase, $MasterClassesTable> {
  $$MasterClassesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MasterClassesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MasterClassesTable> {
  $$MasterClassesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get order =>
      $composableBuilder(column: $table.order, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> yearClassesRefs<T extends Object>(
    Expression<T> Function($$YearClassesTableAnnotationComposer a) f,
  ) {
    final $$YearClassesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.masterClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableAnnotationComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MasterClassesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MasterClassesTable,
          MasterClassData,
          $$MasterClassesTableFilterComposer,
          $$MasterClassesTableOrderingComposer,
          $$MasterClassesTableAnnotationComposer,
          $$MasterClassesTableCreateCompanionBuilder,
          $$MasterClassesTableUpdateCompanionBuilder,
          (MasterClassData, $$MasterClassesTableReferences),
          MasterClassData,
          PrefetchHooks Function({bool yearClassesRefs})
        > {
  $$MasterClassesTableTableManager(_$AppDatabase db, $MasterClassesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MasterClassesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MasterClassesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MasterClassesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> order = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => MasterClassesCompanion(
                id: id,
                name: name,
                order: order,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int> order = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => MasterClassesCompanion.insert(
                id: id,
                name: name,
                order: order,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MasterClassesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({yearClassesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (yearClassesRefs) db.yearClasses],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (yearClassesRefs)
                    await $_getPrefetchedData<
                      MasterClassData,
                      $MasterClassesTable,
                      YearClassData
                    >(
                      currentTable: table,
                      referencedTable: $$MasterClassesTableReferences
                          ._yearClassesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MasterClassesTableReferences(
                            db,
                            table,
                            p0,
                          ).yearClassesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.masterClassId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MasterClassesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MasterClassesTable,
      MasterClassData,
      $$MasterClassesTableFilterComposer,
      $$MasterClassesTableOrderingComposer,
      $$MasterClassesTableAnnotationComposer,
      $$MasterClassesTableCreateCompanionBuilder,
      $$MasterClassesTableUpdateCompanionBuilder,
      (MasterClassData, $$MasterClassesTableReferences),
      MasterClassData,
      PrefetchHooks Function({bool yearClassesRefs})
    >;
typedef $$MasterSubjectsTableCreateCompanionBuilder =
    MasterSubjectsCompanion Function({
      Value<int> id,
      required String name,
      required String code,
      Value<String?> description,
      Value<bool> isActive,
    });
typedef $$MasterSubjectsTableUpdateCompanionBuilder =
    MasterSubjectsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> code,
      Value<String?> description,
      Value<bool> isActive,
    });

final class $$MasterSubjectsTableReferences
    extends
        BaseReferences<_$AppDatabase, $MasterSubjectsTable, MasterSubjectData> {
  $$MasterSubjectsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $YearClassSubjectsTable,
    List<YearClassSubjectData>
  >
  _yearClassSubjectsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.yearClassSubjects,
        aliasName: $_aliasNameGenerator(
          db.masterSubjects.id,
          db.yearClassSubjects.masterSubjectId,
        ),
      );

  $$YearClassSubjectsTableProcessedTableManager get yearClassSubjectsRefs {
    final manager = $$YearClassSubjectsTableTableManager(
      $_db,
      $_db.yearClassSubjects,
    ).filter((f) => f.masterSubjectId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _yearClassSubjectsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MasterSubjectsTableFilterComposer
    extends Composer<_$AppDatabase, $MasterSubjectsTable> {
  $$MasterSubjectsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> yearClassSubjectsRefs(
    Expression<bool> Function($$YearClassSubjectsTableFilterComposer f) f,
  ) {
    final $$YearClassSubjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.yearClassSubjects,
      getReferencedColumn: (t) => t.masterSubjectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassSubjectsTableFilterComposer(
            $db: $db,
            $table: $db.yearClassSubjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MasterSubjectsTableOrderingComposer
    extends Composer<_$AppDatabase, $MasterSubjectsTable> {
  $$MasterSubjectsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MasterSubjectsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MasterSubjectsTable> {
  $$MasterSubjectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> yearClassSubjectsRefs<T extends Object>(
    Expression<T> Function($$YearClassSubjectsTableAnnotationComposer a) f,
  ) {
    final $$YearClassSubjectsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.yearClassSubjects,
          getReferencedColumn: (t) => t.masterSubjectId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$YearClassSubjectsTableAnnotationComposer(
                $db: $db,
                $table: $db.yearClassSubjects,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MasterSubjectsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MasterSubjectsTable,
          MasterSubjectData,
          $$MasterSubjectsTableFilterComposer,
          $$MasterSubjectsTableOrderingComposer,
          $$MasterSubjectsTableAnnotationComposer,
          $$MasterSubjectsTableCreateCompanionBuilder,
          $$MasterSubjectsTableUpdateCompanionBuilder,
          (MasterSubjectData, $$MasterSubjectsTableReferences),
          MasterSubjectData,
          PrefetchHooks Function({bool yearClassSubjectsRefs})
        > {
  $$MasterSubjectsTableTableManager(
    _$AppDatabase db,
    $MasterSubjectsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MasterSubjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MasterSubjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MasterSubjectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => MasterSubjectsCompanion(
                id: id,
                name: name,
                code: code,
                description: description,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String code,
                Value<String?> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => MasterSubjectsCompanion.insert(
                id: id,
                name: name,
                code: code,
                description: description,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MasterSubjectsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({yearClassSubjectsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (yearClassSubjectsRefs) db.yearClassSubjects,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (yearClassSubjectsRefs)
                    await $_getPrefetchedData<
                      MasterSubjectData,
                      $MasterSubjectsTable,
                      YearClassSubjectData
                    >(
                      currentTable: table,
                      referencedTable: $$MasterSubjectsTableReferences
                          ._yearClassSubjectsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MasterSubjectsTableReferences(
                            db,
                            table,
                            p0,
                          ).yearClassSubjectsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.masterSubjectId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MasterSubjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MasterSubjectsTable,
      MasterSubjectData,
      $$MasterSubjectsTableFilterComposer,
      $$MasterSubjectsTableOrderingComposer,
      $$MasterSubjectsTableAnnotationComposer,
      $$MasterSubjectsTableCreateCompanionBuilder,
      $$MasterSubjectsTableUpdateCompanionBuilder,
      (MasterSubjectData, $$MasterSubjectsTableReferences),
      MasterSubjectData,
      PrefetchHooks Function({bool yearClassSubjectsRefs})
    >;
typedef $$YearClassesTableCreateCompanionBuilder =
    YearClassesCompanion Function({
      Value<int> id,
      required int academicYearId,
      required int masterClassId,
      Value<bool> isActive,
    });
typedef $$YearClassesTableUpdateCompanionBuilder =
    YearClassesCompanion Function({
      Value<int> id,
      Value<int> academicYearId,
      Value<int> masterClassId,
      Value<bool> isActive,
    });

final class $$YearClassesTableReferences
    extends BaseReferences<_$AppDatabase, $YearClassesTable, YearClassData> {
  $$YearClassesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AcademicYearsTable _academicYearIdTable(_$AppDatabase db) =>
      db.academicYears.createAlias(
        $_aliasNameGenerator(
          db.yearClasses.academicYearId,
          db.academicYears.id,
        ),
      );

  $$AcademicYearsTableProcessedTableManager get academicYearId {
    final $_column = $_itemColumn<int>('academic_year_id')!;

    final manager = $$AcademicYearsTableTableManager(
      $_db,
      $_db.academicYears,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_academicYearIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MasterClassesTable _masterClassIdTable(_$AppDatabase db) =>
      db.masterClasses.createAlias(
        $_aliasNameGenerator(db.yearClasses.masterClassId, db.masterClasses.id),
      );

  $$MasterClassesTableProcessedTableManager get masterClassId {
    final $_column = $_itemColumn<int>('master_class_id')!;

    final manager = $$MasterClassesTableTableManager(
      $_db,
      $_db.masterClasses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_masterClassIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SectionsTable, List<SectionData>>
  _sectionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sections,
    aliasName: $_aliasNameGenerator(db.yearClasses.id, db.sections.yearClassId),
  );

  $$SectionsTableProcessedTableManager get sectionsRefs {
    final manager = $$SectionsTableTableManager(
      $_db,
      $_db.sections,
    ).filter((f) => f.yearClassId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sectionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $YearClassSubjectsTable,
    List<YearClassSubjectData>
  >
  _yearClassSubjectsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.yearClassSubjects,
        aliasName: $_aliasNameGenerator(
          db.yearClasses.id,
          db.yearClassSubjects.yearClassId,
        ),
      );

  $$YearClassSubjectsTableProcessedTableManager get yearClassSubjectsRefs {
    final manager = $$YearClassSubjectsTableTableManager(
      $_db,
      $_db.yearClassSubjects,
    ).filter((f) => f.yearClassId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _yearClassSubjectsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $StudentEnrollmentsTable,
    List<StudentsEnrollmentData>
  >
  _studentEnrollmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.studentEnrollments,
        aliasName: $_aliasNameGenerator(
          db.yearClasses.id,
          db.studentEnrollments.yearClassId,
        ),
      );

  $$StudentEnrollmentsTableProcessedTableManager get studentEnrollmentsRefs {
    final manager = $$StudentEnrollmentsTableTableManager(
      $_db,
      $_db.studentEnrollments,
    ).filter((f) => f.yearClassId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _studentEnrollmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FeeStructuresTable, List<FeeStructuresData>>
  _feeStructuresRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.feeStructures,
    aliasName: $_aliasNameGenerator(
      db.yearClasses.id,
      db.feeStructures.yearClassId,
    ),
  );

  $$FeeStructuresTableProcessedTableManager get feeStructuresRefs {
    final manager = $$FeeStructuresTableTableManager(
      $_db,
      $_db.feeStructures,
    ).filter((f) => f.yearClassId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_feeStructuresRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StudentFeesTable, List<StudentFeesData>>
  _studentFeesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.studentFees,
    aliasName: $_aliasNameGenerator(
      db.yearClasses.id,
      db.studentFees.yearClassId,
    ),
  );

  $$StudentFeesTableProcessedTableManager get studentFeesRefs {
    final manager = $$StudentFeesTableTableManager(
      $_db,
      $_db.studentFees,
    ).filter((f) => f.yearClassId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_studentFeesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$YearClassesTableFilterComposer
    extends Composer<_$AppDatabase, $YearClassesTable> {
  $$YearClassesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  $$AcademicYearsTableFilterComposer get academicYearId {
    final $$AcademicYearsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academicYearId,
      referencedTable: $db.academicYears,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademicYearsTableFilterComposer(
            $db: $db,
            $table: $db.academicYears,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MasterClassesTableFilterComposer get masterClassId {
    final $$MasterClassesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.masterClassId,
      referencedTable: $db.masterClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MasterClassesTableFilterComposer(
            $db: $db,
            $table: $db.masterClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> sectionsRefs(
    Expression<bool> Function($$SectionsTableFilterComposer f) f,
  ) {
    final $$SectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.yearClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableFilterComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> yearClassSubjectsRefs(
    Expression<bool> Function($$YearClassSubjectsTableFilterComposer f) f,
  ) {
    final $$YearClassSubjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.yearClassSubjects,
      getReferencedColumn: (t) => t.yearClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassSubjectsTableFilterComposer(
            $db: $db,
            $table: $db.yearClassSubjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> studentEnrollmentsRefs(
    Expression<bool> Function($$StudentEnrollmentsTableFilterComposer f) f,
  ) {
    final $$StudentEnrollmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentEnrollments,
      getReferencedColumn: (t) => t.yearClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentEnrollmentsTableFilterComposer(
            $db: $db,
            $table: $db.studentEnrollments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> feeStructuresRefs(
    Expression<bool> Function($$FeeStructuresTableFilterComposer f) f,
  ) {
    final $$FeeStructuresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feeStructures,
      getReferencedColumn: (t) => t.yearClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeStructuresTableFilterComposer(
            $db: $db,
            $table: $db.feeStructures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> studentFeesRefs(
    Expression<bool> Function($$StudentFeesTableFilterComposer f) f,
  ) {
    final $$StudentFeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentFees,
      getReferencedColumn: (t) => t.yearClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentFeesTableFilterComposer(
            $db: $db,
            $table: $db.studentFees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$YearClassesTableOrderingComposer
    extends Composer<_$AppDatabase, $YearClassesTable> {
  $$YearClassesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  $$AcademicYearsTableOrderingComposer get academicYearId {
    final $$AcademicYearsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academicYearId,
      referencedTable: $db.academicYears,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademicYearsTableOrderingComposer(
            $db: $db,
            $table: $db.academicYears,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MasterClassesTableOrderingComposer get masterClassId {
    final $$MasterClassesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.masterClassId,
      referencedTable: $db.masterClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MasterClassesTableOrderingComposer(
            $db: $db,
            $table: $db.masterClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$YearClassesTableAnnotationComposer
    extends Composer<_$AppDatabase, $YearClassesTable> {
  $$YearClassesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  $$AcademicYearsTableAnnotationComposer get academicYearId {
    final $$AcademicYearsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academicYearId,
      referencedTable: $db.academicYears,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademicYearsTableAnnotationComposer(
            $db: $db,
            $table: $db.academicYears,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MasterClassesTableAnnotationComposer get masterClassId {
    final $$MasterClassesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.masterClassId,
      referencedTable: $db.masterClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MasterClassesTableAnnotationComposer(
            $db: $db,
            $table: $db.masterClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> sectionsRefs<T extends Object>(
    Expression<T> Function($$SectionsTableAnnotationComposer a) f,
  ) {
    final $$SectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.yearClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> yearClassSubjectsRefs<T extends Object>(
    Expression<T> Function($$YearClassSubjectsTableAnnotationComposer a) f,
  ) {
    final $$YearClassSubjectsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.yearClassSubjects,
          getReferencedColumn: (t) => t.yearClassId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$YearClassSubjectsTableAnnotationComposer(
                $db: $db,
                $table: $db.yearClassSubjects,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> studentEnrollmentsRefs<T extends Object>(
    Expression<T> Function($$StudentEnrollmentsTableAnnotationComposer a) f,
  ) {
    final $$StudentEnrollmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.studentEnrollments,
          getReferencedColumn: (t) => t.yearClassId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StudentEnrollmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.studentEnrollments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> feeStructuresRefs<T extends Object>(
    Expression<T> Function($$FeeStructuresTableAnnotationComposer a) f,
  ) {
    final $$FeeStructuresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feeStructures,
      getReferencedColumn: (t) => t.yearClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeStructuresTableAnnotationComposer(
            $db: $db,
            $table: $db.feeStructures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> studentFeesRefs<T extends Object>(
    Expression<T> Function($$StudentFeesTableAnnotationComposer a) f,
  ) {
    final $$StudentFeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentFees,
      getReferencedColumn: (t) => t.yearClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentFeesTableAnnotationComposer(
            $db: $db,
            $table: $db.studentFees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$YearClassesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $YearClassesTable,
          YearClassData,
          $$YearClassesTableFilterComposer,
          $$YearClassesTableOrderingComposer,
          $$YearClassesTableAnnotationComposer,
          $$YearClassesTableCreateCompanionBuilder,
          $$YearClassesTableUpdateCompanionBuilder,
          (YearClassData, $$YearClassesTableReferences),
          YearClassData,
          PrefetchHooks Function({
            bool academicYearId,
            bool masterClassId,
            bool sectionsRefs,
            bool yearClassSubjectsRefs,
            bool studentEnrollmentsRefs,
            bool feeStructuresRefs,
            bool studentFeesRefs,
          })
        > {
  $$YearClassesTableTableManager(_$AppDatabase db, $YearClassesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$YearClassesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$YearClassesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$YearClassesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> academicYearId = const Value.absent(),
                Value<int> masterClassId = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => YearClassesCompanion(
                id: id,
                academicYearId: academicYearId,
                masterClassId: masterClassId,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int academicYearId,
                required int masterClassId,
                Value<bool> isActive = const Value.absent(),
              }) => YearClassesCompanion.insert(
                id: id,
                academicYearId: academicYearId,
                masterClassId: masterClassId,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$YearClassesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                academicYearId = false,
                masterClassId = false,
                sectionsRefs = false,
                yearClassSubjectsRefs = false,
                studentEnrollmentsRefs = false,
                feeStructuresRefs = false,
                studentFeesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sectionsRefs) db.sections,
                    if (yearClassSubjectsRefs) db.yearClassSubjects,
                    if (studentEnrollmentsRefs) db.studentEnrollments,
                    if (feeStructuresRefs) db.feeStructures,
                    if (studentFeesRefs) db.studentFees,
                  ],
                  addJoins:
                      <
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
                        if (academicYearId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.academicYearId,
                                    referencedTable:
                                        $$YearClassesTableReferences
                                            ._academicYearIdTable(db),
                                    referencedColumn:
                                        $$YearClassesTableReferences
                                            ._academicYearIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (masterClassId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.masterClassId,
                                    referencedTable:
                                        $$YearClassesTableReferences
                                            ._masterClassIdTable(db),
                                    referencedColumn:
                                        $$YearClassesTableReferences
                                            ._masterClassIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sectionsRefs)
                        await $_getPrefetchedData<
                          YearClassData,
                          $YearClassesTable,
                          SectionData
                        >(
                          currentTable: table,
                          referencedTable: $$YearClassesTableReferences
                              ._sectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$YearClassesTableReferences(
                                db,
                                table,
                                p0,
                              ).sectionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.yearClassId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (yearClassSubjectsRefs)
                        await $_getPrefetchedData<
                          YearClassData,
                          $YearClassesTable,
                          YearClassSubjectData
                        >(
                          currentTable: table,
                          referencedTable: $$YearClassesTableReferences
                              ._yearClassSubjectsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$YearClassesTableReferences(
                                db,
                                table,
                                p0,
                              ).yearClassSubjectsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.yearClassId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (studentEnrollmentsRefs)
                        await $_getPrefetchedData<
                          YearClassData,
                          $YearClassesTable,
                          StudentsEnrollmentData
                        >(
                          currentTable: table,
                          referencedTable: $$YearClassesTableReferences
                              ._studentEnrollmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$YearClassesTableReferences(
                                db,
                                table,
                                p0,
                              ).studentEnrollmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.yearClassId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (feeStructuresRefs)
                        await $_getPrefetchedData<
                          YearClassData,
                          $YearClassesTable,
                          FeeStructuresData
                        >(
                          currentTable: table,
                          referencedTable: $$YearClassesTableReferences
                              ._feeStructuresRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$YearClassesTableReferences(
                                db,
                                table,
                                p0,
                              ).feeStructuresRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.yearClassId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (studentFeesRefs)
                        await $_getPrefetchedData<
                          YearClassData,
                          $YearClassesTable,
                          StudentFeesData
                        >(
                          currentTable: table,
                          referencedTable: $$YearClassesTableReferences
                              ._studentFeesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$YearClassesTableReferences(
                                db,
                                table,
                                p0,
                              ).studentFeesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.yearClassId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$YearClassesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $YearClassesTable,
      YearClassData,
      $$YearClassesTableFilterComposer,
      $$YearClassesTableOrderingComposer,
      $$YearClassesTableAnnotationComposer,
      $$YearClassesTableCreateCompanionBuilder,
      $$YearClassesTableUpdateCompanionBuilder,
      (YearClassData, $$YearClassesTableReferences),
      YearClassData,
      PrefetchHooks Function({
        bool academicYearId,
        bool masterClassId,
        bool sectionsRefs,
        bool yearClassSubjectsRefs,
        bool studentEnrollmentsRefs,
        bool feeStructuresRefs,
        bool studentFeesRefs,
      })
    >;
typedef $$SectionsTableCreateCompanionBuilder =
    SectionsCompanion Function({
      Value<int> id,
      required int yearClassId,
      required String name,
      Value<bool> isActive,
    });
typedef $$SectionsTableUpdateCompanionBuilder =
    SectionsCompanion Function({
      Value<int> id,
      Value<int> yearClassId,
      Value<String> name,
      Value<bool> isActive,
    });

final class $$SectionsTableReferences
    extends BaseReferences<_$AppDatabase, $SectionsTable, SectionData> {
  $$SectionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $YearClassesTable _yearClassIdTable(_$AppDatabase db) =>
      db.yearClasses.createAlias(
        $_aliasNameGenerator(db.sections.yearClassId, db.yearClasses.id),
      );

  $$YearClassesTableProcessedTableManager get yearClassId {
    final $_column = $_itemColumn<int>('year_class_id')!;

    final manager = $$YearClassesTableTableManager(
      $_db,
      $_db.yearClasses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_yearClassIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $StudentEnrollmentsTable,
    List<StudentsEnrollmentData>
  >
  _studentEnrollmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.studentEnrollments,
        aliasName: $_aliasNameGenerator(
          db.sections.id,
          db.studentEnrollments.sectionId,
        ),
      );

  $$StudentEnrollmentsTableProcessedTableManager get studentEnrollmentsRefs {
    final manager = $$StudentEnrollmentsTableTableManager(
      $_db,
      $_db.studentEnrollments,
    ).filter((f) => f.sectionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _studentEnrollmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SectionsTableFilterComposer
    extends Composer<_$AppDatabase, $SectionsTable> {
  $$SectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  $$YearClassesTableFilterComposer get yearClassId {
    final $$YearClassesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableFilterComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> studentEnrollmentsRefs(
    Expression<bool> Function($$StudentEnrollmentsTableFilterComposer f) f,
  ) {
    final $$StudentEnrollmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentEnrollments,
      getReferencedColumn: (t) => t.sectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentEnrollmentsTableFilterComposer(
            $db: $db,
            $table: $db.studentEnrollments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SectionsTable> {
  $$SectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  $$YearClassesTableOrderingComposer get yearClassId {
    final $$YearClassesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableOrderingComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SectionsTable> {
  $$SectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  $$YearClassesTableAnnotationComposer get yearClassId {
    final $$YearClassesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableAnnotationComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> studentEnrollmentsRefs<T extends Object>(
    Expression<T> Function($$StudentEnrollmentsTableAnnotationComposer a) f,
  ) {
    final $$StudentEnrollmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.studentEnrollments,
          getReferencedColumn: (t) => t.sectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StudentEnrollmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.studentEnrollments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SectionsTable,
          SectionData,
          $$SectionsTableFilterComposer,
          $$SectionsTableOrderingComposer,
          $$SectionsTableAnnotationComposer,
          $$SectionsTableCreateCompanionBuilder,
          $$SectionsTableUpdateCompanionBuilder,
          (SectionData, $$SectionsTableReferences),
          SectionData,
          PrefetchHooks Function({
            bool yearClassId,
            bool studentEnrollmentsRefs,
          })
        > {
  $$SectionsTableTableManager(_$AppDatabase db, $SectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> yearClassId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => SectionsCompanion(
                id: id,
                yearClassId: yearClassId,
                name: name,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int yearClassId,
                required String name,
                Value<bool> isActive = const Value.absent(),
              }) => SectionsCompanion.insert(
                id: id,
                yearClassId: yearClassId,
                name: name,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({yearClassId = false, studentEnrollmentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (studentEnrollmentsRefs) db.studentEnrollments,
                  ],
                  addJoins:
                      <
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
                        if (yearClassId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.yearClassId,
                                    referencedTable: $$SectionsTableReferences
                                        ._yearClassIdTable(db),
                                    referencedColumn: $$SectionsTableReferences
                                        ._yearClassIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (studentEnrollmentsRefs)
                        await $_getPrefetchedData<
                          SectionData,
                          $SectionsTable,
                          StudentsEnrollmentData
                        >(
                          currentTable: table,
                          referencedTable: $$SectionsTableReferences
                              ._studentEnrollmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).studentEnrollmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sectionId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SectionsTable,
      SectionData,
      $$SectionsTableFilterComposer,
      $$SectionsTableOrderingComposer,
      $$SectionsTableAnnotationComposer,
      $$SectionsTableCreateCompanionBuilder,
      $$SectionsTableUpdateCompanionBuilder,
      (SectionData, $$SectionsTableReferences),
      SectionData,
      PrefetchHooks Function({bool yearClassId, bool studentEnrollmentsRefs})
    >;
typedef $$YearClassSubjectsTableCreateCompanionBuilder =
    YearClassSubjectsCompanion Function({
      Value<int> id,
      required int yearClassId,
      required int masterSubjectId,
    });
typedef $$YearClassSubjectsTableUpdateCompanionBuilder =
    YearClassSubjectsCompanion Function({
      Value<int> id,
      Value<int> yearClassId,
      Value<int> masterSubjectId,
    });

final class $$YearClassSubjectsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $YearClassSubjectsTable,
          YearClassSubjectData
        > {
  $$YearClassSubjectsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $YearClassesTable _yearClassIdTable(_$AppDatabase db) =>
      db.yearClasses.createAlias(
        $_aliasNameGenerator(
          db.yearClassSubjects.yearClassId,
          db.yearClasses.id,
        ),
      );

  $$YearClassesTableProcessedTableManager get yearClassId {
    final $_column = $_itemColumn<int>('year_class_id')!;

    final manager = $$YearClassesTableTableManager(
      $_db,
      $_db.yearClasses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_yearClassIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MasterSubjectsTable _masterSubjectIdTable(_$AppDatabase db) =>
      db.masterSubjects.createAlias(
        $_aliasNameGenerator(
          db.yearClassSubjects.masterSubjectId,
          db.masterSubjects.id,
        ),
      );

  $$MasterSubjectsTableProcessedTableManager get masterSubjectId {
    final $_column = $_itemColumn<int>('master_subject_id')!;

    final manager = $$MasterSubjectsTableTableManager(
      $_db,
      $_db.masterSubjects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_masterSubjectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$YearClassSubjectsTableFilterComposer
    extends Composer<_$AppDatabase, $YearClassSubjectsTable> {
  $$YearClassSubjectsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  $$YearClassesTableFilterComposer get yearClassId {
    final $$YearClassesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableFilterComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MasterSubjectsTableFilterComposer get masterSubjectId {
    final $$MasterSubjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.masterSubjectId,
      referencedTable: $db.masterSubjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MasterSubjectsTableFilterComposer(
            $db: $db,
            $table: $db.masterSubjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$YearClassSubjectsTableOrderingComposer
    extends Composer<_$AppDatabase, $YearClassSubjectsTable> {
  $$YearClassSubjectsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  $$YearClassesTableOrderingComposer get yearClassId {
    final $$YearClassesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableOrderingComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MasterSubjectsTableOrderingComposer get masterSubjectId {
    final $$MasterSubjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.masterSubjectId,
      referencedTable: $db.masterSubjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MasterSubjectsTableOrderingComposer(
            $db: $db,
            $table: $db.masterSubjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$YearClassSubjectsTableAnnotationComposer
    extends Composer<_$AppDatabase, $YearClassSubjectsTable> {
  $$YearClassSubjectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  $$YearClassesTableAnnotationComposer get yearClassId {
    final $$YearClassesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableAnnotationComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MasterSubjectsTableAnnotationComposer get masterSubjectId {
    final $$MasterSubjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.masterSubjectId,
      referencedTable: $db.masterSubjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MasterSubjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.masterSubjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$YearClassSubjectsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $YearClassSubjectsTable,
          YearClassSubjectData,
          $$YearClassSubjectsTableFilterComposer,
          $$YearClassSubjectsTableOrderingComposer,
          $$YearClassSubjectsTableAnnotationComposer,
          $$YearClassSubjectsTableCreateCompanionBuilder,
          $$YearClassSubjectsTableUpdateCompanionBuilder,
          (YearClassSubjectData, $$YearClassSubjectsTableReferences),
          YearClassSubjectData,
          PrefetchHooks Function({bool yearClassId, bool masterSubjectId})
        > {
  $$YearClassSubjectsTableTableManager(
    _$AppDatabase db,
    $YearClassSubjectsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$YearClassSubjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$YearClassSubjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$YearClassSubjectsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> yearClassId = const Value.absent(),
                Value<int> masterSubjectId = const Value.absent(),
              }) => YearClassSubjectsCompanion(
                id: id,
                yearClassId: yearClassId,
                masterSubjectId: masterSubjectId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int yearClassId,
                required int masterSubjectId,
              }) => YearClassSubjectsCompanion.insert(
                id: id,
                yearClassId: yearClassId,
                masterSubjectId: masterSubjectId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$YearClassSubjectsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({yearClassId = false, masterSubjectId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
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
                        if (yearClassId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.yearClassId,
                                    referencedTable:
                                        $$YearClassSubjectsTableReferences
                                            ._yearClassIdTable(db),
                                    referencedColumn:
                                        $$YearClassSubjectsTableReferences
                                            ._yearClassIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (masterSubjectId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.masterSubjectId,
                                    referencedTable:
                                        $$YearClassSubjectsTableReferences
                                            ._masterSubjectIdTable(db),
                                    referencedColumn:
                                        $$YearClassSubjectsTableReferences
                                            ._masterSubjectIdTable(db)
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

typedef $$YearClassSubjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $YearClassSubjectsTable,
      YearClassSubjectData,
      $$YearClassSubjectsTableFilterComposer,
      $$YearClassSubjectsTableOrderingComposer,
      $$YearClassSubjectsTableAnnotationComposer,
      $$YearClassSubjectsTableCreateCompanionBuilder,
      $$YearClassSubjectsTableUpdateCompanionBuilder,
      (YearClassSubjectData, $$YearClassSubjectsTableReferences),
      YearClassSubjectData,
      PrefetchHooks Function({bool yearClassId, bool masterSubjectId})
    >;
typedef $$StudentsTableCreateCompanionBuilder =
    StudentsCompanion Function({
      Value<int> id,
      required String registrationNo,
      required String firstName,
      Value<String?> lastName,
      required DateTime dob,
      required String gender,
      Value<String?> phone,
      Value<String?> address,
      Value<String?> imageUrl,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$StudentsTableUpdateCompanionBuilder =
    StudentsCompanion Function({
      Value<int> id,
      Value<String> registrationNo,
      Value<String> firstName,
      Value<String?> lastName,
      Value<DateTime> dob,
      Value<String> gender,
      Value<String?> phone,
      Value<String?> address,
      Value<String?> imageUrl,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$StudentsTableReferences
    extends BaseReferences<_$AppDatabase, $StudentsTable, StudentsData> {
  $$StudentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $StudentEnrollmentsTable,
    List<StudentsEnrollmentData>
  >
  _studentEnrollmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.studentEnrollments,
        aliasName: $_aliasNameGenerator(
          db.students.id,
          db.studentEnrollments.studentId,
        ),
      );

  $$StudentEnrollmentsTableProcessedTableManager get studentEnrollmentsRefs {
    final manager = $$StudentEnrollmentsTableTableManager(
      $_db,
      $_db.studentEnrollments,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _studentEnrollmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StudentFeesTable, List<StudentFeesData>>
  _studentFeesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.studentFees,
    aliasName: $_aliasNameGenerator(db.students.id, db.studentFees.studentId),
  );

  $$StudentFeesTableProcessedTableManager get studentFeesRefs {
    final manager = $$StudentFeesTableTableManager(
      $_db,
      $_db.studentFees,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_studentFeesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReceiptsTable, List<ReceiptsData>>
  _receiptsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.receipts,
    aliasName: $_aliasNameGenerator(db.students.id, db.receipts.studentId),
  );

  $$ReceiptsTableProcessedTableManager get receiptsRefs {
    final manager = $$ReceiptsTableTableManager(
      $_db,
      $_db.receipts,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_receiptsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StudentsTableFilterComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get registrationNo => $composableBuilder(
    column: $table.registrationNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dob => $composableBuilder(
    column: $table.dob,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> studentEnrollmentsRefs(
    Expression<bool> Function($$StudentEnrollmentsTableFilterComposer f) f,
  ) {
    final $$StudentEnrollmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentEnrollments,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentEnrollmentsTableFilterComposer(
            $db: $db,
            $table: $db.studentEnrollments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> studentFeesRefs(
    Expression<bool> Function($$StudentFeesTableFilterComposer f) f,
  ) {
    final $$StudentFeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentFees,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentFeesTableFilterComposer(
            $db: $db,
            $table: $db.studentFees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> receiptsRefs(
    Expression<bool> Function($$ReceiptsTableFilterComposer f) f,
  ) {
    final $$ReceiptsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.receipts,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceiptsTableFilterComposer(
            $db: $db,
            $table: $db.receipts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get registrationNo => $composableBuilder(
    column: $table.registrationNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dob => $composableBuilder(
    column: $table.dob,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StudentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get registrationNo => $composableBuilder(
    column: $table.registrationNo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<DateTime> get dob =>
      $composableBuilder(column: $table.dob, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> studentEnrollmentsRefs<T extends Object>(
    Expression<T> Function($$StudentEnrollmentsTableAnnotationComposer a) f,
  ) {
    final $$StudentEnrollmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.studentEnrollments,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StudentEnrollmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.studentEnrollments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> studentFeesRefs<T extends Object>(
    Expression<T> Function($$StudentFeesTableAnnotationComposer a) f,
  ) {
    final $$StudentFeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentFees,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentFeesTableAnnotationComposer(
            $db: $db,
            $table: $db.studentFees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> receiptsRefs<T extends Object>(
    Expression<T> Function($$ReceiptsTableAnnotationComposer a) f,
  ) {
    final $$ReceiptsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.receipts,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceiptsTableAnnotationComposer(
            $db: $db,
            $table: $db.receipts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentsTable,
          StudentsData,
          $$StudentsTableFilterComposer,
          $$StudentsTableOrderingComposer,
          $$StudentsTableAnnotationComposer,
          $$StudentsTableCreateCompanionBuilder,
          $$StudentsTableUpdateCompanionBuilder,
          (StudentsData, $$StudentsTableReferences),
          StudentsData,
          PrefetchHooks Function({
            bool studentEnrollmentsRefs,
            bool studentFeesRefs,
            bool receiptsRefs,
          })
        > {
  $$StudentsTableTableManager(_$AppDatabase db, $StudentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> registrationNo = const Value.absent(),
                Value<String> firstName = const Value.absent(),
                Value<String?> lastName = const Value.absent(),
                Value<DateTime> dob = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => StudentsCompanion(
                id: id,
                registrationNo: registrationNo,
                firstName: firstName,
                lastName: lastName,
                dob: dob,
                gender: gender,
                phone: phone,
                address: address,
                imageUrl: imageUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String registrationNo,
                required String firstName,
                Value<String?> lastName = const Value.absent(),
                required DateTime dob,
                required String gender,
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => StudentsCompanion.insert(
                id: id,
                registrationNo: registrationNo,
                firstName: firstName,
                lastName: lastName,
                dob: dob,
                gender: gender,
                phone: phone,
                address: address,
                imageUrl: imageUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StudentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                studentEnrollmentsRefs = false,
                studentFeesRefs = false,
                receiptsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (studentEnrollmentsRefs) db.studentEnrollments,
                    if (studentFeesRefs) db.studentFees,
                    if (receiptsRefs) db.receipts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (studentEnrollmentsRefs)
                        await $_getPrefetchedData<
                          StudentsData,
                          $StudentsTable,
                          StudentsEnrollmentData
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableReferences
                              ._studentEnrollmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableReferences(
                                db,
                                table,
                                p0,
                              ).studentEnrollmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.studentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (studentFeesRefs)
                        await $_getPrefetchedData<
                          StudentsData,
                          $StudentsTable,
                          StudentFeesData
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableReferences
                              ._studentFeesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableReferences(
                                db,
                                table,
                                p0,
                              ).studentFeesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.studentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (receiptsRefs)
                        await $_getPrefetchedData<
                          StudentsData,
                          $StudentsTable,
                          ReceiptsData
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableReferences
                              ._receiptsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableReferences(
                                db,
                                table,
                                p0,
                              ).receiptsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.studentId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$StudentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentsTable,
      StudentsData,
      $$StudentsTableFilterComposer,
      $$StudentsTableOrderingComposer,
      $$StudentsTableAnnotationComposer,
      $$StudentsTableCreateCompanionBuilder,
      $$StudentsTableUpdateCompanionBuilder,
      (StudentsData, $$StudentsTableReferences),
      StudentsData,
      PrefetchHooks Function({
        bool studentEnrollmentsRefs,
        bool studentFeesRefs,
        bool receiptsRefs,
      })
    >;
typedef $$StudentEnrollmentsTableCreateCompanionBuilder =
    StudentEnrollmentsCompanion Function({
      Value<int> id,
      required int studentId,
      required int academicYearId,
      required int yearClassId,
      required int sectionId,
      required int rollNo,
      Value<bool> isPromoted,
      Value<DateTime> enrolledAt,
    });
typedef $$StudentEnrollmentsTableUpdateCompanionBuilder =
    StudentEnrollmentsCompanion Function({
      Value<int> id,
      Value<int> studentId,
      Value<int> academicYearId,
      Value<int> yearClassId,
      Value<int> sectionId,
      Value<int> rollNo,
      Value<bool> isPromoted,
      Value<DateTime> enrolledAt,
    });

final class $$StudentEnrollmentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $StudentEnrollmentsTable,
          StudentsEnrollmentData
        > {
  $$StudentEnrollmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentsTable _studentIdTable(_$AppDatabase db) =>
      db.students.createAlias(
        $_aliasNameGenerator(db.studentEnrollments.studentId, db.students.id),
      );

  $$StudentsTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<int>('student_id')!;

    final manager = $$StudentsTableTableManager(
      $_db,
      $_db.students,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AcademicYearsTable _academicYearIdTable(_$AppDatabase db) =>
      db.academicYears.createAlias(
        $_aliasNameGenerator(
          db.studentEnrollments.academicYearId,
          db.academicYears.id,
        ),
      );

  $$AcademicYearsTableProcessedTableManager get academicYearId {
    final $_column = $_itemColumn<int>('academic_year_id')!;

    final manager = $$AcademicYearsTableTableManager(
      $_db,
      $_db.academicYears,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_academicYearIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $YearClassesTable _yearClassIdTable(_$AppDatabase db) =>
      db.yearClasses.createAlias(
        $_aliasNameGenerator(
          db.studentEnrollments.yearClassId,
          db.yearClasses.id,
        ),
      );

  $$YearClassesTableProcessedTableManager get yearClassId {
    final $_column = $_itemColumn<int>('year_class_id')!;

    final manager = $$YearClassesTableTableManager(
      $_db,
      $_db.yearClasses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_yearClassIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SectionsTable _sectionIdTable(_$AppDatabase db) =>
      db.sections.createAlias(
        $_aliasNameGenerator(db.studentEnrollments.sectionId, db.sections.id),
      );

  $$SectionsTableProcessedTableManager get sectionId {
    final $_column = $_itemColumn<int>('section_id')!;

    final manager = $$SectionsTableTableManager(
      $_db,
      $_db.sections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StudentEnrollmentsTableFilterComposer
    extends Composer<_$AppDatabase, $StudentEnrollmentsTable> {
  $$StudentEnrollmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rollNo => $composableBuilder(
    column: $table.rollNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPromoted => $composableBuilder(
    column: $table.isPromoted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get enrolledAt => $composableBuilder(
    column: $table.enrolledAt,
    builder: (column) => ColumnFilters(column),
  );

  $$StudentsTableFilterComposer get studentId {
    final $$StudentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableFilterComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AcademicYearsTableFilterComposer get academicYearId {
    final $$AcademicYearsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academicYearId,
      referencedTable: $db.academicYears,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademicYearsTableFilterComposer(
            $db: $db,
            $table: $db.academicYears,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$YearClassesTableFilterComposer get yearClassId {
    final $$YearClassesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableFilterComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectionsTableFilterComposer get sectionId {
    final $$SectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectionId,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableFilterComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentEnrollmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentEnrollmentsTable> {
  $$StudentEnrollmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rollNo => $composableBuilder(
    column: $table.rollNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPromoted => $composableBuilder(
    column: $table.isPromoted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get enrolledAt => $composableBuilder(
    column: $table.enrolledAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$StudentsTableOrderingComposer get studentId {
    final $$StudentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableOrderingComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AcademicYearsTableOrderingComposer get academicYearId {
    final $$AcademicYearsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academicYearId,
      referencedTable: $db.academicYears,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademicYearsTableOrderingComposer(
            $db: $db,
            $table: $db.academicYears,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$YearClassesTableOrderingComposer get yearClassId {
    final $$YearClassesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableOrderingComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectionsTableOrderingComposer get sectionId {
    final $$SectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectionId,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableOrderingComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentEnrollmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentEnrollmentsTable> {
  $$StudentEnrollmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get rollNo =>
      $composableBuilder(column: $table.rollNo, builder: (column) => column);

  GeneratedColumn<bool> get isPromoted => $composableBuilder(
    column: $table.isPromoted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get enrolledAt => $composableBuilder(
    column: $table.enrolledAt,
    builder: (column) => column,
  );

  $$StudentsTableAnnotationComposer get studentId {
    final $$StudentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableAnnotationComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AcademicYearsTableAnnotationComposer get academicYearId {
    final $$AcademicYearsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academicYearId,
      referencedTable: $db.academicYears,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademicYearsTableAnnotationComposer(
            $db: $db,
            $table: $db.academicYears,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$YearClassesTableAnnotationComposer get yearClassId {
    final $$YearClassesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableAnnotationComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectionsTableAnnotationComposer get sectionId {
    final $$SectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectionId,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentEnrollmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentEnrollmentsTable,
          StudentsEnrollmentData,
          $$StudentEnrollmentsTableFilterComposer,
          $$StudentEnrollmentsTableOrderingComposer,
          $$StudentEnrollmentsTableAnnotationComposer,
          $$StudentEnrollmentsTableCreateCompanionBuilder,
          $$StudentEnrollmentsTableUpdateCompanionBuilder,
          (StudentsEnrollmentData, $$StudentEnrollmentsTableReferences),
          StudentsEnrollmentData,
          PrefetchHooks Function({
            bool studentId,
            bool academicYearId,
            bool yearClassId,
            bool sectionId,
          })
        > {
  $$StudentEnrollmentsTableTableManager(
    _$AppDatabase db,
    $StudentEnrollmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentEnrollmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentEnrollmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentEnrollmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> studentId = const Value.absent(),
                Value<int> academicYearId = const Value.absent(),
                Value<int> yearClassId = const Value.absent(),
                Value<int> sectionId = const Value.absent(),
                Value<int> rollNo = const Value.absent(),
                Value<bool> isPromoted = const Value.absent(),
                Value<DateTime> enrolledAt = const Value.absent(),
              }) => StudentEnrollmentsCompanion(
                id: id,
                studentId: studentId,
                academicYearId: academicYearId,
                yearClassId: yearClassId,
                sectionId: sectionId,
                rollNo: rollNo,
                isPromoted: isPromoted,
                enrolledAt: enrolledAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int studentId,
                required int academicYearId,
                required int yearClassId,
                required int sectionId,
                required int rollNo,
                Value<bool> isPromoted = const Value.absent(),
                Value<DateTime> enrolledAt = const Value.absent(),
              }) => StudentEnrollmentsCompanion.insert(
                id: id,
                studentId: studentId,
                academicYearId: academicYearId,
                yearClassId: yearClassId,
                sectionId: sectionId,
                rollNo: rollNo,
                isPromoted: isPromoted,
                enrolledAt: enrolledAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StudentEnrollmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                studentId = false,
                academicYearId = false,
                yearClassId = false,
                sectionId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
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
                        if (studentId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.studentId,
                                    referencedTable:
                                        $$StudentEnrollmentsTableReferences
                                            ._studentIdTable(db),
                                    referencedColumn:
                                        $$StudentEnrollmentsTableReferences
                                            ._studentIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (academicYearId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.academicYearId,
                                    referencedTable:
                                        $$StudentEnrollmentsTableReferences
                                            ._academicYearIdTable(db),
                                    referencedColumn:
                                        $$StudentEnrollmentsTableReferences
                                            ._academicYearIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (yearClassId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.yearClassId,
                                    referencedTable:
                                        $$StudentEnrollmentsTableReferences
                                            ._yearClassIdTable(db),
                                    referencedColumn:
                                        $$StudentEnrollmentsTableReferences
                                            ._yearClassIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (sectionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sectionId,
                                    referencedTable:
                                        $$StudentEnrollmentsTableReferences
                                            ._sectionIdTable(db),
                                    referencedColumn:
                                        $$StudentEnrollmentsTableReferences
                                            ._sectionIdTable(db)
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

typedef $$StudentEnrollmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentEnrollmentsTable,
      StudentsEnrollmentData,
      $$StudentEnrollmentsTableFilterComposer,
      $$StudentEnrollmentsTableOrderingComposer,
      $$StudentEnrollmentsTableAnnotationComposer,
      $$StudentEnrollmentsTableCreateCompanionBuilder,
      $$StudentEnrollmentsTableUpdateCompanionBuilder,
      (StudentsEnrollmentData, $$StudentEnrollmentsTableReferences),
      StudentsEnrollmentData,
      PrefetchHooks Function({
        bool studentId,
        bool academicYearId,
        bool yearClassId,
        bool sectionId,
      })
    >;
typedef $$FeeTypesTableCreateCompanionBuilder =
    FeeTypesCompanion Function({Value<int> id, required String name});
typedef $$FeeTypesTableUpdateCompanionBuilder =
    FeeTypesCompanion Function({Value<int> id, Value<String> name});

final class $$FeeTypesTableReferences
    extends BaseReferences<_$AppDatabase, $FeeTypesTable, FeeTypesData> {
  $$FeeTypesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FeeStructuresTable, List<FeeStructuresData>>
  _feeStructuresRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.feeStructures,
    aliasName: $_aliasNameGenerator(db.feeTypes.id, db.feeStructures.feeTypeId),
  );

  $$FeeStructuresTableProcessedTableManager get feeStructuresRefs {
    final manager = $$FeeStructuresTableTableManager(
      $_db,
      $_db.feeStructures,
    ).filter((f) => f.feeTypeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_feeStructuresRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StudentFeesTable, List<StudentFeesData>>
  _studentFeesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.studentFees,
    aliasName: $_aliasNameGenerator(db.feeTypes.id, db.studentFees.feeTypeId),
  );

  $$StudentFeesTableProcessedTableManager get studentFeesRefs {
    final manager = $$StudentFeesTableTableManager(
      $_db,
      $_db.studentFees,
    ).filter((f) => f.feeTypeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_studentFeesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FeeTypesTableFilterComposer
    extends Composer<_$AppDatabase, $FeeTypesTable> {
  $$FeeTypesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> feeStructuresRefs(
    Expression<bool> Function($$FeeStructuresTableFilterComposer f) f,
  ) {
    final $$FeeStructuresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feeStructures,
      getReferencedColumn: (t) => t.feeTypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeStructuresTableFilterComposer(
            $db: $db,
            $table: $db.feeStructures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> studentFeesRefs(
    Expression<bool> Function($$StudentFeesTableFilterComposer f) f,
  ) {
    final $$StudentFeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentFees,
      getReferencedColumn: (t) => t.feeTypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentFeesTableFilterComposer(
            $db: $db,
            $table: $db.studentFees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FeeTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $FeeTypesTable> {
  $$FeeTypesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FeeTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeeTypesTable> {
  $$FeeTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> feeStructuresRefs<T extends Object>(
    Expression<T> Function($$FeeStructuresTableAnnotationComposer a) f,
  ) {
    final $$FeeStructuresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feeStructures,
      getReferencedColumn: (t) => t.feeTypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeStructuresTableAnnotationComposer(
            $db: $db,
            $table: $db.feeStructures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> studentFeesRefs<T extends Object>(
    Expression<T> Function($$StudentFeesTableAnnotationComposer a) f,
  ) {
    final $$StudentFeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentFees,
      getReferencedColumn: (t) => t.feeTypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentFeesTableAnnotationComposer(
            $db: $db,
            $table: $db.studentFees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FeeTypesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeeTypesTable,
          FeeTypesData,
          $$FeeTypesTableFilterComposer,
          $$FeeTypesTableOrderingComposer,
          $$FeeTypesTableAnnotationComposer,
          $$FeeTypesTableCreateCompanionBuilder,
          $$FeeTypesTableUpdateCompanionBuilder,
          (FeeTypesData, $$FeeTypesTableReferences),
          FeeTypesData,
          PrefetchHooks Function({bool feeStructuresRefs, bool studentFeesRefs})
        > {
  $$FeeTypesTableTableManager(_$AppDatabase db, $FeeTypesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeeTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeeTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeeTypesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
              }) => FeeTypesCompanion(id: id, name: name),
          createCompanionCallback:
              ({Value<int> id = const Value.absent(), required String name}) =>
                  FeeTypesCompanion.insert(id: id, name: name),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FeeTypesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({feeStructuresRefs = false, studentFeesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (feeStructuresRefs) db.feeStructures,
                    if (studentFeesRefs) db.studentFees,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (feeStructuresRefs)
                        await $_getPrefetchedData<
                          FeeTypesData,
                          $FeeTypesTable,
                          FeeStructuresData
                        >(
                          currentTable: table,
                          referencedTable: $$FeeTypesTableReferences
                              ._feeStructuresRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FeeTypesTableReferences(
                                db,
                                table,
                                p0,
                              ).feeStructuresRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.feeTypeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (studentFeesRefs)
                        await $_getPrefetchedData<
                          FeeTypesData,
                          $FeeTypesTable,
                          StudentFeesData
                        >(
                          currentTable: table,
                          referencedTable: $$FeeTypesTableReferences
                              ._studentFeesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FeeTypesTableReferences(
                                db,
                                table,
                                p0,
                              ).studentFeesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.feeTypeId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$FeeTypesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeeTypesTable,
      FeeTypesData,
      $$FeeTypesTableFilterComposer,
      $$FeeTypesTableOrderingComposer,
      $$FeeTypesTableAnnotationComposer,
      $$FeeTypesTableCreateCompanionBuilder,
      $$FeeTypesTableUpdateCompanionBuilder,
      (FeeTypesData, $$FeeTypesTableReferences),
      FeeTypesData,
      PrefetchHooks Function({bool feeStructuresRefs, bool studentFeesRefs})
    >;
typedef $$FeeStructuresTableCreateCompanionBuilder =
    FeeStructuresCompanion Function({
      Value<int> id,
      required int academicYearId,
      required int yearClassId,
      required int feeTypeId,
      required double amount,
      Value<bool> isMonthly,
      Value<int?> month,
    });
typedef $$FeeStructuresTableUpdateCompanionBuilder =
    FeeStructuresCompanion Function({
      Value<int> id,
      Value<int> academicYearId,
      Value<int> yearClassId,
      Value<int> feeTypeId,
      Value<double> amount,
      Value<bool> isMonthly,
      Value<int?> month,
    });

final class $$FeeStructuresTableReferences
    extends
        BaseReferences<_$AppDatabase, $FeeStructuresTable, FeeStructuresData> {
  $$FeeStructuresTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AcademicYearsTable _academicYearIdTable(_$AppDatabase db) =>
      db.academicYears.createAlias(
        $_aliasNameGenerator(
          db.feeStructures.academicYearId,
          db.academicYears.id,
        ),
      );

  $$AcademicYearsTableProcessedTableManager get academicYearId {
    final $_column = $_itemColumn<int>('academic_year_id')!;

    final manager = $$AcademicYearsTableTableManager(
      $_db,
      $_db.academicYears,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_academicYearIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $YearClassesTable _yearClassIdTable(_$AppDatabase db) =>
      db.yearClasses.createAlias(
        $_aliasNameGenerator(db.feeStructures.yearClassId, db.yearClasses.id),
      );

  $$YearClassesTableProcessedTableManager get yearClassId {
    final $_column = $_itemColumn<int>('year_class_id')!;

    final manager = $$YearClassesTableTableManager(
      $_db,
      $_db.yearClasses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_yearClassIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $FeeTypesTable _feeTypeIdTable(_$AppDatabase db) =>
      db.feeTypes.createAlias(
        $_aliasNameGenerator(db.feeStructures.feeTypeId, db.feeTypes.id),
      );

  $$FeeTypesTableProcessedTableManager get feeTypeId {
    final $_column = $_itemColumn<int>('fee_type_id')!;

    final manager = $$FeeTypesTableTableManager(
      $_db,
      $_db.feeTypes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_feeTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FeeStructuresTableFilterComposer
    extends Composer<_$AppDatabase, $FeeStructuresTable> {
  $$FeeStructuresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isMonthly => $composableBuilder(
    column: $table.isMonthly,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  $$AcademicYearsTableFilterComposer get academicYearId {
    final $$AcademicYearsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academicYearId,
      referencedTable: $db.academicYears,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademicYearsTableFilterComposer(
            $db: $db,
            $table: $db.academicYears,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$YearClassesTableFilterComposer get yearClassId {
    final $$YearClassesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableFilterComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FeeTypesTableFilterComposer get feeTypeId {
    final $$FeeTypesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.feeTypeId,
      referencedTable: $db.feeTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeTypesTableFilterComposer(
            $db: $db,
            $table: $db.feeTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeeStructuresTableOrderingComposer
    extends Composer<_$AppDatabase, $FeeStructuresTable> {
  $$FeeStructuresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isMonthly => $composableBuilder(
    column: $table.isMonthly,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  $$AcademicYearsTableOrderingComposer get academicYearId {
    final $$AcademicYearsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academicYearId,
      referencedTable: $db.academicYears,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademicYearsTableOrderingComposer(
            $db: $db,
            $table: $db.academicYears,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$YearClassesTableOrderingComposer get yearClassId {
    final $$YearClassesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableOrderingComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FeeTypesTableOrderingComposer get feeTypeId {
    final $$FeeTypesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.feeTypeId,
      referencedTable: $db.feeTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeTypesTableOrderingComposer(
            $db: $db,
            $table: $db.feeTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeeStructuresTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeeStructuresTable> {
  $$FeeStructuresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<bool> get isMonthly =>
      $composableBuilder(column: $table.isMonthly, builder: (column) => column);

  GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  $$AcademicYearsTableAnnotationComposer get academicYearId {
    final $$AcademicYearsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academicYearId,
      referencedTable: $db.academicYears,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademicYearsTableAnnotationComposer(
            $db: $db,
            $table: $db.academicYears,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$YearClassesTableAnnotationComposer get yearClassId {
    final $$YearClassesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableAnnotationComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FeeTypesTableAnnotationComposer get feeTypeId {
    final $$FeeTypesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.feeTypeId,
      referencedTable: $db.feeTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeTypesTableAnnotationComposer(
            $db: $db,
            $table: $db.feeTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeeStructuresTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeeStructuresTable,
          FeeStructuresData,
          $$FeeStructuresTableFilterComposer,
          $$FeeStructuresTableOrderingComposer,
          $$FeeStructuresTableAnnotationComposer,
          $$FeeStructuresTableCreateCompanionBuilder,
          $$FeeStructuresTableUpdateCompanionBuilder,
          (FeeStructuresData, $$FeeStructuresTableReferences),
          FeeStructuresData,
          PrefetchHooks Function({
            bool academicYearId,
            bool yearClassId,
            bool feeTypeId,
          })
        > {
  $$FeeStructuresTableTableManager(_$AppDatabase db, $FeeStructuresTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeeStructuresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeeStructuresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeeStructuresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> academicYearId = const Value.absent(),
                Value<int> yearClassId = const Value.absent(),
                Value<int> feeTypeId = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<bool> isMonthly = const Value.absent(),
                Value<int?> month = const Value.absent(),
              }) => FeeStructuresCompanion(
                id: id,
                academicYearId: academicYearId,
                yearClassId: yearClassId,
                feeTypeId: feeTypeId,
                amount: amount,
                isMonthly: isMonthly,
                month: month,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int academicYearId,
                required int yearClassId,
                required int feeTypeId,
                required double amount,
                Value<bool> isMonthly = const Value.absent(),
                Value<int?> month = const Value.absent(),
              }) => FeeStructuresCompanion.insert(
                id: id,
                academicYearId: academicYearId,
                yearClassId: yearClassId,
                feeTypeId: feeTypeId,
                amount: amount,
                isMonthly: isMonthly,
                month: month,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FeeStructuresTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                academicYearId = false,
                yearClassId = false,
                feeTypeId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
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
                        if (academicYearId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.academicYearId,
                                    referencedTable:
                                        $$FeeStructuresTableReferences
                                            ._academicYearIdTable(db),
                                    referencedColumn:
                                        $$FeeStructuresTableReferences
                                            ._academicYearIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (yearClassId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.yearClassId,
                                    referencedTable:
                                        $$FeeStructuresTableReferences
                                            ._yearClassIdTable(db),
                                    referencedColumn:
                                        $$FeeStructuresTableReferences
                                            ._yearClassIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (feeTypeId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.feeTypeId,
                                    referencedTable:
                                        $$FeeStructuresTableReferences
                                            ._feeTypeIdTable(db),
                                    referencedColumn:
                                        $$FeeStructuresTableReferences
                                            ._feeTypeIdTable(db)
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

typedef $$FeeStructuresTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeeStructuresTable,
      FeeStructuresData,
      $$FeeStructuresTableFilterComposer,
      $$FeeStructuresTableOrderingComposer,
      $$FeeStructuresTableAnnotationComposer,
      $$FeeStructuresTableCreateCompanionBuilder,
      $$FeeStructuresTableUpdateCompanionBuilder,
      (FeeStructuresData, $$FeeStructuresTableReferences),
      FeeStructuresData,
      PrefetchHooks Function({
        bool academicYearId,
        bool yearClassId,
        bool feeTypeId,
      })
    >;
typedef $$StudentFeesTableCreateCompanionBuilder =
    StudentFeesCompanion Function({
      Value<int> id,
      required int studentId,
      required int academicYearId,
      required int yearClassId,
      required int feeTypeId,
      Value<int?> month,
      required double totalAmount,
      Value<double> paidAmount,
      Value<int?> installmentCount,
      Value<double?> installmentAmount,
      Value<DateTime> createdAt,
    });
typedef $$StudentFeesTableUpdateCompanionBuilder =
    StudentFeesCompanion Function({
      Value<int> id,
      Value<int> studentId,
      Value<int> academicYearId,
      Value<int> yearClassId,
      Value<int> feeTypeId,
      Value<int?> month,
      Value<double> totalAmount,
      Value<double> paidAmount,
      Value<int?> installmentCount,
      Value<double?> installmentAmount,
      Value<DateTime> createdAt,
    });

final class $$StudentFeesTableReferences
    extends BaseReferences<_$AppDatabase, $StudentFeesTable, StudentFeesData> {
  $$StudentFeesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $StudentsTable _studentIdTable(_$AppDatabase db) =>
      db.students.createAlias(
        $_aliasNameGenerator(db.studentFees.studentId, db.students.id),
      );

  $$StudentsTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<int>('student_id')!;

    final manager = $$StudentsTableTableManager(
      $_db,
      $_db.students,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AcademicYearsTable _academicYearIdTable(_$AppDatabase db) =>
      db.academicYears.createAlias(
        $_aliasNameGenerator(
          db.studentFees.academicYearId,
          db.academicYears.id,
        ),
      );

  $$AcademicYearsTableProcessedTableManager get academicYearId {
    final $_column = $_itemColumn<int>('academic_year_id')!;

    final manager = $$AcademicYearsTableTableManager(
      $_db,
      $_db.academicYears,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_academicYearIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $YearClassesTable _yearClassIdTable(_$AppDatabase db) =>
      db.yearClasses.createAlias(
        $_aliasNameGenerator(db.studentFees.yearClassId, db.yearClasses.id),
      );

  $$YearClassesTableProcessedTableManager get yearClassId {
    final $_column = $_itemColumn<int>('year_class_id')!;

    final manager = $$YearClassesTableTableManager(
      $_db,
      $_db.yearClasses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_yearClassIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $FeeTypesTable _feeTypeIdTable(_$AppDatabase db) =>
      db.feeTypes.createAlias(
        $_aliasNameGenerator(db.studentFees.feeTypeId, db.feeTypes.id),
      );

  $$FeeTypesTableProcessedTableManager get feeTypeId {
    final $_column = $_itemColumn<int>('fee_type_id')!;

    final manager = $$FeeTypesTableTableManager(
      $_db,
      $_db.feeTypes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_feeTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$FeeTransactionsTable, List<FeeTransactionsData>>
  _feeTransactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.feeTransactions,
    aliasName: $_aliasNameGenerator(
      db.studentFees.id,
      db.feeTransactions.studentFeeId,
    ),
  );

  $$FeeTransactionsTableProcessedTableManager get feeTransactionsRefs {
    final manager = $$FeeTransactionsTableTableManager(
      $_db,
      $_db.feeTransactions,
    ).filter((f) => f.studentFeeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _feeTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StudentFeesTableFilterComposer
    extends Composer<_$AppDatabase, $StudentFeesTable> {
  $$StudentFeesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get installmentCount => $composableBuilder(
    column: $table.installmentCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get installmentAmount => $composableBuilder(
    column: $table.installmentAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$StudentsTableFilterComposer get studentId {
    final $$StudentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableFilterComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AcademicYearsTableFilterComposer get academicYearId {
    final $$AcademicYearsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academicYearId,
      referencedTable: $db.academicYears,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademicYearsTableFilterComposer(
            $db: $db,
            $table: $db.academicYears,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$YearClassesTableFilterComposer get yearClassId {
    final $$YearClassesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableFilterComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FeeTypesTableFilterComposer get feeTypeId {
    final $$FeeTypesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.feeTypeId,
      referencedTable: $db.feeTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeTypesTableFilterComposer(
            $db: $db,
            $table: $db.feeTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> feeTransactionsRefs(
    Expression<bool> Function($$FeeTransactionsTableFilterComposer f) f,
  ) {
    final $$FeeTransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feeTransactions,
      getReferencedColumn: (t) => t.studentFeeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeTransactionsTableFilterComposer(
            $db: $db,
            $table: $db.feeTransactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentFeesTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentFeesTable> {
  $$StudentFeesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get installmentCount => $composableBuilder(
    column: $table.installmentCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get installmentAmount => $composableBuilder(
    column: $table.installmentAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$StudentsTableOrderingComposer get studentId {
    final $$StudentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableOrderingComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AcademicYearsTableOrderingComposer get academicYearId {
    final $$AcademicYearsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academicYearId,
      referencedTable: $db.academicYears,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademicYearsTableOrderingComposer(
            $db: $db,
            $table: $db.academicYears,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$YearClassesTableOrderingComposer get yearClassId {
    final $$YearClassesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableOrderingComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FeeTypesTableOrderingComposer get feeTypeId {
    final $$FeeTypesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.feeTypeId,
      referencedTable: $db.feeTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeTypesTableOrderingComposer(
            $db: $db,
            $table: $db.feeTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentFeesTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentFeesTable> {
  $$StudentFeesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get installmentCount => $composableBuilder(
    column: $table.installmentCount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get installmentAmount => $composableBuilder(
    column: $table.installmentAmount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$StudentsTableAnnotationComposer get studentId {
    final $$StudentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableAnnotationComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AcademicYearsTableAnnotationComposer get academicYearId {
    final $$AcademicYearsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academicYearId,
      referencedTable: $db.academicYears,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademicYearsTableAnnotationComposer(
            $db: $db,
            $table: $db.academicYears,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$YearClassesTableAnnotationComposer get yearClassId {
    final $$YearClassesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.yearClassId,
      referencedTable: $db.yearClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$YearClassesTableAnnotationComposer(
            $db: $db,
            $table: $db.yearClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FeeTypesTableAnnotationComposer get feeTypeId {
    final $$FeeTypesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.feeTypeId,
      referencedTable: $db.feeTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeTypesTableAnnotationComposer(
            $db: $db,
            $table: $db.feeTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> feeTransactionsRefs<T extends Object>(
    Expression<T> Function($$FeeTransactionsTableAnnotationComposer a) f,
  ) {
    final $$FeeTransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feeTransactions,
      getReferencedColumn: (t) => t.studentFeeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeTransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.feeTransactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentFeesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentFeesTable,
          StudentFeesData,
          $$StudentFeesTableFilterComposer,
          $$StudentFeesTableOrderingComposer,
          $$StudentFeesTableAnnotationComposer,
          $$StudentFeesTableCreateCompanionBuilder,
          $$StudentFeesTableUpdateCompanionBuilder,
          (StudentFeesData, $$StudentFeesTableReferences),
          StudentFeesData,
          PrefetchHooks Function({
            bool studentId,
            bool academicYearId,
            bool yearClassId,
            bool feeTypeId,
            bool feeTransactionsRefs,
          })
        > {
  $$StudentFeesTableTableManager(_$AppDatabase db, $StudentFeesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentFeesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentFeesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentFeesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> studentId = const Value.absent(),
                Value<int> academicYearId = const Value.absent(),
                Value<int> yearClassId = const Value.absent(),
                Value<int> feeTypeId = const Value.absent(),
                Value<int?> month = const Value.absent(),
                Value<double> totalAmount = const Value.absent(),
                Value<double> paidAmount = const Value.absent(),
                Value<int?> installmentCount = const Value.absent(),
                Value<double?> installmentAmount = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => StudentFeesCompanion(
                id: id,
                studentId: studentId,
                academicYearId: academicYearId,
                yearClassId: yearClassId,
                feeTypeId: feeTypeId,
                month: month,
                totalAmount: totalAmount,
                paidAmount: paidAmount,
                installmentCount: installmentCount,
                installmentAmount: installmentAmount,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int studentId,
                required int academicYearId,
                required int yearClassId,
                required int feeTypeId,
                Value<int?> month = const Value.absent(),
                required double totalAmount,
                Value<double> paidAmount = const Value.absent(),
                Value<int?> installmentCount = const Value.absent(),
                Value<double?> installmentAmount = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => StudentFeesCompanion.insert(
                id: id,
                studentId: studentId,
                academicYearId: academicYearId,
                yearClassId: yearClassId,
                feeTypeId: feeTypeId,
                month: month,
                totalAmount: totalAmount,
                paidAmount: paidAmount,
                installmentCount: installmentCount,
                installmentAmount: installmentAmount,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StudentFeesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                studentId = false,
                academicYearId = false,
                yearClassId = false,
                feeTypeId = false,
                feeTransactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (feeTransactionsRefs) db.feeTransactions,
                  ],
                  addJoins:
                      <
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
                        if (studentId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.studentId,
                                    referencedTable:
                                        $$StudentFeesTableReferences
                                            ._studentIdTable(db),
                                    referencedColumn:
                                        $$StudentFeesTableReferences
                                            ._studentIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (academicYearId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.academicYearId,
                                    referencedTable:
                                        $$StudentFeesTableReferences
                                            ._academicYearIdTable(db),
                                    referencedColumn:
                                        $$StudentFeesTableReferences
                                            ._academicYearIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (yearClassId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.yearClassId,
                                    referencedTable:
                                        $$StudentFeesTableReferences
                                            ._yearClassIdTable(db),
                                    referencedColumn:
                                        $$StudentFeesTableReferences
                                            ._yearClassIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (feeTypeId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.feeTypeId,
                                    referencedTable:
                                        $$StudentFeesTableReferences
                                            ._feeTypeIdTable(db),
                                    referencedColumn:
                                        $$StudentFeesTableReferences
                                            ._feeTypeIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (feeTransactionsRefs)
                        await $_getPrefetchedData<
                          StudentFeesData,
                          $StudentFeesTable,
                          FeeTransactionsData
                        >(
                          currentTable: table,
                          referencedTable: $$StudentFeesTableReferences
                              ._feeTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentFeesTableReferences(
                                db,
                                table,
                                p0,
                              ).feeTransactionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.studentFeeId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$StudentFeesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentFeesTable,
      StudentFeesData,
      $$StudentFeesTableFilterComposer,
      $$StudentFeesTableOrderingComposer,
      $$StudentFeesTableAnnotationComposer,
      $$StudentFeesTableCreateCompanionBuilder,
      $$StudentFeesTableUpdateCompanionBuilder,
      (StudentFeesData, $$StudentFeesTableReferences),
      StudentFeesData,
      PrefetchHooks Function({
        bool studentId,
        bool academicYearId,
        bool yearClassId,
        bool feeTypeId,
        bool feeTransactionsRefs,
      })
    >;
typedef $$ReceiptsTableCreateCompanionBuilder =
    ReceiptsCompanion Function({
      Value<int> id,
      required String receiptNo,
      required int studentId,
      required double totalAmount,
      Value<DateTime> createdAt,
    });
typedef $$ReceiptsTableUpdateCompanionBuilder =
    ReceiptsCompanion Function({
      Value<int> id,
      Value<String> receiptNo,
      Value<int> studentId,
      Value<double> totalAmount,
      Value<DateTime> createdAt,
    });

final class $$ReceiptsTableReferences
    extends BaseReferences<_$AppDatabase, $ReceiptsTable, ReceiptsData> {
  $$ReceiptsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $StudentsTable _studentIdTable(_$AppDatabase db) => db.students
      .createAlias($_aliasNameGenerator(db.receipts.studentId, db.students.id));

  $$StudentsTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<int>('student_id')!;

    final manager = $$StudentsTableTableManager(
      $_db,
      $_db.students,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$FeeTransactionsTable, List<FeeTransactionsData>>
  _feeTransactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.feeTransactions,
    aliasName: $_aliasNameGenerator(
      db.receipts.id,
      db.feeTransactions.receiptId,
    ),
  );

  $$FeeTransactionsTableProcessedTableManager get feeTransactionsRefs {
    final manager = $$FeeTransactionsTableTableManager(
      $_db,
      $_db.feeTransactions,
    ).filter((f) => f.receiptId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _feeTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ReceiptsTableFilterComposer
    extends Composer<_$AppDatabase, $ReceiptsTable> {
  $$ReceiptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$StudentsTableFilterComposer get studentId {
    final $$StudentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableFilterComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> feeTransactionsRefs(
    Expression<bool> Function($$FeeTransactionsTableFilterComposer f) f,
  ) {
    final $$FeeTransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feeTransactions,
      getReferencedColumn: (t) => t.receiptId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeTransactionsTableFilterComposer(
            $db: $db,
            $table: $db.feeTransactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ReceiptsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReceiptsTable> {
  $$ReceiptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$StudentsTableOrderingComposer get studentId {
    final $$StudentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableOrderingComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReceiptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReceiptsTable> {
  $$ReceiptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get receiptNo =>
      $composableBuilder(column: $table.receiptNo, builder: (column) => column);

  GeneratedColumn<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$StudentsTableAnnotationComposer get studentId {
    final $$StudentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableAnnotationComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> feeTransactionsRefs<T extends Object>(
    Expression<T> Function($$FeeTransactionsTableAnnotationComposer a) f,
  ) {
    final $$FeeTransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feeTransactions,
      getReferencedColumn: (t) => t.receiptId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeeTransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.feeTransactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ReceiptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReceiptsTable,
          ReceiptsData,
          $$ReceiptsTableFilterComposer,
          $$ReceiptsTableOrderingComposer,
          $$ReceiptsTableAnnotationComposer,
          $$ReceiptsTableCreateCompanionBuilder,
          $$ReceiptsTableUpdateCompanionBuilder,
          (ReceiptsData, $$ReceiptsTableReferences),
          ReceiptsData,
          PrefetchHooks Function({bool studentId, bool feeTransactionsRefs})
        > {
  $$ReceiptsTableTableManager(_$AppDatabase db, $ReceiptsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReceiptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReceiptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReceiptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> receiptNo = const Value.absent(),
                Value<int> studentId = const Value.absent(),
                Value<double> totalAmount = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ReceiptsCompanion(
                id: id,
                receiptNo: receiptNo,
                studentId: studentId,
                totalAmount: totalAmount,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String receiptNo,
                required int studentId,
                required double totalAmount,
                Value<DateTime> createdAt = const Value.absent(),
              }) => ReceiptsCompanion.insert(
                id: id,
                receiptNo: receiptNo,
                studentId: studentId,
                totalAmount: totalAmount,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReceiptsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({studentId = false, feeTransactionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (feeTransactionsRefs) db.feeTransactions,
                  ],
                  addJoins:
                      <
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
                        if (studentId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.studentId,
                                    referencedTable: $$ReceiptsTableReferences
                                        ._studentIdTable(db),
                                    referencedColumn: $$ReceiptsTableReferences
                                        ._studentIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (feeTransactionsRefs)
                        await $_getPrefetchedData<
                          ReceiptsData,
                          $ReceiptsTable,
                          FeeTransactionsData
                        >(
                          currentTable: table,
                          referencedTable: $$ReceiptsTableReferences
                              ._feeTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ReceiptsTableReferences(
                                db,
                                table,
                                p0,
                              ).feeTransactionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.receiptId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ReceiptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReceiptsTable,
      ReceiptsData,
      $$ReceiptsTableFilterComposer,
      $$ReceiptsTableOrderingComposer,
      $$ReceiptsTableAnnotationComposer,
      $$ReceiptsTableCreateCompanionBuilder,
      $$ReceiptsTableUpdateCompanionBuilder,
      (ReceiptsData, $$ReceiptsTableReferences),
      ReceiptsData,
      PrefetchHooks Function({bool studentId, bool feeTransactionsRefs})
    >;
typedef $$FeeTransactionsTableCreateCompanionBuilder =
    FeeTransactionsCompanion Function({
      Value<int> id,
      required int studentFeeId,
      required int receiptId,
      required double amount,
      required String paymentMode,
      Value<DateTime> paidAt,
    });
typedef $$FeeTransactionsTableUpdateCompanionBuilder =
    FeeTransactionsCompanion Function({
      Value<int> id,
      Value<int> studentFeeId,
      Value<int> receiptId,
      Value<double> amount,
      Value<String> paymentMode,
      Value<DateTime> paidAt,
    });

final class $$FeeTransactionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $FeeTransactionsTable,
          FeeTransactionsData
        > {
  $$FeeTransactionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentFeesTable _studentFeeIdTable(_$AppDatabase db) =>
      db.studentFees.createAlias(
        $_aliasNameGenerator(
          db.feeTransactions.studentFeeId,
          db.studentFees.id,
        ),
      );

  $$StudentFeesTableProcessedTableManager get studentFeeId {
    final $_column = $_itemColumn<int>('student_fee_id')!;

    final manager = $$StudentFeesTableTableManager(
      $_db,
      $_db.studentFees,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentFeeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ReceiptsTable _receiptIdTable(_$AppDatabase db) =>
      db.receipts.createAlias(
        $_aliasNameGenerator(db.feeTransactions.receiptId, db.receipts.id),
      );

  $$ReceiptsTableProcessedTableManager get receiptId {
    final $_column = $_itemColumn<int>('receipt_id')!;

    final manager = $$ReceiptsTableTableManager(
      $_db,
      $_db.receipts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_receiptIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FeeTransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $FeeTransactionsTable> {
  $$FeeTransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  $$StudentFeesTableFilterComposer get studentFeeId {
    final $$StudentFeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentFeeId,
      referencedTable: $db.studentFees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentFeesTableFilterComposer(
            $db: $db,
            $table: $db.studentFees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ReceiptsTableFilterComposer get receiptId {
    final $$ReceiptsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.receiptId,
      referencedTable: $db.receipts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceiptsTableFilterComposer(
            $db: $db,
            $table: $db.receipts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeeTransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $FeeTransactionsTable> {
  $$FeeTransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$StudentFeesTableOrderingComposer get studentFeeId {
    final $$StudentFeesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentFeeId,
      referencedTable: $db.studentFees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentFeesTableOrderingComposer(
            $db: $db,
            $table: $db.studentFees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ReceiptsTableOrderingComposer get receiptId {
    final $$ReceiptsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.receiptId,
      referencedTable: $db.receipts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceiptsTableOrderingComposer(
            $db: $db,
            $table: $db.receipts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeeTransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeeTransactionsTable> {
  $$FeeTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  $$StudentFeesTableAnnotationComposer get studentFeeId {
    final $$StudentFeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentFeeId,
      referencedTable: $db.studentFees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentFeesTableAnnotationComposer(
            $db: $db,
            $table: $db.studentFees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ReceiptsTableAnnotationComposer get receiptId {
    final $$ReceiptsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.receiptId,
      referencedTable: $db.receipts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceiptsTableAnnotationComposer(
            $db: $db,
            $table: $db.receipts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeeTransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeeTransactionsTable,
          FeeTransactionsData,
          $$FeeTransactionsTableFilterComposer,
          $$FeeTransactionsTableOrderingComposer,
          $$FeeTransactionsTableAnnotationComposer,
          $$FeeTransactionsTableCreateCompanionBuilder,
          $$FeeTransactionsTableUpdateCompanionBuilder,
          (FeeTransactionsData, $$FeeTransactionsTableReferences),
          FeeTransactionsData,
          PrefetchHooks Function({bool studentFeeId, bool receiptId})
        > {
  $$FeeTransactionsTableTableManager(
    _$AppDatabase db,
    $FeeTransactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeeTransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeeTransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeeTransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> studentFeeId = const Value.absent(),
                Value<int> receiptId = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> paymentMode = const Value.absent(),
                Value<DateTime> paidAt = const Value.absent(),
              }) => FeeTransactionsCompanion(
                id: id,
                studentFeeId: studentFeeId,
                receiptId: receiptId,
                amount: amount,
                paymentMode: paymentMode,
                paidAt: paidAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int studentFeeId,
                required int receiptId,
                required double amount,
                required String paymentMode,
                Value<DateTime> paidAt = const Value.absent(),
              }) => FeeTransactionsCompanion.insert(
                id: id,
                studentFeeId: studentFeeId,
                receiptId: receiptId,
                amount: amount,
                paymentMode: paymentMode,
                paidAt: paidAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FeeTransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({studentFeeId = false, receiptId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                    if (studentFeeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.studentFeeId,
                                referencedTable:
                                    $$FeeTransactionsTableReferences
                                        ._studentFeeIdTable(db),
                                referencedColumn:
                                    $$FeeTransactionsTableReferences
                                        ._studentFeeIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (receiptId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.receiptId,
                                referencedTable:
                                    $$FeeTransactionsTableReferences
                                        ._receiptIdTable(db),
                                referencedColumn:
                                    $$FeeTransactionsTableReferences
                                        ._receiptIdTable(db)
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

typedef $$FeeTransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeeTransactionsTable,
      FeeTransactionsData,
      $$FeeTransactionsTableFilterComposer,
      $$FeeTransactionsTableOrderingComposer,
      $$FeeTransactionsTableAnnotationComposer,
      $$FeeTransactionsTableCreateCompanionBuilder,
      $$FeeTransactionsTableUpdateCompanionBuilder,
      (FeeTransactionsData, $$FeeTransactionsTableReferences),
      FeeTransactionsData,
      PrefetchHooks Function({bool studentFeeId, bool receiptId})
    >;
typedef $$StaffsTableCreateCompanionBuilder =
    StaffsCompanion Function({
      Value<int> id,
      required String name,
      required int roleId,
      required double salary,
      Value<String?> phone,
      Value<String?> address,
      Value<String?> imageUrl,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$StaffsTableUpdateCompanionBuilder =
    StaffsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> roleId,
      Value<double> salary,
      Value<String?> phone,
      Value<String?> address,
      Value<String?> imageUrl,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$StaffsTableReferences
    extends BaseReferences<_$AppDatabase, $StaffsTable, StaffsData> {
  $$StaffsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RolesTable _roleIdTable(_$AppDatabase db) =>
      db.roles.createAlias($_aliasNameGenerator(db.staffs.roleId, db.roles.id));

  $$RolesTableProcessedTableManager get roleId {
    final $_column = $_itemColumn<int>('role_id')!;

    final manager = $$RolesTableTableManager(
      $_db,
      $_db.roles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SalaryRecordsTable, List<SalaryRecordsData>>
  _salaryRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.salaryRecords,
    aliasName: $_aliasNameGenerator(db.staffs.id, db.salaryRecords.staffId),
  );

  $$SalaryRecordsTableProcessedTableManager get salaryRecordsRefs {
    final manager = $$SalaryRecordsTableTableManager(
      $_db,
      $_db.salaryRecords,
    ).filter((f) => f.staffId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_salaryRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StaffsTableFilterComposer
    extends Composer<_$AppDatabase, $StaffsTable> {
  $$StaffsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get salary => $composableBuilder(
    column: $table.salary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$RolesTableFilterComposer get roleId {
    final $$RolesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roleId,
      referencedTable: $db.roles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RolesTableFilterComposer(
            $db: $db,
            $table: $db.roles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> salaryRecordsRefs(
    Expression<bool> Function($$SalaryRecordsTableFilterComposer f) f,
  ) {
    final $$SalaryRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.salaryRecords,
      getReferencedColumn: (t) => t.staffId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRecordsTableFilterComposer(
            $db: $db,
            $table: $db.salaryRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StaffsTableOrderingComposer
    extends Composer<_$AppDatabase, $StaffsTable> {
  $$StaffsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get salary => $composableBuilder(
    column: $table.salary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$RolesTableOrderingComposer get roleId {
    final $$RolesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roleId,
      referencedTable: $db.roles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RolesTableOrderingComposer(
            $db: $db,
            $table: $db.roles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StaffsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StaffsTable> {
  $$StaffsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get salary =>
      $composableBuilder(column: $table.salary, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$RolesTableAnnotationComposer get roleId {
    final $$RolesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roleId,
      referencedTable: $db.roles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RolesTableAnnotationComposer(
            $db: $db,
            $table: $db.roles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> salaryRecordsRefs<T extends Object>(
    Expression<T> Function($$SalaryRecordsTableAnnotationComposer a) f,
  ) {
    final $$SalaryRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.salaryRecords,
      getReferencedColumn: (t) => t.staffId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.salaryRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StaffsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StaffsTable,
          StaffsData,
          $$StaffsTableFilterComposer,
          $$StaffsTableOrderingComposer,
          $$StaffsTableAnnotationComposer,
          $$StaffsTableCreateCompanionBuilder,
          $$StaffsTableUpdateCompanionBuilder,
          (StaffsData, $$StaffsTableReferences),
          StaffsData,
          PrefetchHooks Function({bool roleId, bool salaryRecordsRefs})
        > {
  $$StaffsTableTableManager(_$AppDatabase db, $StaffsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StaffsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StaffsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StaffsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> roleId = const Value.absent(),
                Value<double> salary = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => StaffsCompanion(
                id: id,
                name: name,
                roleId: roleId,
                salary: salary,
                phone: phone,
                address: address,
                imageUrl: imageUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int roleId,
                required double salary,
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => StaffsCompanion.insert(
                id: id,
                name: name,
                roleId: roleId,
                salary: salary,
                phone: phone,
                address: address,
                imageUrl: imageUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$StaffsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({roleId = false, salaryRecordsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (salaryRecordsRefs) db.salaryRecords,
              ],
              addJoins:
                  <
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
                    if (roleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.roleId,
                                referencedTable: $$StaffsTableReferences
                                    ._roleIdTable(db),
                                referencedColumn: $$StaffsTableReferences
                                    ._roleIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (salaryRecordsRefs)
                    await $_getPrefetchedData<
                      StaffsData,
                      $StaffsTable,
                      SalaryRecordsData
                    >(
                      currentTable: table,
                      referencedTable: $$StaffsTableReferences
                          ._salaryRecordsRefsTable(db),
                      managerFromTypedResult: (p0) => $$StaffsTableReferences(
                        db,
                        table,
                        p0,
                      ).salaryRecordsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.staffId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$StaffsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StaffsTable,
      StaffsData,
      $$StaffsTableFilterComposer,
      $$StaffsTableOrderingComposer,
      $$StaffsTableAnnotationComposer,
      $$StaffsTableCreateCompanionBuilder,
      $$StaffsTableUpdateCompanionBuilder,
      (StaffsData, $$StaffsTableReferences),
      StaffsData,
      PrefetchHooks Function({bool roleId, bool salaryRecordsRefs})
    >;
typedef $$SalaryRecordsTableCreateCompanionBuilder =
    SalaryRecordsCompanion Function({
      Value<int> id,
      required int staffId,
      required int month,
      required double totalSalary,
      Value<double> paidAmount,
    });
typedef $$SalaryRecordsTableUpdateCompanionBuilder =
    SalaryRecordsCompanion Function({
      Value<int> id,
      Value<int> staffId,
      Value<int> month,
      Value<double> totalSalary,
      Value<double> paidAmount,
    });

final class $$SalaryRecordsTableReferences
    extends
        BaseReferences<_$AppDatabase, $SalaryRecordsTable, SalaryRecordsData> {
  $$SalaryRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StaffsTable _staffIdTable(_$AppDatabase db) => db.staffs.createAlias(
    $_aliasNameGenerator(db.salaryRecords.staffId, db.staffs.id),
  );

  $$StaffsTableProcessedTableManager get staffId {
    final $_column = $_itemColumn<int>('staff_id')!;

    final manager = $$StaffsTableTableManager(
      $_db,
      $_db.staffs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_staffIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SalaryPaymentsTable, List<SalaryPaymentsData>>
  _salaryPaymentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.salaryPayments,
    aliasName: $_aliasNameGenerator(
      db.salaryRecords.id,
      db.salaryPayments.salaryRecordId,
    ),
  );

  $$SalaryPaymentsTableProcessedTableManager get salaryPaymentsRefs {
    final manager = $$SalaryPaymentsTableTableManager(
      $_db,
      $_db.salaryPayments,
    ).filter((f) => f.salaryRecordId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_salaryPaymentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SalaryRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $SalaryRecordsTable> {
  $$SalaryRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalSalary => $composableBuilder(
    column: $table.totalSalary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnFilters(column),
  );

  $$StaffsTableFilterComposer get staffId {
    final $$StaffsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.staffId,
      referencedTable: $db.staffs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StaffsTableFilterComposer(
            $db: $db,
            $table: $db.staffs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> salaryPaymentsRefs(
    Expression<bool> Function($$SalaryPaymentsTableFilterComposer f) f,
  ) {
    final $$SalaryPaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.salaryPayments,
      getReferencedColumn: (t) => t.salaryRecordId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryPaymentsTableFilterComposer(
            $db: $db,
            $table: $db.salaryPayments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SalaryRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $SalaryRecordsTable> {
  $$SalaryRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalSalary => $composableBuilder(
    column: $table.totalSalary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnOrderings(column),
  );

  $$StaffsTableOrderingComposer get staffId {
    final $$StaffsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.staffId,
      referencedTable: $db.staffs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StaffsTableOrderingComposer(
            $db: $db,
            $table: $db.staffs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalaryRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalaryRecordsTable> {
  $$SalaryRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<double> get totalSalary => $composableBuilder(
    column: $table.totalSalary,
    builder: (column) => column,
  );

  GeneratedColumn<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => column,
  );

  $$StaffsTableAnnotationComposer get staffId {
    final $$StaffsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.staffId,
      referencedTable: $db.staffs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StaffsTableAnnotationComposer(
            $db: $db,
            $table: $db.staffs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> salaryPaymentsRefs<T extends Object>(
    Expression<T> Function($$SalaryPaymentsTableAnnotationComposer a) f,
  ) {
    final $$SalaryPaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.salaryPayments,
      getReferencedColumn: (t) => t.salaryRecordId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryPaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.salaryPayments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SalaryRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalaryRecordsTable,
          SalaryRecordsData,
          $$SalaryRecordsTableFilterComposer,
          $$SalaryRecordsTableOrderingComposer,
          $$SalaryRecordsTableAnnotationComposer,
          $$SalaryRecordsTableCreateCompanionBuilder,
          $$SalaryRecordsTableUpdateCompanionBuilder,
          (SalaryRecordsData, $$SalaryRecordsTableReferences),
          SalaryRecordsData,
          PrefetchHooks Function({bool staffId, bool salaryPaymentsRefs})
        > {
  $$SalaryRecordsTableTableManager(_$AppDatabase db, $SalaryRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalaryRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalaryRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalaryRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> staffId = const Value.absent(),
                Value<int> month = const Value.absent(),
                Value<double> totalSalary = const Value.absent(),
                Value<double> paidAmount = const Value.absent(),
              }) => SalaryRecordsCompanion(
                id: id,
                staffId: staffId,
                month: month,
                totalSalary: totalSalary,
                paidAmount: paidAmount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int staffId,
                required int month,
                required double totalSalary,
                Value<double> paidAmount = const Value.absent(),
              }) => SalaryRecordsCompanion.insert(
                id: id,
                staffId: staffId,
                month: month,
                totalSalary: totalSalary,
                paidAmount: paidAmount,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SalaryRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({staffId = false, salaryPaymentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (salaryPaymentsRefs) db.salaryPayments,
                  ],
                  addJoins:
                      <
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
                        if (staffId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.staffId,
                                    referencedTable:
                                        $$SalaryRecordsTableReferences
                                            ._staffIdTable(db),
                                    referencedColumn:
                                        $$SalaryRecordsTableReferences
                                            ._staffIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (salaryPaymentsRefs)
                        await $_getPrefetchedData<
                          SalaryRecordsData,
                          $SalaryRecordsTable,
                          SalaryPaymentsData
                        >(
                          currentTable: table,
                          referencedTable: $$SalaryRecordsTableReferences
                              ._salaryPaymentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SalaryRecordsTableReferences(
                                db,
                                table,
                                p0,
                              ).salaryPaymentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.salaryRecordId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SalaryRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalaryRecordsTable,
      SalaryRecordsData,
      $$SalaryRecordsTableFilterComposer,
      $$SalaryRecordsTableOrderingComposer,
      $$SalaryRecordsTableAnnotationComposer,
      $$SalaryRecordsTableCreateCompanionBuilder,
      $$SalaryRecordsTableUpdateCompanionBuilder,
      (SalaryRecordsData, $$SalaryRecordsTableReferences),
      SalaryRecordsData,
      PrefetchHooks Function({bool staffId, bool salaryPaymentsRefs})
    >;
typedef $$SalaryPaymentsTableCreateCompanionBuilder =
    SalaryPaymentsCompanion Function({
      Value<int> id,
      required int salaryRecordId,
      required double amount,
      Value<DateTime> paidAt,
    });
typedef $$SalaryPaymentsTableUpdateCompanionBuilder =
    SalaryPaymentsCompanion Function({
      Value<int> id,
      Value<int> salaryRecordId,
      Value<double> amount,
      Value<DateTime> paidAt,
    });

final class $$SalaryPaymentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SalaryPaymentsTable,
          SalaryPaymentsData
        > {
  $$SalaryPaymentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SalaryRecordsTable _salaryRecordIdTable(_$AppDatabase db) =>
      db.salaryRecords.createAlias(
        $_aliasNameGenerator(
          db.salaryPayments.salaryRecordId,
          db.salaryRecords.id,
        ),
      );

  $$SalaryRecordsTableProcessedTableManager get salaryRecordId {
    final $_column = $_itemColumn<int>('salary_record_id')!;

    final manager = $$SalaryRecordsTableTableManager(
      $_db,
      $_db.salaryRecords,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_salaryRecordIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SalaryPaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $SalaryPaymentsTable> {
  $$SalaryPaymentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SalaryRecordsTableFilterComposer get salaryRecordId {
    final $$SalaryRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.salaryRecordId,
      referencedTable: $db.salaryRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRecordsTableFilterComposer(
            $db: $db,
            $table: $db.salaryRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalaryPaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $SalaryPaymentsTable> {
  $$SalaryPaymentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SalaryRecordsTableOrderingComposer get salaryRecordId {
    final $$SalaryRecordsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.salaryRecordId,
      referencedTable: $db.salaryRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRecordsTableOrderingComposer(
            $db: $db,
            $table: $db.salaryRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalaryPaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalaryPaymentsTable> {
  $$SalaryPaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  $$SalaryRecordsTableAnnotationComposer get salaryRecordId {
    final $$SalaryRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.salaryRecordId,
      referencedTable: $db.salaryRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.salaryRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalaryPaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalaryPaymentsTable,
          SalaryPaymentsData,
          $$SalaryPaymentsTableFilterComposer,
          $$SalaryPaymentsTableOrderingComposer,
          $$SalaryPaymentsTableAnnotationComposer,
          $$SalaryPaymentsTableCreateCompanionBuilder,
          $$SalaryPaymentsTableUpdateCompanionBuilder,
          (SalaryPaymentsData, $$SalaryPaymentsTableReferences),
          SalaryPaymentsData,
          PrefetchHooks Function({bool salaryRecordId})
        > {
  $$SalaryPaymentsTableTableManager(
    _$AppDatabase db,
    $SalaryPaymentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalaryPaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalaryPaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalaryPaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> salaryRecordId = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<DateTime> paidAt = const Value.absent(),
              }) => SalaryPaymentsCompanion(
                id: id,
                salaryRecordId: salaryRecordId,
                amount: amount,
                paidAt: paidAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int salaryRecordId,
                required double amount,
                Value<DateTime> paidAt = const Value.absent(),
              }) => SalaryPaymentsCompanion.insert(
                id: id,
                salaryRecordId: salaryRecordId,
                amount: amount,
                paidAt: paidAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SalaryPaymentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({salaryRecordId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                    if (salaryRecordId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.salaryRecordId,
                                referencedTable: $$SalaryPaymentsTableReferences
                                    ._salaryRecordIdTable(db),
                                referencedColumn:
                                    $$SalaryPaymentsTableReferences
                                        ._salaryRecordIdTable(db)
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

typedef $$SalaryPaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalaryPaymentsTable,
      SalaryPaymentsData,
      $$SalaryPaymentsTableFilterComposer,
      $$SalaryPaymentsTableOrderingComposer,
      $$SalaryPaymentsTableAnnotationComposer,
      $$SalaryPaymentsTableCreateCompanionBuilder,
      $$SalaryPaymentsTableUpdateCompanionBuilder,
      (SalaryPaymentsData, $$SalaryPaymentsTableReferences),
      SalaryPaymentsData,
      PrefetchHooks Function({bool salaryRecordId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SchoolsTableTableManager get schools =>
      $$SchoolsTableTableManager(_db, _db.schools);
  $$RolesTableTableManager get roles =>
      $$RolesTableTableManager(_db, _db.roles);
  $$AcademicYearsTableTableManager get academicYears =>
      $$AcademicYearsTableTableManager(_db, _db.academicYears);
  $$MasterClassesTableTableManager get masterClasses =>
      $$MasterClassesTableTableManager(_db, _db.masterClasses);
  $$MasterSubjectsTableTableManager get masterSubjects =>
      $$MasterSubjectsTableTableManager(_db, _db.masterSubjects);
  $$YearClassesTableTableManager get yearClasses =>
      $$YearClassesTableTableManager(_db, _db.yearClasses);
  $$SectionsTableTableManager get sections =>
      $$SectionsTableTableManager(_db, _db.sections);
  $$YearClassSubjectsTableTableManager get yearClassSubjects =>
      $$YearClassSubjectsTableTableManager(_db, _db.yearClassSubjects);
  $$StudentsTableTableManager get students =>
      $$StudentsTableTableManager(_db, _db.students);
  $$StudentEnrollmentsTableTableManager get studentEnrollments =>
      $$StudentEnrollmentsTableTableManager(_db, _db.studentEnrollments);
  $$FeeTypesTableTableManager get feeTypes =>
      $$FeeTypesTableTableManager(_db, _db.feeTypes);
  $$FeeStructuresTableTableManager get feeStructures =>
      $$FeeStructuresTableTableManager(_db, _db.feeStructures);
  $$StudentFeesTableTableManager get studentFees =>
      $$StudentFeesTableTableManager(_db, _db.studentFees);
  $$ReceiptsTableTableManager get receipts =>
      $$ReceiptsTableTableManager(_db, _db.receipts);
  $$FeeTransactionsTableTableManager get feeTransactions =>
      $$FeeTransactionsTableTableManager(_db, _db.feeTransactions);
  $$StaffsTableTableManager get staffs =>
      $$StaffsTableTableManager(_db, _db.staffs);
  $$SalaryRecordsTableTableManager get salaryRecords =>
      $$SalaryRecordsTableTableManager(_db, _db.salaryRecords);
  $$SalaryPaymentsTableTableManager get salaryPayments =>
      $$SalaryPaymentsTableTableManager(_db, _db.salaryPayments);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SchoolsTable extends Schools with TableInfo<$SchoolsTable, School> {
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
  List<GeneratedColumn> get $columns => [id, name, address, phone, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schools';
  @override
  VerificationContext validateIntegrity(
    Insertable<School> instance, {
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
  School map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return School(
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
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SchoolsTable createAlias(String alias) {
    return $SchoolsTable(attachedDatabase, alias);
  }
}

class School extends DataClass implements Insertable<School> {
  final int id;
  final String name;
  final String? address;
  final String? phone;
  final DateTime createdAt;
  const School({
    required this.id,
    required this.name,
    this.address,
    this.phone,
    required this.createdAt,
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
    map['created_at'] = Variable<DateTime>(createdAt);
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
      createdAt: Value(createdAt),
    );
  }

  factory School.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return School(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      address: serializer.fromJson<String?>(json['address']),
      phone: serializer.fromJson<String?>(json['phone']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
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
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  School copyWith({
    int? id,
    String? name,
    Value<String?> address = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    DateTime? createdAt,
  }) => School(
    id: id ?? this.id,
    name: name ?? this.name,
    address: address.present ? address.value : this.address,
    phone: phone.present ? phone.value : this.phone,
    createdAt: createdAt ?? this.createdAt,
  );
  School copyWithCompanion(SchoolsCompanion data) {
    return School(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      address: data.address.present ? data.address.value : this.address,
      phone: data.phone.present ? data.phone.value : this.phone,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('School(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('phone: $phone, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, address, phone, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is School &&
          other.id == this.id &&
          other.name == this.name &&
          other.address == this.address &&
          other.phone == this.phone &&
          other.createdAt == this.createdAt);
}

class SchoolsCompanion extends UpdateCompanion<School> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> address;
  final Value<String?> phone;
  final Value<DateTime> createdAt;
  const SchoolsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.address = const Value.absent(),
    this.phone = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SchoolsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.address = const Value.absent(),
    this.phone = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<School> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? address,
    Expression<String>? phone,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (address != null) 'address': address,
      if (phone != null) 'phone': phone,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SchoolsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? address,
    Value<String?>? phone,
    Value<DateTime>? createdAt,
  }) {
    return SchoolsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      phone: phone ?? this.phone,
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
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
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
  List<GeneratedColumn> get $columns => [id, name, isActive];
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
  final bool isActive;
  const MasterSubjectData({
    required this.id,
    required this.name,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  MasterSubjectsCompanion toCompanion(bool nullToAbsent) {
    return MasterSubjectsCompanion(
      id: Value(id),
      name: Value(name),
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
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  MasterSubjectData copyWith({int? id, String? name, bool? isActive}) =>
      MasterSubjectData(
        id: id ?? this.id,
        name: name ?? this.name,
        isActive: isActive ?? this.isActive,
      );
  MasterSubjectData copyWithCompanion(MasterSubjectsCompanion data) {
    return MasterSubjectData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MasterSubjectData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MasterSubjectData &&
          other.id == this.id &&
          other.name == this.name &&
          other.isActive == this.isActive);
}

class MasterSubjectsCompanion extends UpdateCompanion<MasterSubjectData> {
  final Value<int> id;
  final Value<String> name;
  final Value<bool> isActive;
  const MasterSubjectsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  MasterSubjectsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.isActive = const Value.absent(),
  }) : name = Value(name);
  static Insertable<MasterSubjectData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isActive != null) 'is_active': isActive,
    });
  }

  MasterSubjectsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<bool>? isActive,
  }) {
    return MasterSubjectsCompanion(
      id: id ?? this.id,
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
    return (StringBuffer('MasterSubjectsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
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

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SchoolsTable schools = $SchoolsTable(this);
  late final $AcademicYearsTable academicYears = $AcademicYearsTable(this);
  late final $MasterClassesTable masterClasses = $MasterClassesTable(this);
  late final $MasterSubjectsTable masterSubjects = $MasterSubjectsTable(this);
  late final $YearClassesTable yearClasses = $YearClassesTable(this);
  late final $SectionsTable sections = $SectionsTable(this);
  late final $YearClassSubjectsTable yearClassSubjects =
      $YearClassSubjectsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    schools,
    academicYears,
    masterClasses,
    masterSubjects,
    yearClasses,
    sections,
    yearClassSubjects,
  ];
}

typedef $$SchoolsTableCreateCompanionBuilder =
    SchoolsCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> address,
      Value<String?> phone,
      Value<DateTime> createdAt,
    });
typedef $$SchoolsTableUpdateCompanionBuilder =
    SchoolsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> address,
      Value<String?> phone,
      Value<DateTime> createdAt,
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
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

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SchoolsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SchoolsTable,
          School,
          $$SchoolsTableFilterComposer,
          $$SchoolsTableOrderingComposer,
          $$SchoolsTableAnnotationComposer,
          $$SchoolsTableCreateCompanionBuilder,
          $$SchoolsTableUpdateCompanionBuilder,
          (School, BaseReferences<_$AppDatabase, $SchoolsTable, School>),
          School,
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
                Value<DateTime> createdAt = const Value.absent(),
              }) => SchoolsCompanion(
                id: id,
                name: name,
                address: address,
                phone: phone,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> address = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SchoolsCompanion.insert(
                id: id,
                name: name,
                address: address,
                phone: phone,
                createdAt: createdAt,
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
      School,
      $$SchoolsTableFilterComposer,
      $$SchoolsTableOrderingComposer,
      $$SchoolsTableAnnotationComposer,
      $$SchoolsTableCreateCompanionBuilder,
      $$SchoolsTableUpdateCompanionBuilder,
      (School, BaseReferences<_$AppDatabase, $SchoolsTable, School>),
      School,
      PrefetchHooks Function()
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
          PrefetchHooks Function({bool yearClassesRefs})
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
          prefetchHooksCallback: ({yearClassesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (yearClassesRefs) db.yearClasses],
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
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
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
      PrefetchHooks Function({bool yearClassesRefs})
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
      Value<bool> isActive,
    });
typedef $$MasterSubjectsTableUpdateCompanionBuilder =
    MasterSubjectsCompanion Function({
      Value<int> id,
      Value<String> name,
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
                Value<bool> isActive = const Value.absent(),
              }) => MasterSubjectsCompanion(
                id: id,
                name: name,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<bool> isActive = const Value.absent(),
              }) => MasterSubjectsCompanion.insert(
                id: id,
                name: name,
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
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sectionsRefs) db.sections,
                    if (yearClassSubjectsRefs) db.yearClassSubjects,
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
          PrefetchHooks Function({bool yearClassId})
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
          prefetchHooksCallback: ({yearClassId = false}) {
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
                return [];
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
      PrefetchHooks Function({bool yearClassId})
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

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SchoolsTableTableManager get schools =>
      $$SchoolsTableTableManager(_db, _db.schools);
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
}

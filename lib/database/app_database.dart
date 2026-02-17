import 'dart:developer';
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class Schools extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get address => text().nullable()();
  TextColumn get phone => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('AcademicYearData')
class AcademicYears extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()(); // Example: 2025-26
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  BoolColumn get isActive => boolean().withDefault(const Constant(false))();
  BoolColumn get isClosed => boolean().withDefault(const Constant(false))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {name},
  ];
}

@DataClassName('MasterClassData')
class MasterClasses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get order => integer().withDefault(const Constant(0))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {name},
  ];
}

@DataClassName('MasterSubjectData')
class MasterSubjects extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {name},
  ];
}

@DataClassName('YearClassData')
class YearClasses extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get academicYearId => integer().references(AcademicYears, #id)();

  IntColumn get masterClassId => integer().references(MasterClasses, #id)();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {academicYearId, masterClassId},
  ];
}

@DataClassName('SectionData')
class Sections extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get yearClassId => integer().references(YearClasses, #id)();

  TextColumn get name => text()();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {yearClassId, name},
  ];
}

@DataClassName('YearClassSubjectData')
class YearClassSubjects extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get yearClassId => integer().references(YearClasses, #id)();

  IntColumn get masterSubjectId => integer().references(MasterSubjects, #id)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {yearClassId, masterSubjectId},
  ];
}

@DriftDatabase(
  tables: [
    Schools,
    AcademicYears,
    MasterClasses,
    MasterSubjects,
    YearClasses,
    Sections,
    YearClassSubjects,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 8;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      await m.createAll();
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    log('DIR: ${dir.path}');
    final file = File(p.join(dir.path, 'school_erp.db'));

    final db = NativeDatabase(
      file,
      setup: (rawDb) {
        rawDb.execute('PRAGMA foreign_keys = ON;');
        rawDb.execute('PRAGMA journal_mode = WAL;');
      },
    );

    return db;
  });
}


// flutter pub run build_runner build --delete-conflicting-outputs
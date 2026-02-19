import 'dart:developer';
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DataClassName('SchoolsData')
class Schools extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get address => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get logoPath => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('RolesData')
class Roles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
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
  TextColumn get code => text()();
  TextColumn get description => text().nullable()();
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

@DataClassName('StudentsData')
class Students extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get registrationNo => text()();
  TextColumn get firstName => text()();
  TextColumn get lastName => text().nullable()();
  DateTimeColumn get dob => dateTime()();
  TextColumn get gender => text()();
  TextColumn get phone => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {registrationNo},
  ];
}

@DataClassName('StudentsEnrollmentData')
class StudentEnrollments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get academicYearId => integer().references(AcademicYears, #id)();
  IntColumn get yearClassId => integer().references(YearClasses, #id)();
  IntColumn get sectionId => integer().references(Sections, #id)();
  IntColumn get rollNo => integer()();
  BoolColumn get isPromoted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get enrolledAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {studentId, academicYearId},
  ];
}

// fee & salary management
@DataClassName('FeeTypesData')
class FeeTypes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {name},
  ];
}

@DataClassName('FeeStructuresData')
class FeeStructures extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get academicYearId => integer().references(AcademicYears, #id)();
  IntColumn get yearClassId => integer().references(YearClasses, #id)();
  IntColumn get feeTypeId => integer().references(FeeTypes, #id)();
  RealColumn get amount => real()();
  BoolColumn get isMonthly => boolean().withDefault(const Constant(false))();
  IntColumn get month => integer().nullable()(); // 1-12
}

@DataClassName('StudentFeesData')
class StudentFees extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get academicYearId => integer().references(AcademicYears, #id)();
  IntColumn get yearClassId => integer().references(YearClasses, #id)();
  IntColumn get feeTypeId => integer().references(FeeTypes, #id)();
  IntColumn get month => integer().nullable()(); // 1-12
  RealColumn get totalAmount => real()();
  RealColumn get paidAmount => real().withDefault(const Constant(0))();
  IntColumn get installmentCount => integer().nullable()();
  RealColumn get installmentAmount => real().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  @override
  List<Set<Column>> get uniqueKeys => [
    {studentId, academicYearId, feeTypeId, month},
  ];
}

@DataClassName('ReceiptsData')
class Receipts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get receiptNo => text()();
  IntColumn get studentId => integer().references(Students, #id)();
  RealColumn get totalAmount => real()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {receiptNo},
  ];
}

@DataClassName('FeeTransactionsData')
class FeeTransactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get studentFeeId => integer().references(StudentFees, #id)();
  IntColumn get receiptId => integer().references(Receipts, #id)();
  RealColumn get amount => real()();
  TextColumn get paymentMode => text()();
  DateTimeColumn get paidAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('StaffsData')
class Staffs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get roleId => integer().references(Roles, #id)();
  RealColumn get salary => real()();
  TextColumn get phone => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('SalaryRecordsData')
class SalaryRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get staffId => integer().references(Staffs, #id)();
  IntColumn get month => integer()(); // 1-12
  RealColumn get totalSalary => real()();
  RealColumn get paidAmount => real().withDefault(const Constant(0))();
  @override
  List<Set<Column>> get uniqueKeys => [
    {staffId, month},
  ];
}

@DataClassName('SalaryPaymentsData')
class SalaryPayments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get salaryRecordId => integer().references(SalaryRecords, #id)();
  RealColumn get amount => real()();
  DateTimeColumn get paidAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(
  tables: [
    Schools,
    Roles,
    AcademicYears,
    MasterClasses,
    MasterSubjects,
    YearClasses,
    Sections,
    YearClassSubjects,
    Students,
    StudentEnrollments,
    FeeTypes,
    FeeStructures,
    StudentFees,
    Receipts,
    FeeTransactions,
    Staffs,
    SalaryRecords,
    SalaryPayments,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 13;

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
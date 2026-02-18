import 'package:drift/drift.dart';

import '../database/app_database.dart';

class SchoolRepository {
  final AppDatabase db;

  SchoolRepository(this.db);

  Future<SchoolsData?> getSchool() async {
    final result = await db.select(db.schools).get();
    if (result.isEmpty) return null;
    return result.first;
  }

  Future<void> createSchool({
    required String name,
    String? address,
    String? phone,
  }) async {
    await db
        .into(db.schools)
        .insert(
          SchoolsCompanion.insert(
            name: name,
            address: Value(address),
            phone: Value(phone),
          ),
        );
  }

  Future<void> createSchoolWithDefaults({
    required String schoolName,
    required String? address,
    required String? phone,
    required String? logoPath,
  }) async {
    await db.transaction(() async {
      /// 1️⃣ Create School
      await db
          .into(db.schools)
          .insert(
            SchoolsCompanion.insert(
              name: schoolName.trim(),
              address: Value(address),
              phone: Value(phone),
              logoPath: Value(logoPath),
            ),
          );

      /// 2️⃣ Generate Academic Year Automatically
      final academicYear = generateAcademicYear();

      /// 3️⃣ Deactivate previous academic years
      await (db.update(db.academicYears)
            ..where((tbl) => tbl.isActive.equals(true)))
          .write(const AcademicYearsCompanion(isActive: Value(false)));

      /// 4️⃣ Insert Academic Year
      await db
          .into(db.academicYears)
          .insert(
            AcademicYearsCompanion.insert(
              name: academicYear.name,
              startDate: academicYear.startDate,
              endDate: academicYear.endDate,
              isActive: const Value(true),
            ),
          );

      /// 5️⃣ Seed Classes 1–10
      final classList = List.generate(10, (index) => "${index + 1}");

      await db.batch((batch) {
        batch.insertAll(
          db.masterClasses,
          classList
              .map((name) => MasterClassesCompanion.insert(name: name))
              .toList(),
          mode: InsertMode.insertOrIgnore,
        );
      });

      /// 6️⃣ Seed Subjects
      Map<String, String> subjects = {
        "MTH": "Mathematics",
        "EN": "English",
        "SC": "Science",
        "COM": "Computer",
        "NP": "Nepali",
      };

      await db.batch((batch) {
        batch.insertAll(
          db.masterSubjects,
          subjects.entries
              .map(
                (entry) => MasterSubjectsCompanion.insert(
                  name: entry.value,
                  code: entry.key,
                ),
              )
              .toList(),
          mode: InsertMode.insertOrIgnore,
        );
      });
    });

    // fee types
    final feeType = ["Tuition", "Exam", "Admission", "Transport"];

    await db.batch((batch) {
      batch.insertAll(
        db.feeTypes,
        feeType.map((name) => FeeTypesCompanion.insert(name: name)).toList(),
        mode: InsertMode.insertOrIgnore,
      );
    });

    // roles
    final roles = [
      "principal",
      "teacher",
      "accountant",
      "librarian",
      "clerk",
      "peon",
      "other",
    ];

    await db.batch((batch) {
      batch.insertAll(
        db.roles,
        roles.map((name) => RolesCompanion.insert(name: name)).toList(),
        mode: InsertMode.insertOrIgnore,
      );
    });
  }
}

({String name, DateTime startDate, DateTime endDate}) generateAcademicYear() {
  final now = DateTime.now();

  final currentYear = now.year;

  /// Academic year starts in March
  const startMonth = 3;

  late int startYear;
  late int endYear;

  if (now.month >= startMonth) {
    // Example: April 2026 → 2026-2027
    startYear = currentYear;
    endYear = currentYear + 1;
  } else {
    // Example: Jan 2026 → 2025-2026
    startYear = currentYear - 1;
    endYear = currentYear;
  }

  final startDate = DateTime(startYear, startMonth, 1);
  final endDate = DateTime(
    endYear,
    startMonth,
    1,
  ).subtract(const Duration(days: 1));

  return (name: "$startYear-$endYear", startDate: startDate, endDate: endDate);
}

import 'package:drift/drift.dart';

import '../database/app_database.dart';

class AcademicYearRepository {
  final AppDatabase db;

  AcademicYearRepository(this.db);

  Future<void> createAcademicYear({
    required String name,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    await db.transaction(() async {
      // deactivate previous active year
      await (db.update(db.academicYears)
            ..where((tbl) => tbl.isActive.equals(true)))
          .write(const AcademicYearsCompanion(isActive: Value(false)));

      // insert new year as active
      await db
          .into(db.academicYears)
          .insert(
            AcademicYearsCompanion.insert(
              name: name,
              startDate: startDate,
              endDate: endDate,
              isActive: const Value(true),
            ),
          );
    });
  }

  Stream<List<AcademicYearData>> watchAcademicYears() {
    return db.select(db.academicYears).watch();
  }

  Future<AcademicYearData?> getActiveYear() async {
  return (db.select(db.academicYears)
        ..where((tbl) => tbl.isActive.equals(true)))
      .getSingleOrNull();
}

}

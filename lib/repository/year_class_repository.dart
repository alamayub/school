import '../database/app_database.dart';

class YearClassRepository {
  final AppDatabase db;

  YearClassRepository(this.db);

  Future<void> createYearClass({
    required int academicYearId,
    required int masterClassId,
    required List<String> sections,
    required List<int> subjectIds,
  }) async {
    await db.transaction(() async {
      // 1️⃣ Insert YearClass
      final yearClassId = await db.into(db.yearClasses).insert(
            YearClassesCompanion.insert(
              academicYearId: academicYearId,
              masterClassId: masterClassId,
            ),
          );

      // 2️⃣ Insert Sections
      for (final section in sections) {
        await db.into(db.sections).insert(
              SectionsCompanion.insert(
                yearClassId: yearClassId,
                name: section,
              ),
            );
      }

      // 3️⃣ Insert Subjects
      for (final subjectId in subjectIds) {
        await db.into(db.yearClassSubjects).insert(
              YearClassSubjectsCompanion.insert(
                yearClassId: yearClassId,
                masterSubjectId: subjectId,
              ),
            );
      }
    });
  }
}

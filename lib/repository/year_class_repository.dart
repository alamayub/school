import 'package:drift/drift.dart';

import '../database/app_database.dart';

class YearClassView {
  final int id;
  final String academicYearName;
  final String className;
  final List<String> sections;
  final List<String> subjects;

  YearClassView({
    required this.id,
    required this.academicYearName,
    required this.className,
    required this.sections,
    required this.subjects,
  });
}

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
      final yearClassId = await db
          .into(db.yearClasses)
          .insert(
            YearClassesCompanion.insert(
              academicYearId: academicYearId,
              masterClassId: masterClassId,
            ),
          );

      // 2️⃣ Insert Sections
      for (final section in sections) {
        await db
            .into(db.sections)
            .insert(
              SectionsCompanion.insert(yearClassId: yearClassId, name: section),
            );
      }

      // 3️⃣ Insert Subjects
      for (final subjectId in subjectIds) {
        await db
            .into(db.yearClassSubjects)
            .insert(
              YearClassSubjectsCompanion.insert(
                yearClassId: yearClassId,
                masterSubjectId: subjectId,
              ),
            );
      }
    });
  }

  Future<List<YearClassData>> getYearClassesByYear(int academicYearId) {
    return (db.select(
      db.yearClasses,
    )..where((tbl) => tbl.academicYearId.equals(academicYearId))).get();
  }

  Stream<List<YearClassView>> watchYearClasses() {
    final baseQuery = db.select(db.yearClasses).join([
      innerJoin(
        db.academicYears,
        db.academicYears.id.equalsExp(db.yearClasses.academicYearId),
      ),
      innerJoin(
        db.masterClasses,
        db.masterClasses.id.equalsExp(db.yearClasses.masterClassId),
      ),
    ]);

    return baseQuery.watch().asyncMap((rows) async {
      if (rows.isEmpty) return [];

      final yearClassIds = rows
          .map((r) => r.readTable(db.yearClasses).id)
          .toList();

      /// 🔹 Fetch all sections at once
      final sectionRows = await (db.select(
        db.sections,
      )..where((tbl) => tbl.yearClassId.isIn(yearClassIds))).get();

      /// 🔹 Fetch all subjects at once
      final subjectJoin = await (db.select(db.yearClassSubjects).join([
        innerJoin(
          db.masterSubjects,
          db.masterSubjects.id.equalsExp(db.yearClassSubjects.masterSubjectId),
        ),
      ])..where(db.yearClassSubjects.yearClassId.isIn(yearClassIds))).get();

      /// 🔹 Group sections by yearClassId
      final sectionMap = <int, List<String>>{};
      for (final section in sectionRows) {
        sectionMap.putIfAbsent(section.yearClassId, () => []);
        sectionMap[section.yearClassId]!.add(section.name);
      }

      /// 🔹 Group subjects by yearClassId
      final subjectMap = <int, List<String>>{};
      for (final row in subjectJoin) {
        final ycs = row.readTable(db.yearClassSubjects);
        final subject = row.readTable(db.masterSubjects);

        subjectMap.putIfAbsent(ycs.yearClassId, () => []);
        subjectMap[ycs.yearClassId]!.add(subject.name);
      }

      /// 🔹 Build final view list
      return rows.map((row) {
        final yc = row.readTable(db.yearClasses);
        final year = row.readTable(db.academicYears);
        final cls = row.readTable(db.masterClasses);

        return YearClassView(
          id: yc.id,
          academicYearName: year.name,
          className: cls.name,
          sections: sectionMap[yc.id] ?? [],
          subjects: subjectMap[yc.id] ?? [],
        );
      }).toList();
    });
  }

  Future<List<SectionData>> getSectionsByYearClass(int yearClassId) {
    return (db.select(
      db.sections,
    )..where((tbl) => tbl.yearClassId.equals(yearClassId))).get();
  }
}

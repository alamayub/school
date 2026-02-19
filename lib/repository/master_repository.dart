import 'package:drift/drift.dart';
import '../database/app_database.dart';

class MasterRepository {
  final AppDatabase db;

  MasterRepository(this.db);

  // MASTER CLASS
  Future<bool> isClassUsed(int masterClassId) async {
    final result = await (db.select(
      db.yearClasses,
    )..where((tbl) => tbl.masterClassId.equals(masterClassId))).get();
    return result.isNotEmpty;
  }

  Future<void> changeStatusMasterClass(int id) async {
    final current = await (db.select(
      db.masterClasses,
    )..where((tbl) => tbl.id.equals(id))).getSingle();

    await (db.update(db.masterClasses)..where((tbl) => tbl.id.equals(id)))
        .write(MasterClassesCompanion(isActive: Value(!current.isActive)));
  }

  Future<void> updateMasterClass(int id, String name) async {
    await (db.update(db.masterClasses)..where((tbl) => tbl.id.equals(id)))
        .write(MasterClassesCompanion(name: Value(name)));
  }

  Future<void> createMasterClass(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    await db
        .into(db.masterClasses)
        .insert(MasterClassesCompanion.insert(name: trimmed));
  }

  Future<void> createMultipleMasterClasses(List<String> names) async {
    final cleaned = names
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList();

    await db.batch((batch) {
      batch.insertAll(
        db.masterClasses,
        cleaned
            .map((name) => MasterClassesCompanion.insert(name: name))
            .toList(),
        mode: InsertMode.insertOrIgnore,
      );
    });
  }

  Stream<List<MasterClassData>> watchMasterClasses() {
    return db.select(db.masterClasses).watch();
  }

  Future<void> deleteMasterClass(int id) {
    return (db.delete(
      db.masterClasses,
    )..where((tbl) => tbl.id.equals(id))).go();
  }

  // MASTER SUBJECT
  Future<bool> isSubjectUsed(int subjectId) async {
    final result = await (db.select(
      db.yearClassSubjects,
    )..where((tbl) => tbl.masterSubjectId.equals(subjectId))).get();
    return result.isNotEmpty;
  }

  Future<void> changeStatusMasterSubject(int id) async {
    final current = await (db.select(
      db.masterSubjects,
    )..where((tbl) => tbl.id.equals(id))).getSingle();

    await (db.update(db.masterSubjects)..where((tbl) => tbl.id.equals(id)))
        .write(MasterSubjectsCompanion(isActive: Value(!current.isActive)));
  }

  Future<void> updateMasterSubject(int id, String name) async {
    await (db.update(db.masterSubjects)..where((tbl) => tbl.id.equals(id)))
        .write(MasterSubjectsCompanion(name: Value(name)));
  }

  Future<void> createMultipleMasterSubjects(
    Map<String, String> subjects,
  ) async {
    final cleaned = <String, String>{};

    for (final entry in subjects.entries) {
      final code = entry.key.trim();
      final name = entry.value.trim();

      if (code.isNotEmpty && name.isNotEmpty) {
        cleaned[code] = name;
      }
    }

    if (cleaned.isEmpty) return;

    await db.batch((batch) {
      batch.insertAll(
        db.masterSubjects,
        cleaned.entries
            .map(
              (entry) => MasterSubjectsCompanion.insert(
                code: entry.key,
                name: entry.value,
              ),
            )
            .toList(),
        mode: InsertMode.insertOrIgnore,
      );
    });
  }

  Future<void> createMasterSubject({
    required String name,
    required String code,
  }) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    await db
        .into(db.masterSubjects)
        .insert(MasterSubjectsCompanion.insert(name: trimmed, code: code));
  }

  Stream<List<MasterSubjectData>> watchMasterSubjects() {
    return db.select(db.masterSubjects).watch();
  }

  Future<void> deleteMasterSubject(int id) {
    return (db.delete(
      db.masterSubjects,
    )..where((tbl) => tbl.id.equals(id))).go();
  }
}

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

  Future<void> deactivateMasterClass(int id) async {
    await (db.update(db.masterClasses)..where((tbl) => tbl.id.equals(id)))
        .write(const MasterClassesCompanion(isActive: Value(false)));
  }

  Future<void> updateMasterClass(int id, String name) async {
    await (db.update(db.masterClasses)..where((tbl) => tbl.id.equals(id)))
        .write(MasterClassesCompanion(name: Value(name)));
  }

  Future<void> createMasterClass(String name) async {
    await db
        .into(db.masterClasses)
        .insert(MasterClassesCompanion.insert(name: name));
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

  Future<void> deactivateMasterSubject(int id) async {
    await (db.update(db.masterSubjects)..where((tbl) => tbl.id.equals(id)))
        .write(const MasterSubjectsCompanion(isActive: Value(false)));
  }

  Future<void> updateMasterSubject(int id, String name) async {
    await (db.update(db.masterSubjects)..where((tbl) => tbl.id.equals(id)))
        .write(MasterSubjectsCompanion(name: Value(name)));
  }

  Future<void> createMasterSubject(String name) async {
    await db
        .into(db.masterSubjects)
        .insert(MasterSubjectsCompanion.insert(name: name));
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

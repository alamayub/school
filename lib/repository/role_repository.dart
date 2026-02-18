import 'package:drift/drift.dart';

import '../database/app_database.dart';

class RoleRepository {
  final AppDatabase db;

  RoleRepository(this.db);

  Future<void> createRole({required String name}) async {
    await db.into(db.roles).insert(RolesCompanion.insert(name: name));
  }

  Future<void> updateRole({required int id, required String name}) async {
    await (db.update(db.roles)..where((tbl) => tbl.id.equals(id))).write(
      RolesCompanion(name: Value(name)),
    );
  }

  Stream<List<RolesData>> getAllRoles() {
    return db.select(db.roles).watch();
  }
}

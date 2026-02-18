import 'package:drift/drift.dart';

import '../database/app_database.dart';

class StaffsRepository {
  final AppDatabase db;

  StaffsRepository(this.db);

  Future<void> createStaff({
    required String name,
    required int roleId,
    required double salary,
    String? phone,
    String? address,
  }) async {
    await db
        .into(db.staffs)
        .insert(
          StaffsCompanion.insert(
            name: name,
            roleId: roleId,
            salary: salary,
            phone: Value(phone),
            address: Value(address),
          ),
        );
  }

  Future<void> updateStaff({
    required int id,
    required String name,
    required int roleId,
    required double salary,
    String? phone,
    String? address,
  }) async {
    await (db.update(db.staffs)..where((tbl) => tbl.id.equals(id))).write(
      StaffsCompanion(
        name: Value(name),
        roleId:  Value(roleId),
        salary: Value(salary),
        phone: Value(phone),
        address: Value(address),
      ),
    );
  }

  Stream<List<StaffsData>> getAllStaffs() {
    return db.select(db.staffs).watch();
  }
}

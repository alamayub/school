import 'package:drift/drift.dart';

import '../database/app_database.dart';

class SchoolRepository {
  final AppDatabase db;

  SchoolRepository(this.db);

  Future<School?> getSchool() async {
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
}

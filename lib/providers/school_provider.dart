import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../database/app_database.dart';
import '../repository/school_repository.dart';
import 'database_provider.dart';

final schoolRepositoryProvider = Provider<SchoolRepository>((ref) {
  final db = ref.read(databaseProvider);
  return SchoolRepository(db);
});

final schoolProvider = FutureProvider<SchoolsData?>((ref) async {
  final repo = ref.read(schoolRepositoryProvider);
  return await repo.getSchool();
});

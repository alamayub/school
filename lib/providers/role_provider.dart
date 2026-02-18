import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../database/app_database.dart';
import '../repository/role_repository.dart';
import 'database_provider.dart';

final roleRepositoryProvider = Provider<RoleRepository>((ref) {
  final db = ref.read(databaseProvider);
  return RoleRepository(db);
});

final roleProvider = StreamProvider<List<RolesData>>((ref) {
  final repo = ref.read(roleRepositoryProvider);
  return repo.getAllRoles();
});

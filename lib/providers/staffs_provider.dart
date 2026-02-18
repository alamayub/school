import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../database/app_database.dart';
import '../repository/staffs_repository.dart';
import 'database_provider.dart';

final staffsRepositoryProvider = Provider(
  (ref) => StaffsRepository(ref.watch(databaseProvider)),
);

final staffsListProvider = StreamProvider<List<StaffsData>>((ref) {
  return ref.watch(staffsRepositoryProvider).getAllStaffs();
});

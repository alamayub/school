import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../repository/util_repository.dart';
import 'database_provider.dart';

final utilRepositoryProvider = Provider<UtilRepository>((ref) {
  final db = ref.read(databaseProvider);
  return UtilRepository(db);
});

import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../repository/year_class_repository.dart';
import 'database_provider.dart';

final yearClassRepositoryProvider = Provider(
  (ref) => YearClassRepository(ref.watch(databaseProvider)),
);

final yearClassListProvider = StreamProvider(
  (ref) => ref.watch(yearClassRepositoryProvider).watchYearClasses(),
);

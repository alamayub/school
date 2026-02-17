import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../database/app_database.dart';
import '../repository/year_class_repository.dart';
import 'database_provider.dart';

final yearClassRepositoryProvider = Provider(
  (ref) => YearClassRepository(ref.watch(databaseProvider)),
);

final yearClassListProvider = StreamProvider(
  (ref) => ref.watch(yearClassRepositoryProvider).watchYearClasses(),
);
final yearClassListByYearProvider =
    FutureProvider.family<List<YearClassData>, int>(
      (ref, yearId) =>
          ref.watch(yearClassRepositoryProvider).getYearClassesByYear(yearId),
    );

final sectionListProvider =
    FutureProvider.family<List<SectionData>, int>(
  (ref, yearClassId) => ref
      .watch(yearClassRepositoryProvider)
      .getSectionsByYearClass(yearClassId),
);

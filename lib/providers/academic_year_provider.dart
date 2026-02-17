import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../repository/academic_year_repository.dart';
import 'database_provider.dart';

final academicYearRepositoryProvider = Provider<AcademicYearRepository>((ref) {
  final db = ref.read(databaseProvider);
  return AcademicYearRepository(db);
});

final academicYearsProvider = StreamProvider(
  (ref) => ref.watch(academicYearRepositoryProvider).watchAcademicYears(),
);

final activeAcademicYearProvider = FutureProvider(
  (ref) => ref.watch(academicYearRepositoryProvider).getActiveYear(),
);

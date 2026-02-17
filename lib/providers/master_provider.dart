import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../repository/master_repository.dart';
import 'database_provider.dart';


final masterRepositoryProvider = Provider<MasterRepository>((ref) {
  final db = ref.read(databaseProvider);
  return MasterRepository(db);
});

final masterClassesProvider = StreamProvider((ref) {
  return ref.read(masterRepositoryProvider).watchMasterClasses();
});

final masterSubjectsProvider = StreamProvider((ref) {
  return ref.read(masterRepositoryProvider).watchMasterSubjects();
});

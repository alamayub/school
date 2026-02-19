import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../models/student_ledger_model.dart';
import '../repository/finance_repository.dart';
import 'database_provider.dart';

final financeRepositoryProvider = Provider<FinanceRepository>((ref) {
  final db = ref.read(databaseProvider);
  return FinanceRepository(db);
});

// final feeStructureStreamProvider = StreamProvider((ref) {
//   return ref.watch(financeRepositoryProvider).feeStructureList();
// });

final feeTypeStreamProvider = StreamProvider.autoDispose((ref) {
  return ref.watch(financeRepositoryProvider).feeTypeListData();
});

final studentLedgerProvider =
    StreamProvider.family<List<StudentLedgerModel>, int>((ref, studentId) {
      return ref.watch(financeRepositoryProvider).watchStudentLedger(studentId);
    });

final feeStructureStreamProvider = StreamProvider((ref) {
  final repo = ref.watch(financeRepositoryProvider);
  return repo.watchFeeStructures();
});

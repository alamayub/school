import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../models/finance/student_fee_report_model.dart';
import '../models/finance/student_ledger_model.dart';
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

class FeeReportFilter {
  final int? academicYearId;
  final int? yearClassId;
  final int? month;
  final bool? isPaid;

  const FeeReportFilter({
    this.academicYearId,
    this.yearClassId,
    this.month,
    this.isPaid,
  });
}

final studentFeeReportProvider =
    StreamProvider.family<List<StudentFeeReportModel>, FeeReportFilter>((
      ref,
      filter,
    ) {
      final repo = ref.watch(financeRepositoryProvider);

      return repo.watchStudentFeeReport(
        academicYearId: filter.academicYearId,
        yearClassId: filter.yearClassId,
        month: filter.month,
        isPaid: filter.isPaid,
      );
    });

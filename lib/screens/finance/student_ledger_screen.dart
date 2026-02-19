import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/finance_provider.dart';
import '../../widgets/finance/payment_dialog.dart';

class StudentLedgerScreen extends ConsumerWidget {
  final int studentId;

  const StudentLedgerScreen({required this.studentId, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ledgerAsync = ref.watch(studentLedgerProvider(studentId));

    return Scaffold(
      appBar: AppBar(title: const Text("Ledger")),
      body: ledgerAsync.when(
        data: (fees) => ListView.builder(
          itemCount: fees.length,
          itemBuilder: (_, i) {
            final fee = fees[i];
            return Card(
              child: ListTile(
                title: Text("${fee.feeType} ${fee.month ?? ""}"),
                subtitle: Text(
                  "Total: ${fee.total} | Paid: ${fee.paid} | Due: ${fee.due}",
                ),
                trailing: fee.due > 0
                    ? ElevatedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (_) => PaymentDialog(studentFeeId: fee.id),
                          );
                        },
                        child: const Text("Pay"),
                      )
                    : const Text("Paid"),
              ),
            );
          },
        ),
        loading: () => const CircularProgressIndicator(),
        error: (_, __) => const Text("Error"),
      ),
    );
  }
}

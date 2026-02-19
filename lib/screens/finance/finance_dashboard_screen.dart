import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class FinanceDashboardScreen extends ConsumerWidget {
  const FinanceDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final totalCollection =
    //     ref.watch(totalCollectionProvider);
    // final totalDue =
    //     ref.watch(totalDueProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: Row(
        children: [
          // SummaryCard(
          //   title: "Total Collection",
          //   value: totalCollection.value ?? 0,
          // ),
          // SummaryCard(
          //   title: "Total Due",
          //   value: totalDue.value ?? 0,
          // ),
        ],
      ),
    );
  }
}

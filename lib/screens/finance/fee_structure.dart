import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../config/extensions.dart';
import '../../widgets/finance/student_fee_report.dart';
import 'fee_structure_screen.dart';
import 'fee_type_screen.dart';

class FeeStructure extends HookWidget {
  const FeeStructure({super.key});

  @override
  Widget build(BuildContext context) {
    final titles = ["Student Fee", "Fee Structure", "Fee Type"];
    final tabController = useTabController(initialLength: titles.length);
    return Column(
      children: [
        TabBar(
          controller: tabController,
          padding: context.tabPadding,
          tabs: titles.map((e) => Tab(text: e, height: 36)).toList(),
        ),
        Expanded(
          child: TabBarView(
            controller: tabController,
            children: const [
              StudentFeeReport(),
              FeeStructureScreen(),
              FeeTypeScreen(),
            ],
          ),
        ),
      ],
    );
  }
}

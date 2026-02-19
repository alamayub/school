import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'fee_structure_screen.dart';
import 'fee_type_screen.dart';

class FeeStructure extends HookWidget {
  const FeeStructure({super.key});

  @override
  Widget build(BuildContext context) {
    final tabController = useTabController(initialLength: 2);
    return Column(
      children: [
        TabBar(
          controller: tabController,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          tabs: const [
            Tab(text: "Fee Structure"),
            Tab(text: "Fee Type"),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: tabController,
            children: const [FeeStructureScreen(), FeeTypeScreen()],
          ),
        ),
      ],
    );
  }
}

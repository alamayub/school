import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../widgets/master/academic_year_widget.dart';
import '../widgets/master/master_classes_widget.dart';
import '../widgets/master/master_subjects_widget.dart';

class MasterManagementScreen extends HookWidget {
  const MasterManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tabController = useTabController(initialLength: 3);

    return Column(
      children: [
        TabBar(
          controller: tabController,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          tabs: const [
            Tab(text: "Academic Year"),
            Tab(text: "Classes"),
            Tab(text: "Subjects"),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: tabController,
            children: const [
              AcademicYearWidget(),
              MasterClassesWidget(),
              MasterSubjectsWidget(),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../config/extensions.dart';
import '../widgets/master/academic_year_widget.dart';
import '../widgets/master/master_classes_widget.dart';
import '../widgets/master/master_subjects_widget.dart';

class MasterManagementScreen extends HookWidget {
  const MasterManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final titles = ["Academic Year", "Classes", "Subjects"];
    final tabController = useTabController(initialLength: titles.length);

    return Column(
      children: [
        TabBar(
          controller: tabController,
          padding: context.tabPadding,
          tabs: titles.map((e) => Tab(height: 36, text: e)).toList(),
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

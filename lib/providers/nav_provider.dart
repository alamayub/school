import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:school/screens/master_screen.dart';
import 'package:school/screens/year_class_screen.dart';

import '../screens/academic_year_screen.dart';

class AppMenu {
  final String title;
  final IconData icon;
  final Widget widget;

  AppMenu(this.title, this.icon, this.widget);
}

final currentNavIndexProvider = StateProvider<int>((ref) => 0);

final appMenuProvider = Provider<List<AppMenu>>((ref) {
  return [
    AppMenu("Academic Year", Icons.yard_rounded, const AcademicYearScreen()),
    AppMenu("Master Setup", Icons.dashboard, const MasterManagementScreen()),
    AppMenu("Year Class", Icons.dashboard, const YearClassScreen()),
  ];
});

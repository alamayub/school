import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:school/screens/finance/fee_structure.dart';

import '../screens/master_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/staffs_screen.dart';
import '../screens/students_screen.dart';
import '../screens/year_class_screen.dart';

class AppMenu {
  final String title;
  final IconData icon;
  final Widget widget;

  AppMenu(this.title, this.icon, this.widget);
}

final currentNavIndexProvider = StateProvider<int>((ref) => 0);

final appMenuProvider = Provider<List<AppMenu>>((ref) {
  return [
    AppMenu("Master Setup", Icons.dashboard, const MasterManagementScreen()),
    AppMenu("Year Class", Icons.dashboard, const YearClassScreen()),
    AppMenu("Students", Icons.people, const StudentsScreen()),
    AppMenu("Staffs", Icons.people_outline, const StaffsScreen()),
    AppMenu("Profile", Icons.person, const ProfileScreen()),
    AppMenu("Fee", Icons.find_replace_outlined, const FeeStructure()),
    // FeeStructure
  ];
});

import 'package:flutter/material.dart';

import '../config/extensions.dart';
import '../widgets/student/bulk_student_admission.dart';
import '../widgets/student/students_list.dart';

class StudentsScreen extends StatelessWidget {
  const StudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const StudentsList(),
      floatingActionButton: context.fabTo(
        // () => context.showAppBottomSheet(const StudentsAdmission()),
        () => context.push(const BulkStudentAdmission()),
      ),
    );
  }
}

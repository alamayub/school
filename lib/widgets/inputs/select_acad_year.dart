import 'package:flutter/material.dart';

import '../../database/app_database.dart';
import '../../providers/academic_year_provider.dart';
import 'select_widget.dart';

class SelectAcadYear extends StatelessWidget {
  final int? value;
  final Function(int?) onChanged;
  const SelectAcadYear({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SelectWidget<AcademicYearData>(
      value: value,
      provider: academicYearsProvider,
      hint: "Select Academic Year",
      onChanged: onChanged,
      getId: (year) => year.id,
      getName: (year) => year.name,
    );
  }
}

import 'package:flutter/material.dart';

import '../../providers/year_class_provider.dart';
import '../../repository/year_class_repository.dart';
import 'select_widget.dart';

class SelectYearClass extends StatelessWidget {
  final int? value;
  final Function(int?) onChanged;
  const SelectYearClass({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SelectWidget<YearClassView>(
      value: value,
      provider: yearClassListProvider,
      hint: "Select Year Class",
      onChanged: onChanged,
      getId: (classData) => classData.id,
      getName: (classData) =>
          '${classData.className} - ${classData.sections.join(', ')}',
    );
  }
}

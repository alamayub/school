import 'package:flutter/material.dart';

import '../../database/app_database.dart';
import '../../providers/year_class_provider.dart';
import 'select_widget.dart';

class SelectSection extends StatelessWidget {
  final int? classId;
  final int? value;
  final Function(int?) onChanged;
  const SelectSection({
    super.key,
    required this.classId,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    if(classId == null) return const SizedBox();
    return SelectWidget<SectionData>(
      value: value,
      provider: sectionListProvider(classId!),
      hint: "Select Section",
      onChanged: onChanged,
      getId: (sectionData) => sectionData.id,
      getName: (sectionData) => sectionData.name,
    );
  }
}

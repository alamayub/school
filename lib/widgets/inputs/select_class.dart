import 'package:flutter/material.dart';

import '../../database/app_database.dart';
import '../../providers/master_provider.dart';
import 'select_widget.dart';

class SelectClass extends StatelessWidget {
  final int? value;
  final Function(int?) onChanged;
  const SelectClass({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SelectWidget<MasterClassData>(
      value: value,
      provider: masterClassesProvider,
      hint: "Select Class",
      onChanged: onChanged,
      getId: (classData) => classData.id,
      getName: (classData) => classData.name,
    );
  }
}

import 'package:flutter/material.dart';

import '../../database/app_database.dart';
import '../../providers/finance_provider.dart';
import 'select_widget.dart';

class SelectFeeType extends StatelessWidget {
  final int? value;
  final Function(int?) onChanged;
  const SelectFeeType({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SelectWidget<FeeTypesData>(
      value: value,
      provider: feeTypeStreamProvider,
      hint: "Select feet Type",
      onChanged: onChanged,
      getId: (classData) => classData.id,
      getName: (classData) => classData.name,
    );
  }
}
// yearClassListProvider
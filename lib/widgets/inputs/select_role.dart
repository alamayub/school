import 'package:flutter/material.dart';

import '../../config/extensions.dart';
import '../../database/app_database.dart';
import '../../providers/role_provider.dart';
import 'select_widget.dart';

class SelectRole extends StatelessWidget {
  final int? value;
  final Function(int?) onChanged;
  const SelectRole({super.key, this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SelectWidget<RolesData>(
      value: value,
      provider: roleProvider,
      hint: "Select Section",
      onChanged: onChanged,
      getId: (sectionData) => sectionData.id,
      getName: (sectionData) => sectionData.name.capitalize,
    );
  }
}

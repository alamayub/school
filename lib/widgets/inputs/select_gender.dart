import 'package:flutter/material.dart';

import '../../config/extensions.dart';

class SelectGender extends StatelessWidget {
  final String? value;
  final void Function(String?)? onChanged;
  const SelectGender({super.key, this.value, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: DropdownButtonFormField<String>(
        isDense: true,
        isExpanded: true,
        initialValue: value,
        style: context.text.labelMedium?.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        items: ["male", "female"]
            .map((e) => DropdownMenuItem(value: e, child: Text(e.capitalize)))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}

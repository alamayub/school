import 'package:flutter/material.dart';

import '../../config/extensions.dart';

class DropdownItem<T> {
  final String label;
  final T value;

  const DropdownItem({required this.label, required this.value});
}

class SelectDropdown<T> extends StatelessWidget {
  final T? value;
  final List<DropdownItem<T>> items;
  final Function(T?)? onChanged;
  final String? hint;
  final String? Function(T?)? validator;

  const SelectDropdown({
    super.key,
    required this.items,
    this.value,
    this.onChanged,
    this.hint,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: DropdownButtonFormField<T>(
        isExpanded: true,
        initialValue: value,
        hint: Text(hint ?? "Select Value"),
        style: context.text.labelMedium?.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        borderRadius: BorderRadius.circular(6),
        padding: EdgeInsets.zero,
        iconSize: 20,
        icon: const Icon(Icons.keyboard_arrow_down),
        items: items
            .map(
              (item) => DropdownMenuItem<T>(
                value: item.value,
                child: Text(item.label),
              ),
            )
            .toList(),
        onChanged: onChanged,
        validator: validator,
      ),
    );
  }
}

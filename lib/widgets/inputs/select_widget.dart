import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/misc.dart';
import 'package:school/config/extensions.dart';

import 'dataview_widget.dart';

class SelectWidget<T> extends StatelessWidget {
  final int? value;
  final Refreshable<AsyncValue<List<T>>> provider;
  final ValueChanged<int?> onChanged;
  final String hint;
  final int Function(T) getId;
  final String Function(T) getName;

  const SelectWidget({
    super.key,
    this.value,
    required this.provider,
    required this.hint,
    required this.onChanged,
    required this.getId,
    required this.getName,
  });

  @override
  Widget build(BuildContext context) {
    return DataViewWidget<List<T>>(
      provider: provider,
      dataBuilder: (items) {
        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(6),
          ),
          child: DropdownButton<int>(
            isDense: true,
            isExpanded: true,
            value: value,
            hint: Text(hint),
            style: context.text.labelMedium?.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            underline: const SizedBox(),
            icon: const Icon(Icons.keyboard_arrow_down, size: 20),
            items: items
                .map(
                  (e) => DropdownMenuItem(
                    value: getId(e),
                    child: Text(getName(e)),
                  ),
                )
                .toList(),
            onChanged: onChanged,
          ),
        );
      },
    );
  }
}

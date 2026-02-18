import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/misc.dart';

import '../../config/extensions.dart';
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
        return SizedBox(
          height: 42,
          child: DropdownButtonFormField<int>(
            isExpanded: true,
            initialValue: value,
            hint: Text(hint),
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
                  (e) => DropdownMenuItem(
                    value: getId(e),
                    child: Text(getName(e)),
                  ),
                )
                .toList(),
            onChanged: onChanged,
            validator: (x) => x == null ? 'Please select value!' : null,
          ),
        );
      },
    );
  }
}

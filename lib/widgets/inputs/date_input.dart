import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:intl/intl.dart';

import '../../config/constants.dart';
import '../../config/extensions.dart';

class DateInput extends HookWidget {
  final bool isRequired;
  final String? label;
  final DateTime? initialDate;
  final ValueChanged<DateTime>? onChanged;

  const DateInput({
    super.key,
    this.isRequired = true,
    this.label = "Select Date",
    this.initialDate,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController(
      text: initialDate != null
          ? DateFormat('dd/MM/yyyy').format(initialDate!)
          : '',
    );

    return TextFormField(
      readOnly: true,
      controller: controller,
      keyboardType: TextInputType.datetime,
      style: context.text.labelMedium?.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: "DD/MM/YYYY",
        // suffixIcon: const Icon(Icons.calendar_today_outlined),
      ),
      onTap: () async {
        FocusScope.of(context).unfocus();

        final picked = await showDatePicker(
          context: context,
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
          initialDate: DateTime.now(),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: context.color.copyWith(
                  primary: AppColors.primary,
                  secondary: AppColors.secondary,
                ),
              ),
              child: child!,
            );
          },
        );

        if (picked != null) {
          controller.text = DateFormat('dd/MM/yyyy').format(picked);
          onChanged?.call(picked);
        }
      },
      validator: isRequired
          ? (val) => val == null ? "Please select a date" : null
          : null,
    );
  }
}

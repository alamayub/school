import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show FilteringTextInputFormatter;

import '../../config/extensions.dart';

class TextInputWidget extends StatelessWidget {
  final bool enabled;
  final TextEditingController? controller;
  final String? initialValue;
  final String? labelText;
  final String? hintText;
  final bool required;
  final TextInputType keyboardType;
  final int minLines;
  final int maxLines;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;

  const TextInputWidget({
    super.key,
    this.enabled = true,
    this.controller,
    this.initialValue,
    this.labelText,
    this.hintText,
    this.required = true,
    this.keyboardType = TextInputType.text,
    this.minLines = 1,
    this.maxLines = 1,
    this.onChanged,
    this.validator,
  }) : assert(
         controller == null || initialValue == null,
         'You cannot provide both controller and initialValue',
       );

  @override
  Widget build(BuildContext context) {
    final isNumberKeyboard = keyboardType == TextInputType.number;
    return TextFormField(
      enabled: enabled,
      controller: controller,
      initialValue: controller == null ? initialValue : null,
      minLines: minLines,
      maxLines: maxLines,
      keyboardType: keyboardType,
      inputFormatters: isNumberKeyboard
          ? [FilteringTextInputFormatter.digitsOnly]
          : null,
      style: context.text.labelMedium?.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(labelText: labelText, hintText: hintText),
      validator:
          validator ??
          (required
              ? (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                }
              : null),
      onChanged: onChanged,
    );
  }
}

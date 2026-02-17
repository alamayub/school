import 'package:flutter/material.dart';

import '../../config/extensions.dart';

class TextInputWidget extends StatelessWidget {
  final bool enabled;
  final TextEditingController controller;
  final String labelText;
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
    required this.controller,
    required this.labelText,
    this.hintText,
    this.required = true,
    this.keyboardType = TextInputType.text,
    this.minLines = 1,
    this.maxLines = 1,
    this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: enabled,
      minLines: minLines,
      maxLines: maxLines,
      controller: controller,
      style: context.text.labelMedium?.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      keyboardType: keyboardType,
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

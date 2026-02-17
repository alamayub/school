import 'package:flutter/material.dart';

@immutable
class AppColors {
  static const primary = Color(0xFF4F46E5);   // Royal Indigo
  static const secondary = Color(0xFF06B6D4); // Cyan
  static const error = Color(0xFFEF4444);

  // Light
  static const lightBg = Color(0xFFFFFFFF);
  static const lightSurface = Color(0xFFF8FAFC);
  static const lightText = Color(0xFF1E293B);

  // Dark
  static const darkBg = Color(0xFF0F172A);
  static const darkSurface = Color(0xFF1E293B);
  static const darkText = Color(0xFFF1F5F9);

  static const font = 'Poppins';

  const AppColors._();
}


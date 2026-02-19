import 'package:flutter/material.dart';

import '../config/extensions.dart';
import 'constants.dart';

OutlineInputBorder _outlineBorder(Color color) => OutlineInputBorder(
  borderRadius: BorderRadius.circular(6),
  borderSide: BorderSide(color: color),
);

InputDecorationTheme _inputDecorationTheme(bool isDark) => InputDecorationTheme(
  filled: true,
  isDense: true,
  fillColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
  contentPadding: EdgeInsets.all(16),
  border: _outlineBorder(Colors.transparent),
  focusedBorder: _outlineBorder(
    isDark ? AppColors.primary.withAlpha(.8.toAlpha) : AppColors.primary,
  ),
  errorBorder: _outlineBorder(AppColors.error),
  focusedErrorBorder: _outlineBorder(AppColors.error),
  enabledBorder: _outlineBorder(
    isDark ? Colors.grey.shade700 : Colors.grey.shade300,
  ),
  disabledBorder: _outlineBorder(
    isDark ? Colors.grey.shade800 : Colors.grey.shade200,
  ),
  errorStyle: const TextStyle(fontSize: 0, height: 0.8, color: AppColors.error),
  labelStyle: TextStyle(fontSize: 13, fontWeight: FontWeight.normal),
  hintStyle: TextStyle(fontSize: 13, fontWeight: FontWeight.normal),
);

TabBarThemeData _tabBarThemeData(bool isDark) => TabBarThemeData(
  indicatorSize: TabBarIndicatorSize.tab,
  dividerHeight: 0,

  // Text colors
  labelColor: isDark ? AppColors.darkText : Colors.white,
  unselectedLabelColor: isDark
      ? AppColors.darkText.withAlpha(0.7.toAlpha)
      : AppColors.lightText.withAlpha(0.7.toAlpha),

  labelStyle: const TextStyle(
    height: 1,
    fontSize: 13,
    fontWeight: FontWeight.w600,
  ),
  unselectedLabelStyle: const TextStyle(
    height: 1,
    fontSize: 13,
    fontWeight: FontWeight.w500,
  ),

  splashBorderRadius: BorderRadius.circular(24),

  // Selected tab indicator
  indicator: BoxDecoration(
    color: AppColors.primary,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        blurRadius: 10,
        offset: const Offset(0, 4),
        color: AppColors.primary.withAlpha((isDark ? 0.5 : 0.35).toAlpha),
      ),
    ],
  ),
);

class AppTextTheme {
  static TextTheme lightTextTheme = TextTheme(
    // ===== DISPLAY =====
    displayLarge: _style(48, FontWeight.w700),
    displayMedium: _style(40, FontWeight.w700),
    displaySmall: _style(32, FontWeight.w600),

    // ===== HEADLINES =====
    headlineLarge: _style(28, FontWeight.w700),
    headlineMedium: _style(24, FontWeight.w600),
    headlineSmall: _style(20, FontWeight.w600),

    // ===== TITLES =====
    titleLarge: _style(18, FontWeight.w600),
    titleMedium: _style(16, FontWeight.w500, letterSpacing: 0.15),
    titleSmall: _style(14, FontWeight.w500, letterSpacing: 0.1),

    // ===== BODY =====
    bodyLarge: _style(16, FontWeight.w400, height: 1.6),
    bodyMedium: _style(14, FontWeight.w400, height: 1.6),
    bodySmall: _style(12, FontWeight.w400, height: 1.5),

    // ===== LABELS (Buttons) =====
    labelLarge: _style(14, FontWeight.w600, letterSpacing: 0.4),
    labelMedium: _style(12, FontWeight.w600, letterSpacing: 0.3),
    labelSmall: _style(11, FontWeight.w500, letterSpacing: 0.3),
  );

  static TextTheme darkTextTheme = lightTextTheme;

  static TextStyle _style(
    double size,
    FontWeight weight, {
    double letterSpacing = 0,
    double height = 1.4,
  }) => TextStyle(
    fontSize: size,
    height: height,
    fontWeight: weight,
    letterSpacing: letterSpacing,
  );
}

OutlinedButtonThemeData _outlinedButtonTheme(bool isDark) =>
    OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: isDark
            ? AppColors.primary.withAlpha(.85.toAlpha)
            : AppColors.primary,
        backgroundColor: isDark
            ? AppColors.primary.withAlpha(.15.toAlpha)
            : AppColors.primary.withAlpha(.05.toAlpha),
        side: BorderSide(
          color: isDark
              ? AppColors.primary.withAlpha(.6.toAlpha)
              : AppColors.primary,
        ),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );

ElevatedButtonThemeData _elevatedButtonTheme(bool isDark) =>
    ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: isDark
            ? const Color.fromARGB(255, 200, 198, 247).withAlpha(.85.toAlpha)
            : AppColors.primary,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        elevation: 0,
      ),
    );

DropdownMenuThemeData _dropdownMenuTheme(bool isDark) => DropdownMenuThemeData(
  menuStyle: MenuStyle(
    backgroundColor: WidgetStateProperty.all(
      isDark ? AppColors.darkSurface : AppColors.lightSurface,
    ),
    shape: WidgetStateProperty.all(
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    padding: WidgetStateProperty.all(
      const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
    ),
    side: WidgetStateProperty.all(
      BorderSide(color: isDark ? Colors.grey.shade700 : Colors.grey.shade300),
    ),
  ),
);

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: AppColors.font,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    materialTapTargetSize: MaterialTapTargetSize.padded,

    dropdownMenuTheme: _dropdownMenuTheme(false),

    tabBarTheme: _tabBarThemeData(false),

    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.secondary,
      onSecondary: Colors.white,
      error: AppColors.error,
      onError: Colors.white,
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightText,
    ),

    scaffoldBackgroundColor: AppColors.lightBg,
    canvasColor: AppColors.lightBg,
    cardColor: AppColors.lightSurface,
    dividerColor: Colors.grey.shade300,
    disabledColor: Colors.grey.shade400,
    shadowColor: Colors.black12,
    splashColor: AppColors.primary.withAlpha(.1.toAlpha),
    highlightColor: AppColors.primary.withAlpha(.05.toAlpha),
    hoverColor: AppColors.primary.withAlpha(.05.toAlpha),
    focusColor: AppColors.primary.withAlpha(.15.toAlpha),
    hintColor: Colors.grey.shade500,
    unselectedWidgetColor: Colors.grey.shade500,

    iconTheme: const IconThemeData(color: AppColors.lightText, size: 22),

    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: Colors.transparent,
      foregroundColor: AppColors.lightText,
    ),

    cardTheme: CardThemeData(
      color: AppColors.lightSurface,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    elevatedButtonTheme: _elevatedButtonTheme(false),
    outlinedButtonTheme: _outlinedButtonTheme(false),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.primary),
    ),

    inputDecorationTheme: _inputDecorationTheme(false),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      selectedItemColor: AppColors.primary,
      unselectedItemColor: Colors.grey,
      backgroundColor: AppColors.lightBg,
    ),

    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.lightSurface,
      indicatorColor: AppColors.primary.withAlpha(.15.toAlpha),
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(fontWeight: FontWeight.w500),
      ),
    ),

    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.primary,
    ),

    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all(AppColors.primary),
      trackColor: WidgetStateProperty.all(
        AppColors.primary.withAlpha(.4.toAlpha),
      ),
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.primary,
      contentTextStyle: const TextStyle(color: Colors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(6),
      ),
      textStyle: const TextStyle(color: Colors.white),
    ),

    textTheme: AppTextTheme.lightTextTheme.apply(
      bodyColor: AppColors.lightText,
      displayColor: AppColors.lightText,
    ),

    primaryTextTheme: AppTextTheme.lightTextTheme,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: AppColors.font,
    visualDensity: VisualDensity.adaptivePlatformDensity,

    tabBarTheme: _tabBarThemeData(true),
    dropdownMenuTheme: _dropdownMenuTheme(true),

    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.secondary,
      onSecondary: Colors.black,
      error: AppColors.error,
      onError: Colors.white,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkText,
    ),

    scaffoldBackgroundColor: AppColors.darkBg,
    canvasColor: AppColors.darkBg,
    cardColor: AppColors.darkSurface,
    dividerColor: Colors.grey.shade800,
    disabledColor: Colors.grey.shade700,
    shadowColor: Colors.black54,
    splashColor: AppColors.primary.withAlpha(.2.toAlpha),
    highlightColor: AppColors.primary.withAlpha(.1.toAlpha),
    hoverColor: AppColors.primary.withAlpha(.1.toAlpha),
    focusColor: AppColors.primary.withAlpha(.3.toAlpha),
    hintColor: Colors.grey.shade400,
    unselectedWidgetColor: Colors.grey.shade400,

    iconTheme: const IconThemeData(color: AppColors.darkText, size: 22),

    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: Colors.transparent,
    ),

    cardTheme: CardThemeData(
      color: AppColors.darkSurface,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    inputDecorationTheme: _inputDecorationTheme(true),

    elevatedButtonTheme: _elevatedButtonTheme(true),
    outlinedButtonTheme: _outlinedButtonTheme(true),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary.withAlpha(.85.toAlpha),
      ),
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
    ),

    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.darkSurface,
      indicatorColor: AppColors.primary.withAlpha(.25.toAlpha),
    ),

    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.primary,
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.primary,
      contentTextStyle: const TextStyle(color: Colors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    textTheme: AppTextTheme.darkTextTheme.apply(
      bodyColor: AppColors.darkText,
      displayColor: AppColors.darkText,
    ),

    primaryTextTheme: AppTextTheme.darkTextTheme,
  );
}

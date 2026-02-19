import 'dart:math' show Random;

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../providers/global_provider.dart';
import '../widgets/generic/snackbar_widget.dart';
import 'constants.dart';
import 'enums.dart';

extension LightColorExtension on Color {
  static Color randomLight() {
    final random = Random();
    int red = 200 + random.nextInt(56);
    int green = 200 + random.nextInt(56);
    int blue = 200 + random.nextInt(56);
    return Color.fromARGB(255, red, green, blue);
  }
}

extension LoadingExtension on Ref {
  Future<T?> withLoading<T>(Future<T?> Function() action) async {
    try {
      read(loadingProvider.notifier).state = true;
      return await action();
    } catch (e) {
      read(messageProvider.notifier).state = e.toString();
      return null;
    } finally {
      read(loadingProvider.notifier).state = false;
    }
  }
}

extension LoadExtension on WidgetRef {
  Future<T?> withLoading<T>(Future<T?> Function() action) async {
    try {
      read(loadingProvider.notifier).state = true;
      return await action();
    } catch (e) {
      read(messageProvider.notifier).state = e.toString();
      return null;
    } finally {
      read(loadingProvider.notifier).state = false;
    }
  }
}

extension ScreenTypeExtension on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  Color get containerBg =>
      isDark ? AppColors.darkSurface : AppColors.lightSurface;
  Color get borderColor => isDark ? Colors.grey.shade700 : Colors.grey.shade300;

  EdgeInsets get tabPadding => EdgeInsets.symmetric(horizontal: 16).copyWith(bottom: 12);

  bool get isMobile => MediaQuery.of(this).size.width < 600;
  bool get isTablet =>
      MediaQuery.of(this).size.width >= 600 &&
      MediaQuery.of(this).size.width < 1200;
  bool get isDesktop => MediaQuery.of(this).size.width >= 1200;
  bool get isLarge => MediaQuery.of(this).size.width >= 1920;
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Push to a new screen and return the future
  Future<T?> push<T>(Widget screen) =>
      Navigator.push<T>(this, MaterialPageRoute(builder: (_) => screen));

  /// Push and replace current screen and return the future
  Future<T?> pushReplacement<T, TO>(Widget screen) =>
      Navigator.pushReplacement<T, TO>(
        this,
        MaterialPageRoute(builder: (_) => screen),
      );

  /// Push and clear all previous screens and return the future
  Future<T?> pushAndRemoveUntil<T>(Widget screen) =>
      Navigator.pushAndRemoveUntil<T>(
        this,
        MaterialPageRoute(builder: (_) => screen),
        (route) => false,
      );

  void pop() => Navigator.pop(this);

  ThemeData get theme => Theme.of(this);

  TextTheme get text => theme.textTheme;

  ColorScheme get color => theme.colorScheme;

  Future<bool?> showGenericDialog({
    required String title,
    required String content,
  }) => showDialog<bool>(
    context: this,
    builder: (_) => AlertDialog(
      title: Text(title),
      content: Text(content),
      actions: <Widget>[
        TextButton(
          child: const Text('No'),
          onPressed: () => Navigator.of(this).pop(false),
        ),
        ElevatedButton(
          child: const Text('Yes'),
          onPressed: () => Navigator.of(this).pop(true),
        ),
      ],
    ),
  );

  // show snackbbar
  void showSnackbar(
    String message, {
    int type = 1,
    // 1 for success, 0 for warning -1 for error
    Duration duration = const Duration(seconds: 5),
  }) {
    final snackbarType = type == 1
        ? SnackbarType.success
        : type == -1
        ? SnackbarType.error
        : SnackbarType.warning;
    final overlay = Overlay.of(this);
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (_) => SnackbarWidget(
        message: message,
        type: snackbarType,
        duration: duration,
        onDismiss: () => entry.remove(),
      ),
    );

    overlay.insert(entry);
  }

  void showAppBottomSheet<T>(Widget child, {bool isScrollControlled = true}) {
    showModalBottomSheet<T>(
      context: this,
      isScrollControlled: isScrollControlled,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          top: 24,
          left: 24,
          right: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SafeArea(child: child),
      ),
    );
  }

  Future<Object?> showTopBarDialog(Widget widget) {
    return showGeneralDialog(
      context: this,
      barrierDismissible: true,
      transitionDuration: const Duration(milliseconds: 500),
      barrierLabel: MaterialLocalizations.of(this).dialogLabel,
      pageBuilder: (context, _, _) => Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
            ),
            clipBehavior: Clip.antiAlias,
            width: MediaQuery.of(this).size.width,
            child: Card(margin: EdgeInsets.zero, child: widget),
          ),
        ],
      ),
      transitionBuilder: (context, animation, _, child) => SlideTransition(
        position: CurvedAnimation(
          parent: animation,
          curve: Curves.easeOut,
        ).drive(Tween<Offset>(begin: const Offset(0, -1.0), end: Offset.zero)),
        child: child,
      ),
    );
  }

  Widget fabTo(
    Function()? onPressed, {
    IconData icon = Icons.add,
    String? tooltip,
  }) => FloatingActionButton(
    tooltip: tooltip,
    onPressed: onPressed,
    child: Icon(icon, size: 30),
  );

  /// Returns the widget so you can place it anywhere in the UI.
  Widget popupMenuButton<T>({
    required Map<T, String> items,
    required ValueChanged<T> onSelected,
    Color? popupBackgroundColor,
    Color? buttonBackgroundColor,
    double menuItemHeight = 32,
    double menuIconSize = 30,
    Widget? icon,
  }) => Container(
    width: menuIconSize,
    height: menuIconSize,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: popupBackgroundColor ?? Colors.transparent,
    ),
    child: PopupMenuButton<T>(
      icon: icon ?? const Icon(Icons.more_vert, size: 18),
      onSelected: onSelected,
      color: buttonBackgroundColor,
      padding: EdgeInsetsGeometry.all(6),
      menuPadding: EdgeInsets.symmetric(vertical: 8),
      itemBuilder: (context) {
        return items.entries
            .map(
              (e) => PopupMenuItem<T>(
                value: e.key,
                height: menuItemHeight,
                child: Text(
                  e.value,
                  style: text.labelSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            )
            .toList();
      },
    ),
  );

  // Helper getter for safety (BuildContext.mounted isn’t accessible in extensions)
  bool get mounted {
    try {
      return ModalRoute.of(this)?.isCurrent ?? true;
    } catch (_) {
      return false;
    }
  }

  // general container shadow
  List<BoxShadow> get softShadow => [
    BoxShadow(
      color: isDark ? Colors.white10 : Colors.black12,
      blurRadius: 6,
      offset: const Offset(0, 2),
    ),
    BoxShadow(
      color: isDark ? Colors.white10 : Colors.black12,
      blurRadius: 12,
      offset: const Offset(0, 6),
    ),
  ];

  List<BoxShadow> get mediumShadow => [
    BoxShadow(
      color: isDark ? Colors.white12 : Colors.black26,
      blurRadius: 8,
      offset: const Offset(0, 4),
    ),
    BoxShadow(
      color: isDark ? Colors.white10 : Colors.black12,
      blurRadius: 16,
      offset: const Offset(0, 8),
    ),
  ];

  List<BoxShadow> get hardShadow => [
    BoxShadow(
      color: isDark ? Colors.white24 : Colors.black38,
      blurRadius: 12,
      offset: const Offset(0, 6),
    ),
    BoxShadow(
      color: isDark ? Colors.white12 : Colors.black26,
      blurRadius: 24,
      offset: const Offset(0, 12),
    ),
  ];
}

extension OpacityToAlphaX on double {
  /// 0.0 → 1.0  ==>  0 → 255
  int get toAlpha => (clamp(0.0, 1.0) * 255).round();
}

extension StringExtensions on String {
  String get initialLetters => isNotEmpty
      ? trim()
            .split(' ')
            .where((e) => e.isNotEmpty)
            .map((l) => l[0])
            .take(2)
            .join()
            .toUpperCase()
      : '';

  String get capitalize => isNotEmpty
      ? trim()
            .split(' ')
            .map(
              (e) =>
                  e.isNotEmpty ? '${e[0].toUpperCase()}${e.substring(1)}' : '',
            )
            .join(' ')
      : '';

  bool get isEmail =>
      RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  bool get isPhoneNumber => RegExp(r'^\d{10}$').hasMatch(this);
}

extension DateTimeExtensions on int {
  static int get currentMilliseconds => DateTime.now().millisecondsSinceEpoch;
  DateTime get _toDateTime => DateTime.fromMillisecondsSinceEpoch(this);

  String get formattedDate => DateFormat('yyyy-MM-dd').format(_toDateTime);
  String get formattedTime => DateFormat.jm().format(_toDateTime);
  String get formatDateTime =>
      DateFormat('dd MMM, hh:mm a').format(_toDateTime);

  int differenceInMinutes(int otherMillis) => _toDateTime
      .difference(DateTime.fromMillisecondsSinceEpoch(otherMillis))
      .inMinutes
      .abs();
}

extension StringTimeExtensions on String? {
  String get formattedTimeFromString {
    if (this == null || this!.isEmpty) return '--:--';

    final res = this!.split('.').first.split(':').map(int.parse).toList();
    if (res.length < 2) return '--:--';

    final now = DateTime.now();
    final dateTime = DateTime(now.year, now.month, now.day, res[0], res[1]);

    return DateFormat('hh:mm a').format(dateTime);
  }
}

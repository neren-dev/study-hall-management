import 'package:flutter/material.dart';

class AppThemeHelpers {
  static bool isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  /// returns white on dark mode and black on light mode
  static Color fgBlackOrWhite(BuildContext context) {
    return isDark(context) ? Colors.white : Colors.black;
  }

  /// returns black on dark mode and white on light mode
  static Color bgBlackOrWhite(BuildContext context) {
    return isDark(context) ? Colors.black : Colors.white;
  }
}

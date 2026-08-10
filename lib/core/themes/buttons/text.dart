import 'package:flutter/material.dart';

class AppTextButtonThemeData {
  static TextButtonThemeData common() {
    return TextButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return Colors.blue.withValues(alpha: 0.45);
          }
          return Colors.blue;
        }),
      ),
    );
  }
}

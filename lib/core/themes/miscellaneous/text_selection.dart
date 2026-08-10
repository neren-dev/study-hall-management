import 'package:flutter/material.dart';

class AuthTextSelectionTheme {
  static TextSelectionThemeData common() {
    return TextSelectionThemeData(
      cursorColor: Colors.blue, // Blinking cursor
      selectionColor: Colors.blue.withAlpha(
        102,
      ), // Light blue overlay (alpha = 102 ≈ 0.4)
      selectionHandleColor: Colors.blue, // Drag handles
    );
  }
}

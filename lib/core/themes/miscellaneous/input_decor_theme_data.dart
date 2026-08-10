import 'package:flutter/material.dart';

class InputDecorThemeData {
  static InputDecorationThemeData common(Color color) {
    return InputDecorationThemeData(
      labelStyle: TextStyle(color: color),
      errorStyle: TextStyle(color: Colors.red),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 2, color: color),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 1, color: color.withAlpha(210)),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 1, color: Colors.red.withAlpha(210)),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 2, color: Colors.red),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
    );
  }

  static InputDecorationThemeData dark = common(Colors.white);
  static InputDecorationThemeData light = common(Colors.black);
}

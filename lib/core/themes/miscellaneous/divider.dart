import 'package:flutter/material.dart';

class AppDividerTheme {
  static DividerThemeData primary() {
    return DividerThemeData(
      color: Colors.grey,
      radius: BorderRadius.circular(8),
      endIndent: 4,
    );
  }
}

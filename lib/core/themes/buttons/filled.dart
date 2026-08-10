import 'package:flutter/material.dart';

class AppFilledButton {
  static FilledButtonThemeData light() {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 245, 245, 245), // Light Grey
        foregroundColor: const Color.fromARGB(255, 30, 30, 30), // Charcoal Text
        disabledBackgroundColor: const Color.fromARGB(97, 245, 245, 245),
        disabledForegroundColor: const Color.fromARGB(97, 30, 30, 30),
      ),
    );
  }

  static FilledButtonThemeData dark() {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 30, 30, 30), // Dark Charcoal
        foregroundColor: const Color.fromARGB(255, 255, 255, 255), // Pure White
        disabledBackgroundColor: const Color.fromARGB(97, 30, 30, 30),
        disabledForegroundColor: const Color.fromARGB(97, 255, 255, 255),
      ),
    );
  }

  static ButtonStyle cancelTheme() {
    return FilledButton.styleFrom(
      backgroundColor: const Color.fromARGB(210, 255, 255, 255),
      disabledBackgroundColor: Colors.grey,
      foregroundColor: Colors.black87,
      disabledForegroundColor: Colors.black54,
    );
  }

  static ButtonStyle confirmTheme() {
    return FilledButton.styleFrom(
      backgroundColor: Colors.blue,
      disabledBackgroundColor: Colors.blue.withAlpha(100),
      foregroundColor: Colors.white,
      disabledForegroundColor: Colors.white.withAlpha(200),
    );
  }
}

import 'package:flutter/material.dart';

class AppElevatedButton {
  static ElevatedButtonThemeData dark() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        // 1. Enabled Style (Using the default Material dark surface hue)
        backgroundColor: const Color.fromARGB(
          255,
          30,
          30,
          30,
        ), // Lighter Black (Charcoal)
        foregroundColor: const Color.fromARGB(255, 255, 255, 255), // Pure White
        // 2. Disabled Style (Applies standard 38% Material opacity automatically)
        disabledBackgroundColor: const Color.fromARGB(
          97,
          30,
          30,
          30,
        ), // Faded Lighter Black
        disabledForegroundColor: const Color.fromARGB(
          97,
          255,
          255,
          255,
        ), // Faded White

        elevation: 2.0, // Retains default physical layout drop shadow
      ),
    );
  }

  static ElevatedButtonThemeData light() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        // 1. Enabled Style (Light Theme Background with Charcoal Text)
        backgroundColor: const Color.fromARGB(
          255,
          245,
          245,
          245,
        ), // Off-White/Light Grey
        foregroundColor: const Color.fromARGB(
          255,
          30,
          30,
          30,
        ), // Softer Charcoal Black
        // 2. Disabled Style (Applies standard 38% Material alpha opacity)
        disabledBackgroundColor: const Color.fromARGB(
          97,
          245,
          245,
          245,
        ), // Faded Light Grey
        disabledForegroundColor: const Color.fromARGB(
          97,
          30,
          30,
          30,
        ), // Faded Charcoal Text

        elevation: 2.0, // Retains default physical layout drop shadow
      ),
    );
  }

  static ButtonStyle confirmTheme() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      disabledBackgroundColor: Colors.blue.withAlpha(100),
      foregroundColor: Colors.white,
      disabledForegroundColor: Colors.white.withAlpha(200),
    );
  }

  static const RoundedRectangleBorder commonBtnCardBorder =
      RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      );

  static ButtonStyle cancelTheme() {
    return ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(210, 255, 255, 255),
      disabledBackgroundColor: Colors.grey,
      foregroundColor: Colors.black87,
      disabledForegroundColor: Colors.black54,
    );
  }
}

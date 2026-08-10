import 'package:flutter/material.dart';

class AppOutlinedButton {
  static OutlinedButtonThemeData light() {
    return OutlinedButtonThemeData(
      style:
          OutlinedButton.styleFrom(
            // Dark charcoal text color when active
            foregroundColor: const Color.fromARGB(255, 30, 30, 30),
            disabledForegroundColor: const Color.fromARGB(97, 30, 30, 30),
          ).copyWith(
            // Reactive border side tracking
            side: WidgetStateProperty.resolveWith<BorderSide>((states) {
              if (states.contains(WidgetState.disabled)) {
                return const BorderSide(
                  color: Color.fromARGB(97, 30, 30, 30),
                  width: 1.0,
                ); // Faded Border
              }
              return const BorderSide(
                color: Color.fromARGB(255, 30, 30, 30),
                width: 1.0,
              ); // Active Charcoal Border
            }),
          ),
    );
  }

  static OutlinedButtonThemeData dark() {
    return OutlinedButtonThemeData(
      style:
          OutlinedButton.styleFrom(
            // Pure white text color when active
            foregroundColor: const Color.fromARGB(255, 255, 255, 255),
            disabledForegroundColor: const Color.fromARGB(97, 255, 255, 255),
          ).copyWith(
            // Reactive border side tracking
            side: WidgetStateProperty.resolveWith<BorderSide>((states) {
              if (states.contains(WidgetState.disabled)) {
                return const BorderSide(
                  color: Color.fromARGB(97, 255, 255, 255),
                  width: 1.0,
                ); // Clean Faded Border
              }
              return const BorderSide(
                color: Color.fromARGB(255, 255, 255, 255),
                width: 1.0,
              ); // Active White Border
            }),
          ),
    );
  }
}

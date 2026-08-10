import 'package:study_hall_management/core/themes/buttons/elevated.dart';
import 'package:study_hall_management/core/themes/buttons/filled.dart';
import 'package:study_hall_management/core/themes/buttons/floating_action.dart';
import 'package:study_hall_management/core/themes/buttons/outlined.dart';
import 'package:study_hall_management/core/themes/buttons/text.dart';
import 'package:study_hall_management/core/themes/miscellaneous/input_decor_theme_data.dart';
import 'package:study_hall_management/core/themes/miscellaneous/text_selection.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,

      primaryColor: Colors.blue,

      brightness: Brightness.light,

      elevatedButtonTheme: AppElevatedButton.light(),
      filledButtonTheme: AppFilledButton.light(),
      outlinedButtonTheme: AppOutlinedButton.light(),
      textButtonTheme: AppTextButtonThemeData.common(),

      floatingActionButtonTheme: AppFloatingActionButton.common(),

      progressIndicatorTheme: ProgressIndicatorThemeData().copyWith(
        color: Colors.blue,
      ),

      inputDecorationTheme: InputDecorThemeData.light,

      textSelectionTheme: AuthTextSelectionTheme.common(),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,

      primaryColor: Colors.blue,

      brightness: Brightness.dark,

      elevatedButtonTheme: AppElevatedButton.dark(),
      filledButtonTheme: AppFilledButton.dark(),
      outlinedButtonTheme: AppOutlinedButton.dark(),
      textButtonTheme: AppTextButtonThemeData.common(),

      floatingActionButtonTheme: AppFloatingActionButton.common(),

      progressIndicatorTheme: ProgressIndicatorThemeData().copyWith(
        color: Colors.blue,
      ),

      inputDecorationTheme: InputDecorThemeData.dark,

      textSelectionTheme: AuthTextSelectionTheme.common(),
    );
  }
}

import 'package:study_hall_management/core/themes/miscellaneous/divider.dart';
import 'package:study_hall_management/core/themes/theme_helpers.dart';
import 'package:flutter/material.dart';

class LoginTheme {
  static Widget dividerRowTheme(BuildContext context, Widget dividerRow) {
    return Theme(
      data: Theme.of(context).copyWith(dividerTheme: AppDividerTheme.primary()),
      child: dividerRow,
    );
  }

  static const Color dividerColor = Color.fromARGB(255, 120, 120, 120);

  static TextStyle reauthSubtitleTextStyle(BuildContext context) {
    return TextStyle(fontSize: 18, fontWeight: FontWeight.w500);
  }

  static TextStyle titleTextStyle(BuildContext context) {
    return TextStyle(fontSize: 24, fontWeight: FontWeight.w600);
  }

  static TextStyle termsLinkTextStyle(BuildContext context) {
    return TextStyle(
      color: Colors.blue,
      decoration: TextDecoration.underline,
      decorationColor: AppThemeHelpers.fgBlackOrWhite(context),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/theme_helpers.dart';

class AppExpansionTileThemeData {
  static const ExpansionTileThemeData floorThemeData = ExpansionTileThemeData(
    backgroundColor: Color(0xFF424242),
    collapsedBackgroundColor: Color(0xFF424242),
    textColor: Colors.white,
    collapsedTextColor: Colors.white,
    iconColor: Colors.white,
    collapsedIconColor: Colors.white,
  );

  static ExpansionTileThemeData sectionThemeData(BuildContext context) =>
      ExpansionTileThemeData(
        backgroundColor: AppThemeHelpers.bgBlackOrWhite(context),
        collapsedBackgroundColor: Color.fromARGB(255, 48, 63, 159),
        collapsedTextColor: Colors.white,
        collapsedIconColor: Colors.white,
        textColor: AppThemeHelpers.fgBlackOrWhite(context),
        iconColor: AppThemeHelpers.fgBlackOrWhite(context),
      );

  static const sectionNameTextStyle = TextStyle(fontSize: 20);
  static const tileExtraDataTextStyle = TextStyle(fontSize: 14);
}

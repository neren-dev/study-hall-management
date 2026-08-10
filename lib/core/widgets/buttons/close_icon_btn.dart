import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/themes/theme_helpers.dart';

class CloseIconBtn {
  static IconButton btn(BuildContext context, {bool canClose = true}) {
    return IconButton(
      onPressed: canClose
          ? () {
              Navigator.maybePop(context);
            }
          : null,
      tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
      icon: Icon(
        AppIcons.cancel,
        color: AppThemeHelpers.fgBlackOrWhite(context).withAlpha(220),
      ),
    );
  }
}

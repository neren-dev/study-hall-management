import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/theme_helpers.dart';

class SettingsGroupTitle extends StatelessWidget {
  final String text;
  final String? subtitle;
  final Widget? warning;
  const SettingsGroupTitle({
    super.key,
    required this.text,
    this.subtitle,
    this.warning,
  });

  @override
  Widget build(BuildContext context) {
    final titleTextStyle = TextStyle(
      fontSize: 20,
      fontWeight: FontWeight(450),
      letterSpacing: 1.3,
      overflow: TextOverflow.ellipsis,
      color: AppThemeHelpers.fgBlackOrWhite(context),
    );
    return Align(
      alignment: .centerLeft,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(text, style: titleTextStyle),
            if (subtitle != null)
              Text(
                subtitle!,
                style: TextStyle(
                  color: AppThemeHelpers.fgBlackOrWhite(context).withAlpha(180),
                ),
              ),
            ?warning,
          ],
        ),
      ),
    );
  }
}

RoundedRectangleBorder commonTileBorder(BuildContext context) {
  return RoundedRectangleBorder(
    side: BorderSide(
      color: AppThemeHelpers.fgBlackOrWhite(context).withAlpha(150),
    ),
    borderRadius: BorderRadius.all(Radius.circular(12)),
  );
}

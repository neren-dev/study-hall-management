import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/theme_helpers.dart';

class SettingsItemCard extends StatelessWidget {
  final String text;
  final Widget rightWidget;
  const SettingsItemCard({
    super.key,
    required this.text,
    required this.rightWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Wrap(
          alignment: .spaceBetween,
          crossAxisAlignment: .center,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(26, 4, 4, 0),
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            rightWidget,
          ],
        ),
      ),
    );
  }
}

class SettingsItemCardCustom extends StatelessWidget {
  final Widget leftWidget;
  final MainAxisAlignment? mainAxisAlignment;
  final Widget? rightWidget;
  const SettingsItemCardCustom({
    super.key,
    required this.leftWidget,
    this.rightWidget,
    this.mainAxisAlignment,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        textTheme: Theme.of(
          context,
        ).textTheme.apply(bodyColor: AppThemeHelpers.fgBlackOrWhite(context)),
      ),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisAlignment:
                mainAxisAlignment ?? MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(26, 4, 4, 0),
                child: leftWidget,
              ),
              ?rightWidget,
            ],
          ),
        ),
      ),
    );
  }
}

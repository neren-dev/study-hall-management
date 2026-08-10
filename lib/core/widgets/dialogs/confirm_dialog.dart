import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/overlays/dialog.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';

class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({
    super.key,
    this.titleText = 'Confirm?',
    this.canClose = true,
    this.subtitleText,
    this.warningText,
    this.cancelButtonText = 'Cancel',
    this.confirmButtonText = 'Confirm',
    this.confirmButtonColor,
    this.confirmButtonTextColor,
  });
  final String? titleText;
  final bool? canClose;
  final String? subtitleText;
  final String? warningText;
  final String cancelButtonText;
  final String confirmButtonText;
  final Color? confirmButtonColor;
  final Color? confirmButtonTextColor;

  @override
  Widget build(BuildContext context) {
    return AppCommonDialog(
      children: [
        if (titleText != null) AppDialogTitle(title: titleText!),
        if (subtitleText != null)
          Align(alignment: .centerLeft, child: Text(subtitleText!)),
        if (warningText != null)
          Align(
            alignment: .centerLeft,
            child: Text(
              warningText!,
              style: const TextStyle(color: Colors.red),
            ),
          ),

        Row(
          spacing: 18,
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(cancelButtonText),
              ),
            ),
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: confirmButtonColor,
                  foregroundColor: confirmButtonTextColor,
                ),
                onPressed: () {
                  Navigator.pop(context, true);
                },
                child: Text(confirmButtonText),
              ),
            ),
          ],
        ),
      ],
    );
  }

  static Future<bool?> showDeleteConfirmationDialog(BuildContext context) {
    return showDialog<bool?>(
      context: context,
      builder: (context) => ConfirmDialog(
        titleText: 'Delete?',
        warningText: 'This action cannot be undone.',
        confirmButtonText: 'Delete',
        confirmButtonColor: Colors.red,
        confirmButtonTextColor: Colors.white70,
      ),
    );
  }

  static Future<bool?> show(BuildContext context) {
    return showDialog(context: context, builder: (context) => ConfirmDialog());
  }
}

class CustomConfirmDialog extends StatelessWidget {
  const CustomConfirmDialog({
    super.key,
    this.title = "Are you sure?",
    this.titleStyle = titleTextStyle,
    this.subtitle,
    this.subtitleTextColor,
    this.warning,
    this.warningTextColor = Colors.red,
    this.confirmText = "Confirm",
    this.cancelText = "Cancel",
    this.confirmBgColor,
    this.cancelBgColor,
    this.confirmTextColor,
    this.cancelTextColor,
  });

  /// Title
  final String title;
  final TextStyle titleStyle;

  /// Optional subtitle (hidden if null)
  final String? subtitle;
  final Color? subtitleTextColor;

  final String? warning;
  final Color warningTextColor;

  /// Button texts
  final String confirmText;
  final String cancelText;

  /// Button background colors
  final Color? confirmBgColor;
  final Color? cancelBgColor;

  /// Button text colors
  final Color? confirmTextColor;
  final Color? cancelTextColor;

  @override
  Widget build(BuildContext context) {
    return AppCommonDialog(
      children: [
        AppDialogTitle(title: title, titleStyle: titleStyle),

        if (subtitle != null)
          AppDialogSubtitle(
            subtitle: subtitle,
            subtitleTextColor: subtitleTextColor,
          ),

        if (warning != null) AppDialogWarning(warning: warning!),

        AppDialogButtonsRow(
          cancelBgColor: cancelBgColor,
          cancelTextColor: cancelTextColor,
          cancelText: cancelText,
          confirmBgColor: confirmBgColor,
          confirmTextColor: confirmTextColor,
          confirmText: confirmText,
          cancelReturnValue: () => false,
          confirmReturnValue: () => true,
        ),
      ],
    );
  }

  static Future<bool?> showAppConfirmDialog({
    required BuildContext context,
    String title = "Are you sure?",
    String? subtitle,
    Color? subtitleTextColor,
    String? warning,
    String confirmText = "Confirm",
    String cancelText = "Cancel",
    Color? confirmBgColor,
  }) async {
    return await showDialog<bool?>(
      context: context,
      builder: (_) {
        return CustomConfirmDialog(
          title: title,
          subtitle: subtitle,
          warning: warning,
          subtitleTextColor: subtitleTextColor,
          confirmText: confirmText,
          cancelText: cancelText,
          confirmBgColor: confirmBgColor,
        );
      },
    );
  }
}

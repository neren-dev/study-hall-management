import 'package:study_hall_management/core/themes/overlays/dialog.dart';
import 'package:study_hall_management/core/widgets/buttons/close_icon_btn.dart';
import 'package:flutter/material.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading_widget.dart';

/// makes the Progress Indicator's color white, as mostly the blue colored button is used for async tasks
/// covers in a [Dialog] with max width of 500 & max height of 650, with [SingleChildScrollView] & [Column]
class AppCommonDialog extends StatelessWidget {
  const AppCommonDialog({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: Colors.white,
        ),
      ),
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500, maxHeight: 650),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 18,
                children: children,
              ),
            ),
          ),
        ),
      ),
    );
  }

  static void showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const PopScope(
        canPop: false,
        child: AppCommonDialog(children: [LoadingWidget()]),
      ),
    );
  }
}

class AppDialogButtonsRow extends StatelessWidget {
  const AppDialogButtonsRow({
    super.key,
    this.cancelBgColor,
    this.cancelTextColor,
    required this.cancelText,
    this.confirmBgColor,
    this.confirmTextColor,
    this.onConfirmPressed,
    required this.cancelReturnValue,
    required this.confirmReturnValue,
    required this.confirmText,
    this.disableConfirmBtn,
  });

  final Color? cancelBgColor;
  final Color? cancelTextColor;
  final String cancelText;
  final Color? confirmBgColor;
  final Color? confirmTextColor;
  final String confirmText;
  final bool? disableConfirmBtn;
  final dynamic Function() cancelReturnValue;
  final dynamic Function() confirmReturnValue;
  final Future<void> Function()? onConfirmPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      spacing: 18,

      children: [
        /// Cancel Button
        Flexible(
          child: OutlinedButton(
            // style: AppElevatedButton.cancelTheme(),
            onPressed: () {
              Navigator.of(context).pop(cancelReturnValue());
              // Navigator.of(context).pop(false);
            },
            child: Text(cancelText),
          ),
        ),

        /// Confirm Button
        Flexible(
          child: OutlinedButton(
            // style: AppElevatedButton.confirmTheme(),
            onPressed: disableConfirmBtn == true
                ? null
                : () async {
                    if (onConfirmPressed != null) {
                      await onConfirmPressed!();
                    }
                    if (context.mounted) {
                      Navigator.of(context).pop(confirmReturnValue());
                      // router.pop(true);
                    }
                  },
            child: Text(confirmText),
          ),
        ),
      ],
    );
  }
}

class AppDialogWarning extends StatelessWidget {
  const AppDialogWarning({super.key, required this.warning});

  final String warning;

  @override
  Widget build(BuildContext context) {
    return Text(
      warning,
      style: const TextStyle(color: Colors.red),
      textAlign: TextAlign.left,
    );
  }
}

class AppDialogSubtitle extends StatelessWidget {
  const AppDialogSubtitle({
    super.key,
    required this.subtitle,
    this.subtitleTextColor,
  });

  final String? subtitle;
  final Color? subtitleTextColor;

  @override
  Widget build(BuildContext context) {
    return Text(
      subtitle!,
      style: TextStyle(color: subtitleTextColor),
      textAlign: TextAlign.left,
    );
  }
}

class AppDialogTitle extends StatelessWidget {
  const AppDialogTitle({
    super.key,
    required this.title,
    this.titleStyle,
    this.canClose = true,
  });

  final String title;
  final TextStyle? titleStyle;
  final bool canClose;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 12,
          children: [
            Flexible(
              child: Text(
                title,
                maxLines: null,
                style: titleStyle ?? titleTextStyle,
                textAlign: TextAlign.start,
              ),
            ),
            CloseIconBtn.btn(context, canClose: canClose),
          ],
        ),
        const Divider(),
      ],
    );
  }
}

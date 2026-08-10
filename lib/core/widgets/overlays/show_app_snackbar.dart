import 'package:study_hall_management/core/navigation/app_navigator.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/wobble_icon.dart';
import 'package:flutter/material.dart';

void showAppSnackbar({
  Future<void> Function()? onRetryPressed,
  required String message,
  bool clearAll = true,
  Widget? icon,
  Color? backgroundColor,
  Color? foregroundColor,
  bool persist = false,
}) {
  final context = rootNavigatorKey.currentContext;
  if (context == null) return;

  final messenger = ScaffoldMessenger.of(context);

  if (clearAll) {
    messenger.hideCurrentSnackBar();
    messenger.clearSnackBars();
  }

  final fg = foregroundColor ?? Colors.white;

  messenger.showSnackBar(
    SnackBar(
      persist: persist,
      behavior: SnackBarBehavior.floating,
      backgroundColor: backgroundColor,

      // shape: RoundedRectangleBorder(
      //   borderRadius: BorderRadius.circular(24),
      //   side: const BorderSide(color: Colors.white70),
      // ),
      content: Row(
        children: [
          if (icon != null) ...[icon, const SizedBox(width: 13)],
          Expanded(
            child: Text(message, style: TextStyle(color: fg)),
          ),
          if (onRetryPressed != null)
            TextButton(
              onPressed: () {
                messenger.hideCurrentSnackBar();
                messenger.clearSnackBars();
                onRetryPressed();
              },
              child: const Text("Retry"),
            ),
        ],
      ),
    ),
  );
}

void showErrorSnackbar({
  Future<void> Function()? onRetryPressed,
  String error = 'Some error occurred.',
  bool clearAll = true,
  Widget? icon,
}) {
  showAppSnackbar(
    message: error,
    clearAll: clearAll,
    onRetryPressed: onRetryPressed,
    icon: icon,
    backgroundColor: Colors.red,
    foregroundColor: Colors.white,
  );
}

void showSuccessSnackbar({
  Future<void> Function()? onRetryPressed,
  required String message,
  bool mounted = true,
  bool clearAll = true,
  Widget? icon,
}) {
  showAppSnackbar(
    message: message,
    clearAll: clearAll,
    onRetryPressed: onRetryPressed,
    icon: icon,
    backgroundColor: Colors.green,
    foregroundColor: Colors.white,
  );
}

void showInfoSnackbar({
  Future<void> Function()? onRetryPressed,
  required String message,
  bool mounted = true,
  bool clearAll = true,
  Widget? icon,
}) {
  final context = rootNavigatorKey.currentContext;
  if (context == null) return;

  final theme = Theme.of(context).colorScheme;

  showAppSnackbar(
    message: message,
    clearAll: clearAll,
    onRetryPressed: onRetryPressed,
    icon: icon,
    backgroundColor: theme.inverseSurface,
    foregroundColor: theme.onInverseSurface,
  );
}

void showInternetErrorSnackbar({
  Future<void> Function()? onRetryPressed,
  String message = "No internet connection",
  bool clearAll = true,
}) {
  final context = rootNavigatorKey.currentContext;
  if (context == null) return;

  final theme = Theme.of(context).colorScheme;

  showAppSnackbar(
    message: message,
    clearAll: clearAll,
    onRetryPressed: onRetryPressed,
    icon: const WobbleIcon(icon: AppIcons.wifiOff, color: Colors.blue),
    backgroundColor: theme.inverseSurface,
    foregroundColor: theme.onInverseSurface,
  );
}

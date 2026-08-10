import 'package:study_hall_management/core/navigation/app_routes.dart';
import 'package:study_hall_management/core/themes/buttons/filled.dart';
import 'package:study_hall_management/features/auth/data/auth_provider_mapper.dart';
import 'package:study_hall_management/features/shared/logic/state/effects/app_effects.dart';
import 'package:study_hall_management/features/shared/logic/state/effects/app_effects_notifier.dart';
import 'package:study_hall_management/features/auth/login/state/auth_config.dart';
import 'package:study_hall_management/features/auth/profile/state/notifier.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:flutter/material.dart';

/// onConfirm() → await onConfirm() → return true → Dialog pops itself → afterDialogPop()

class AuthActionConfirmDialog extends StatefulWidget {
  const AuthActionConfirmDialog({
    super.key,
    required this.onConfirm,
    this.afterDialogPop,

    this.title = "Are you sure?",
    this.subtitle,
    this.warning,

    this.confirmText = "Confirm",
    this.cancelText = "Cancel",

    this.autoPopOnSuccess = true,
  });

  final Future<bool> Function() onConfirm;
  final VoidCallback? afterDialogPop;

  final String title;

  final String? subtitle;

  final String? warning;

  final String confirmText;
  final String cancelText;

  /// Whether to close dialog after success
  final bool autoPopOnSuccess;

  @override
  State<AuthActionConfirmDialog> createState() =>
      _AuthActionConfirmDialogState();
}

class _AuthActionConfirmDialogState extends State<AuthActionConfirmDialog> {
  bool _isActive = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_isActive,
      child: AppCommonDialog(
        children: [
          AppDialogTitle(title: widget.title, canClose: !_isActive),

          if (widget.subtitle != null)
            AppDialogSubtitle(subtitle: widget.subtitle),

          if (widget.warning != null)
            AppDialogWarning(warning: widget.warning!),

          /// Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            spacing: 18,
            children: [
              /// Cancel
              Flexible(
                child: FilledButton(
                  onPressed: _isActive
                      ? null
                      : () {
                          Navigator.of(context).pop(false);
                        },
                  child: Text(widget.cancelText),
                ),
              ),

              /// Confirm (Async)
              Flexible(
                child: AsyncScaleButton.filled(
                  style: AppFilledButton.confirmTheme(),
                  label: widget.confirmText,
                  isDisabled: _isActive,
                  isActive: _isActive,
                  onPressed: () async {
                    _isActive = true;
                    setState(() {});

                    final result = await widget.onConfirm();

                    if (!context.mounted) {
                      return;
                    }

                    if (result) {
                      if (widget.autoPopOnSuccess) {
                        Navigator.of(context).pop(true);
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          widget.afterDialogPop?.call();
                        });
                      } else {
                        _isActive = false;
                        setState(() {});
                      }
                    } else {
                      _isActive = false;
                      setState(() {});
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// helper

class AuthActionConfirmDialogHelper {
  static Future<bool?> show({
    required BuildContext context,
    required Future<bool> Function() onConfirm,
    VoidCallback? afterDialogPop,
    bool autoPopOnSuccess = true,

    String title = "Are you sure?",
    String? subtitle,
    String? warning,
    String confirmText = "Confirm",
    Color? confirmBgColor,
  }) {
    return showDialog<bool?>(
      context: context,
      // PopScope will override barrierDismissible during loading
      builder: (_) {
        return AuthActionConfirmDialog(
          onConfirm: onConfirm,
          afterDialogPop: afterDialogPop,
          autoPopOnSuccess: autoPopOnSuccess,
          title: title,
          subtitle: subtitle,
          warning: warning,
          confirmText: confirmText,
        );
      },
    );
  }

  static Future<void> signOut(
    BuildContext context,
    Future<void> Function() onSignOut,

    bool isAnonymous,
    GlobalEffectNotifier globalEffectNotifier,
  ) async {
    final SignOutData signOutData = isAnonymous
        ? const SignOutData(
            title: 'Sign Out?',
            subtitle:
                'Guest data will be lost if you continue.\nLink this account first to preserve it.',
            warning:
                'You won\'t be able to sign back into this guest account. Data will be lost.',
          )
        : const SignOutData(
            title: 'Sign Out?',
            subtitle: 'You\'ll need to sign in again to access your account.',
            warning: 'Unsaved data may be lost!',
          );

    await AuthActionConfirmDialogHelper.show(
      context: context,
      afterDialogPop: () {
        globalEffectNotifier.emitMany([
          PushReplaceRoute(route: AppRoutes.login()),
          const ShowSuccessSnackbar("Account successfully signed out."),
        ]);
      },

      onConfirm: () async {
        await onSignOut();
        return true;
      },
      title: signOutData.title,
      subtitle: signOutData.subtitle,
      warning: signOutData.warning,
      confirmText: 'Sign Out',
      confirmBgColor: Colors.red,
    );
  }

  static Future<void> credConflictSignIn(
    BuildContext context,
    Future<bool> Function() onSignIn,
    bool isAnonymous,
  ) async {
    await AuthActionConfirmDialogHelper.show(
      context: context,
      autoPopOnSuccess: false,
      onConfirm: onSignIn,
      title: 'Account exists',
      subtitle: 'Sign in instead?',
      warning: isAnonymous
          ? 'Guest data will be lost if you continue.\nLink this account first to preserve it.'
          : 'Unsaved data may be lost!',
      confirmText: 'Sign In',
      confirmBgColor: Colors.blue,
    );
  }

  static Future<void> delete(
    BuildContext context,
    ProfileNotifier notifier,
    GlobalEffectNotifier globalEffectNotifier,
  ) async {
    await AuthActionConfirmDialogHelper.show(
      context: context,
      // autoPopOnSuccess: false,
      afterDialogPop: () {
        globalEffectNotifier.emitMany([
          PushReplaceRoute(route: AppRoutes.login()),
          const ShowSuccessSnackbar("Account successfully deleted."),
        ]);
      },
      onConfirm: notifier.deleteAccount,
      title: 'Delete Account?',
      warning: 'All your data associated with this account will be deleted.',
      confirmText: 'Delete',
      confirmBgColor: Colors.red,
    );
  }

  static Future<void> unlink(
    BuildContext context,
    ProfileNotifier notifier,
    AuthProviderType provider,
  ) async {
    final providerName = AuthProviderMapper.toName(provider);
    await AuthActionConfirmDialogHelper.show(
      context: context,
      onConfirm: () async {
        return await notifier.unlinkProvider(provider);
      },
      title: 'Unlink $providerName?',
      warning:
          'You will no longer be able to sign in to this account using ${providerName.toLowerCase()}.',
      confirmText: 'Unlink',
      confirmBgColor: Colors.red,
    );
  }
}

class SignOutData {
  final String title;
  final String subtitle;
  final String warning;

  const SignOutData({
    required this.title,
    required this.subtitle,
    required this.warning,
  });
}

import 'dart:async';

import 'package:study_hall_management/core/widgets/miscellaneous/constrained_column_card.dart';
import 'package:study_hall_management/features/auth/login/widgets/theme.dart';
import 'package:study_hall_management/core/widgets/dialogs/action_confirm_dialog.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/auth/login/widgets/terms_text.dart';
import 'package:study_hall_management/core/widgets/dialogs/confirm_dialog.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/features/auth/login/state/auth_config.dart';
import 'package:study_hall_management/features/auth/login/ui/card_fields.dart';
import 'package:study_hall_management/features/auth/login/widgets/divider_row.dart';
import 'package:study_hall_management/features/auth/login/state/effects.dart';
import 'package:study_hall_management/features/auth/login/state/notifier.dart';
import 'package:study_hall_management/features/auth/login/state/states.dart';

/// used by login, reauth, upgrade screen
/// it has no data about those three, it just shows the available buttons based on the [AuthFlow] & [AuthContext]
/// defaults to login coz login screen don't really needs anything provided
class LoginCard extends ConsumerStatefulWidget {
  final AuthFlow authFlow;
  final AuthContext authContext;
  const LoginCard({
    super.key,
    this.authFlow = const LoginFlow(),
    this.authContext = const AuthContext(),
  });

  @override
  ConsumerState<LoginCard> createState() => _LoginCardWithFieldsState();
}

class _LoginCardWithFieldsState extends ConsumerState<LoginCard> {
  AuthFlow get authFlow => widget.authFlow;
  AuthContext get authContext => widget.authContext;

  /// Derived once from [authFlow] + [authContext].
  /// Kept immutable to ensure UI stays consistent for the lifetime of this widget.
  late final AuthUIModel authUIModel;

  /// Manual listener instead of `ref.listen` to control lifecycle explicitly.
  late final LoginNotifier _notifier;

  @override
  void initState() {
    super.initState();
    authUIModel = AuthUIFactory.build(authFlow, authContext);
    _notifier = ref.read(loginProvider(authFlow).notifier);
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(loginProvider(authFlow));
    ref.listen<LoginEffect?>(loginEffectsProvider, _effectsListenerMethod);
    return _buildContent(s, authUIModel);
  }

  Future<void> _effectsListenerMethod(_, LoginEffect? next) async {
    if (next != null) {
      await _handleEffect(next);
      if (ref.context.mounted) {
        /// Clear effect after handling to prevent re-processing on rebuild
        /// (effects are single-consumption events, not persistent state).
        ref.read(loginEffectsProvider.notifier).clear();
      }
    }
  }

  Widget _buildContent(LoginState s, AuthUIModel authUIModel) {
    final bool newUser = s.newUser;
    final bool isBusy = s.isBusy;
    final LoginScreenButtons activeButton = s.activeButton;

    return PopScope(
      canPop: !isBusy,
      child: ConstrainedColumnCard(
        children: [
          Text(
            authUIModel.headerTitleBuilder == null
                ? authUIModel.title
                : authUIModel.headerTitleBuilder!(newUser),
            style: LoginTheme.titleTextStyle(context),
          ),

          if (authFlow is ReAuthFlow)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                'This action requires re-authentication.',
                style: LoginTheme.reauthSubtitleTextStyle(context),
              ),
            ),

          if (authUIModel.visibleProviders.contains(AuthProviderType.email))
            LoginCardFields(
              state: s,
              toggleNewUser: _notifier.toggleNewUser,
              authUIModel: authUIModel,
              notifier: _notifier,
            ),

          /// Terms are shown only when user is performing an action that creates
          /// or links an account (login/upgrade), not during re-authentication.
          if (authFlow is LoginFlow || authFlow is UpgradeFlow) TermsText(),

          if (authFlow is LoginFlow) const DividerRow(),

          if (authUIModel.showGuest)
            AsyncScaleButton.outlined(
              isDisabled: isBusy,
              isActive: activeButton == LoginScreenButtons.guest,
              onPressed: _onGuestButtonPressed,
              label: authUIModel.guestButtonText,
              icon: const Icon(AppIcons.person),
            ),
        ],
      ),
    );
  }

  Future<void> _onGuestButtonPressed() async {
    final result = await showGuestSignInConfirmationDialog(context);
    if (result != true || !ref.context.mounted) return;
    await _notifier.onGuestConfirmed();
  }

  /// Handles one-off UI side effects emitted by the notifier.
  /// These are intentionally separated from state to avoid rebuild-driven duplication.
  Future<void> _handleEffect(LoginEffect effect) async {
    switch (effect) {
      case CredentialConflict(:final isAnonymous, :final signIn):
        await AuthActionConfirmDialogHelper.credConflictSignIn(
          context,
          signIn,
          isAnonymous,
        );

        return;
    }
  }
}

enum LoginScreenButtons { none, login, guest }

Future<bool?> changeEmailConfirmationDialog(BuildContext context) async {
  return await CustomConfirmDialog.showAppConfirmDialog(
    context: context,
    warning:
        "After verifying the new email, you will be signed out automatically.\nPlease save any unsaved data.",
    confirmText: "Continue",
  );
}

Future<bool?> showGuestSignInConfirmationDialog(BuildContext context) async {
  return await CustomConfirmDialog.showAppConfirmDialog(
    context: context,
    title: 'Continue as Guest?',
    warning:
        "Your data will be lost if you sign out or uninstall the app before linking an account.",
    confirmText: "Continue",
  );
}

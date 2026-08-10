import 'dart:async';

import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/themes/buttons/filled.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/constrained_column_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/shared/logic/validators/login_fields_validator.dart';
import 'package:study_hall_management/features/auth/forgot_password/state/notifier.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/texts/custom_text_field.dart';

/// Represents visual/interaction states of the forgot password action button.
///
/// Note: Some of these states are derived from provider state rather than used directly.
enum ForgotPasswordButtonStates { idle, loading, underResendDelay }

/// Card widget handling the forgot password flow.
///
/// Responsibilities:
/// - Manages email input + validation UX
/// - Triggers password reset email
/// - Handles resend cooldown state and UI
/// - Adapts behavior based on async provider state
///
/// Accepts an optional [loginScreenEmailText] to prefill the email field
/// when navigated from the login screen.
class FPCard extends ConsumerStatefulWidget {
  /// Prefilled email (if coming from login screen).
  final String? loginScreenEmailText;
  const FPCard({super.key, this.loginScreenEmailText});

  @override
  ConsumerState<FPCard> createState() => _FPCardState();
}

class _FPCardState extends ConsumerState<FPCard> {
  /// Tracks whether user attempted submission at least once.
  ///
  /// Used to delay validation feedback until first interaction,
  /// avoiding premature error states on initial render.
  bool _clickedSendEmailOnce = false;

  /// Whether current email input is valid.
  bool get _isEmailValid =>
      emailValidator(_emailController.text.trim()) == null;

  /// Disables button only after first invalid submission attempt.
  bool get _validationDisablesButton => _clickedSendEmailOnce && !_isEmailValid;

  /// Form key for validating email input.
  final _resetPasswordFormKey = GlobalKey<FormState>(
    debugLabel: "resetPasswordFormKey",
  );

  /// Controller for managing email input field state.
  late final TextEditingController _emailController;

  /// Notifier for triggering forgot password actions and accessing logic layer.
  late final ForgotPasswordNotifier _notifier;

  @override
  void initState() {
    super.initState();
    _notifier = ref.read(forgotPasswordProvider.notifier);
    _emailController = TextEditingController(text: widget.loginScreenEmailText);

    // Re-validates input only after first submit attempt,
    // allowing dynamic enable/disable of the button based on current validity.
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Watches forgot password state to drive UI (loading, cooldown, etc.)
    final s = ref.watch(forgotPasswordProvider);
    final emailSentOnce = s.emailSentOnce;
    final resendTimeRemaining = s.resendTimeRemaining;
    final isBusy = s.isBusy;
    // Disables input while request is actively processing to prevent race conditions.
    final isLoading = s.isLoading;
    final isUnderDelay = s.isUnderDelay;
    // Button is disabled if:
    // - async operation is ongoing
    // - OR validation fails (only after first submit attempt)
    final shouldDisableButton = isBusy || _validationDisablesButton;

    Future<void> onPressed() async {
      await _onSendEmail(isBusy: isBusy);
    }

    /// Delegates action handling with current busy state guard.
    void onChanged(_) {
      if (isBusy || !_clickedSendEmailOnce) {
        return;
      } else {
        _resetPasswordFormKey.currentState?.validate();
        // Triggers UI update so button enable/disable reflects current validation state.
        setState(() {});
      }
    }

    return _card(
      onChanged,
      isLoading,
      context,
      shouldDisableButton,
      onPressed,
      emailSentOnce,
      resendTimeRemaining,
      isUnderDelay,
      isBusy,
    );
  }

  ConstrainedColumnCard _card(
    void Function(dynamic _) onChanged,
    bool isLoading,
    BuildContext context,
    bool shouldDisableButton,
    Future<void> Function() onPressed,
    bool emailSentOnce,
    int resendTimeRemaining,
    bool isUnderDelay,
    bool isBusy,
  ) {
    return ConstrainedColumnCard(
      children: [
        Form(
          key: _resetPasswordFormKey,
          child: CustomTextField(
            textController: _emailController,
            keyboardType: TextInputType.emailAddress,
            validator: emailValidator,
            hintText: "Email",
            helperText: "",
            autofillHints: [AutofillHints.email],
            prefixIcon: const Icon(AppIcons.email),

            onChanged: onChanged,
            enabled: !isLoading,

            // Field remains editable during resend cooldown for corrections,
            // but is disabled during active loading to prevent conflicting requests.
          ),
        ),
        ProgressIndicatorTheme(
          data: Theme.of(
            context,
          ).progressIndicatorTheme.copyWith(color: Colors.white),
          child: AsyncScaleButton.elevated(
            // Disabled when:
            // - async operation is in progress
            // - OR validation fails (after first submit attempt)
            isDisabled: shouldDisableButton,
            // Controls loading indicator visibility for this button.
            isActive: isLoading,
            onPressed: onPressed,

            // Dynamically switches label after first successful send.
            label: emailSentOnce ? "Resend Email" : "Send Email",
            style: AppFilledButton.confirmTheme(),
          ),
        ),

        // Reveals resend info only after first successful email send,
        // with smooth entrance animation.
        AnimatedSize(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            opacity: emailSentOnce ? 1 : 0,
            child: AnimatedSlide(
              duration: const Duration(milliseconds: 300),

              // Slight upward offset for subtle entrance animation.
              offset: emailSentOnce ? Offset.zero : const Offset(0, -0.1),
              curve: Curves.easeOut,
              child: emailSentOnce
                  ? Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: _afterCodeSentOnceRow(
                        resendTimeRemaining: resendTimeRemaining,
                        shouldDisableButton: shouldDisableButton,
                        underResendDelay: isUnderDelay,
                        isBusy: isBusy,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ),
      ],
    );
  }

  /// Handles send/reset email action.
  ///
  /// Flow:
  /// 1. Prevent duplicate calls if busy
  /// 2. Validate form
  /// 3. Enable validation feedback after first failed attempt
  /// 4. Trigger provider action
  Future<void> _onSendEmail({required bool isBusy}) async {
    if (isBusy) return;
    if (_resetPasswordFormKey.currentState?.validate() != true) {
      // Enables validation feedback after first invalid submission attempt.
      if (!_clickedSendEmailOnce) {
        setState(() {
          _clickedSendEmailOnce = true;
        });
      }
      return;
    }
    await _notifier.sendResetEmail(_emailController.text.trim());
  }

  /// UI shown after at least one reset email has been sent.
  ///
  /// Displays:
  /// - Confirmation message
  /// - Resend cooldown timer OR resend button
  Widget _afterCodeSentOnceRow({
    required int resendTimeRemaining,
    required bool shouldDisableButton,
    required bool underResendDelay,
    required bool isBusy,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      spacing: 12,
      children: [
        const Text("Password reset link has been sent to your email."),
        underResendDelay
            ? Text(
                "Did not recieve email?\nResend email after $resendTimeRemaining seconds.",
              )
            : const Text("Did not recieve email?\nResend email."),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Go To Login'),
        ),
      ],
    );
  }
}

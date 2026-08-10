import 'package:study_hall_management/core/themes/buttons/filled.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/constrained_column_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/auth/verify_email/state/notifier.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/texts/custom_text_field.dart';

class VerifyEmailScreen extends ConsumerStatefulWidget {
  final String emailText;
  const VerifyEmailScreen({super.key, required this.emailText});

  @override
  ConsumerState<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen> {
  late TextEditingController _emailTextController;

  @override
  void initState() {
    super.initState();

    /// Prefilled and read-only email passed from previous flow.
    _emailTextController = TextEditingController(text: widget.emailText);
  }

  @override
  void dispose() {
    _emailTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(verifyEmailProvider);
    final notifier = ref.read(verifyEmailProvider.notifier);
    final int resendTimeRemaining = s.resendTimeRemaining;
    final bool isBusy = s.isBusy;
    final bool verificationEmailSentOnce = s.verificationEmailSentOnce;
    final VerifyEmailScreenButtons activeButton = s.activeButton;

    return PopScope(
      canPop: !s.isBusy,
      child: Scaffold(
        appBar: AppBar(title: const Text('Verify Email')),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
          child: SingleChildScrollView(
            child: Center(
              child: ConstrainedColumnCard(
                children: [
                  CustomTextField(
                    textController: _emailTextController,
                    prefixIcon: const Icon(AppIcons.email),
                    labelText: "Email",
                    readOnly: true,
                  ),

                  AsyncScaleButton.elevated(
                    onPressed: notifier.onSendEmailPressed,

                    /// Disabled while request is in progress OR cooldown is active.
                    isDisabled: isBusy || resendTimeRemaining != 0,
                    isActive:
                        activeButton == VerifyEmailScreenButtons.sendEmail,
                    label: verificationEmailSentOnce
                        ? "Resend Email"
                        : "Send Email",
                  ),

                  /// Combines size, opacity, and slide animations for smooth appearance
                  /// of post-email-sent content without abrupt layout jumps.
                  AnimatedSize(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                    alignment: Alignment.topCenter,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeIn,

                      /// UI becomes visible only after first email is sent.
                      opacity: verificationEmailSentOnce ? 1 : 0,
                      child: verificationEmailSentOnce
                          ? AnimatedSlide(
                              duration: const Duration(milliseconds: 350),
                              curve: Curves.easeOut,
                              offset: verificationEmailSentOnce
                                  ? Offset.zero
                                  : const Offset(0, -0.1),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                spacing: 10,
                                children: [
                                  const SizedBox(height: 10),

                                  const Text(
                                    "Email verification link has been sent to your email.\n"
                                    "Please check your email inbox and click the link to verify.",
                                  ),

                                  if (resendTimeRemaining != 0)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),

                                      /// Countdown managed by state to prevent rapid resend requests.
                                      child: Text(
                                        "Resend verification email in $resendTimeRemaining seconds.",
                                      ),
                                    ),

                                  ProgressIndicatorTheme(
                                    data: Theme.of(context)
                                        .progressIndicatorTheme
                                        .copyWith(color: Colors.white),
                                    child: AsyncScaleButton.elevated(
                                      onPressed: notifier.onIVerifiedPressed,
                                      isDisabled: isBusy,
                                      isActive:
                                          activeButton ==
                                          VerifyEmailScreenButtons
                                              .checkVerified,
                                      label: "I Verified",
                                      style: AppFilledButton.confirmTheme(),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum VerifyEmailScreenButtons { sendEmail, checkVerified, none }

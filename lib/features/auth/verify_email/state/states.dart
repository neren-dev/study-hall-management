import 'package:study_hall_management/features/auth/verify_email/verify_email_screen.dart';

class VerifyEmailState {
  final int resendTimeRemaining;
  final VerifyEmailScreenButtons activeButton;
  final bool verificationEmailSentOnce;

  const VerifyEmailState({
    this.resendTimeRemaining = 0,
    this.activeButton = VerifyEmailScreenButtons.none,
    this.verificationEmailSentOnce = false,
  });

  bool get isBusy => activeButton != VerifyEmailScreenButtons.none;

  VerifyEmailState copyWith({
    int? resendTimeRemaining,
    VerifyEmailScreenButtons? activeButton,
    bool? verificationEmailSentOnce,
  }) {
    return VerifyEmailState(
      resendTimeRemaining: resendTimeRemaining ?? this.resendTimeRemaining,
      activeButton: activeButton ?? this.activeButton,
      verificationEmailSentOnce:
          verificationEmailSentOnce ?? this.verificationEmailSentOnce,
    );
  }
}

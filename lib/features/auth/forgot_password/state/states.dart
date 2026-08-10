import 'package:study_hall_management/features/auth/forgot_password/ui/card.dart';

class ForgotPasswordState {
  final int resendTimeRemaining;
  final bool emailSentOnce;
  final ForgotPasswordButtonStates buttonState;

  const ForgotPasswordState({
    this.resendTimeRemaining = 0,
    this.emailSentOnce = false,
    this.buttonState = ForgotPasswordButtonStates.idle,
  });

  // Derived

  bool get isLoading => buttonState == ForgotPasswordButtonStates.loading;

  bool get isUnderDelay =>
      buttonState == ForgotPasswordButtonStates.underResendDelay;

  bool get isIdle => buttonState == ForgotPasswordButtonStates.idle;

  bool get isBusy => !isIdle;

  // replaces multiple UI conditions
  bool get canResend => isIdle && emailSentOnce;

  bool get showResendTimer => isUnderDelay;

  bool get showSuccessMessage => emailSentOnce;

  // copyWith

  ForgotPasswordState copyWith({
    int? resendTimeRemaining,
    bool? emailSentOnce,
    ForgotPasswordButtonStates? buttonState,
  }) {
    return ForgotPasswordState(
      resendTimeRemaining: resendTimeRemaining ?? this.resendTimeRemaining,
      emailSentOnce: emailSentOnce ?? this.emailSentOnce,
      buttonState: buttonState ?? this.buttonState,
    );
  }
}

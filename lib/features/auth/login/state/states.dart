import 'package:flutter/foundation.dart';
import 'package:study_hall_management/features/auth/login/ui/card.dart';

@immutable
class LoginState {
  /// Tracks which button is currently performing an async action,
  /// so only that button shows a loading indicator.
  final LoginScreenButtons activeButton;
  final bool didRecoverOnce;

  /// Indicates whether the flow is in "create account" mode vs "login".
  final bool newUser;

  /// NOTE:
  /// `attemptedWhenInvalid` is required to control when validation becomes reactive.
  /// Without it, the button would either:
  /// - stay disabled initially (bad UX), or
  /// - not update with field changes (no setState trigger).
  /// It acts as a public "interaction started" flag (since Flutter's internal one isn't accessible).
  final bool attemptedWhenInvalid;

  const LoginState({
    required this.activeButton,
    required this.didRecoverOnce,
    required this.newUser,
    required this.attemptedWhenInvalid,
  });

  /// Derived state to disable inputs when any action is in progress.
  bool get isBusy => activeButton != LoginScreenButtons.none;

  /// Default state for fresh login screen.
  factory LoginState.initial() {
    return LoginState(
      activeButton: LoginScreenButtons.none,
      didRecoverOnce: false,
      newUser: false,
      attemptedWhenInvalid: false,
    );
  }

  LoginState copyWith({
    LoginScreenButtons? activeButton,
    bool? didRecoverOnce,
    bool? newUser,
    bool? attemptedWhenInvalid,
  }) {
    return LoginState(
      activeButton: activeButton ?? this.activeButton,
      didRecoverOnce: didRecoverOnce ?? this.didRecoverOnce,
      newUser: newUser ?? this.newUser,
      attemptedWhenInvalid: attemptedWhenInvalid ?? this.attemptedWhenInvalid,
    );
  }
}

import 'package:study_hall_management/core/navigation/route_transitions.dart';
import 'package:study_hall_management/features/auth/forgot_password/ui/screen.dart';
import 'package:study_hall_management/features/auth/login/state/auth_config.dart';
import 'package:study_hall_management/features/auth/login/ui/screen.dart';
import 'package:study_hall_management/features/auth/verify_email/verify_email_screen.dart';
import 'package:study_hall_management/features/auth/profile/profile_screen.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static Route<void> login({
    AuthFlow authFlow = const LoginFlow(),
    AuthContext authContext = const AuthContext(),
  }) {
    return SlidePageRoute(
      builder: (_) => LoginScreen(authFlow: authFlow, authContext: authContext),
    );
  }

  static Route<void> forgotPassword(String email) {
    return SlidePageRoute(
      builder: (_) => ForgotPasswordScreen(emailText: email),
    );
  }

  static Route<void> profile() {
    return MaterialPageRoute(builder: (_) => const ProfileScreen());
  }

  static Route<void> verifyEmail(String email) {
    return FadePageRoute(builder: (_) => VerifyEmailScreen(emailText: email));
  }
}

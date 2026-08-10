import 'package:flutter/material.dart';
import 'package:study_hall_management/features/auth/forgot_password/ui/card.dart';

/// Screen for initiating password reset.
///
/// Accepts a prefilled [emailText], typically passed from the login flow
/// to improve user experience.
class ForgotPasswordScreen extends StatelessWidget {
  /// Prefilled email value carried from previous screen (e.g., login).
  final String emailText;
  const ForgotPasswordScreen({super.key, required this.emailText});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset Password')),
      body: SafeArea(
        top: false,
        // Scrollable to handle small screens / keyboard overlap scenarios.
        child: SingleChildScrollView(
          // Centers the card horizontally while allowing vertical flow.
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [FPCard(loginScreenEmailText: emailText)],
            ),
          ),
        ),
      ),
    );
  }
}

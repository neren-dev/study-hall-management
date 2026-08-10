import 'package:flutter/material.dart';
import 'package:study_hall_management/features/auth/login/state/auth_config.dart';
import 'package:study_hall_management/features/auth/login/ui/card.dart';

class LoginScreen extends StatelessWidget {
  final AuthFlow authFlow;
  final AuthContext authContext;
  const LoginScreen({
    super.key,
    required this.authFlow,
    required this.authContext,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome')),

      body: const SafeArea(
        child: SingleChildScrollView(
          /// ScrollView prevents overflow on small screens,
          /// while Center keeps content visually centered on larger screens.
          child: Center(child: LoginCard()),
        ),
      ),
    );
  }
}

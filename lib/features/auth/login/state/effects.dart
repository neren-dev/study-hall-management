import 'dart:async';

sealed class LoginEffect {
  const LoginEffect();
}

class CredentialConflict extends LoginEffect {
  final bool isAnonymous;
  final Future<bool> Function() signIn;
  const CredentialConflict({required this.isAnonymous, required this.signIn});
}

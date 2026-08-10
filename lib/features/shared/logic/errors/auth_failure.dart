import 'package:firebase_auth/firebase_auth.dart';

class AuthFailure implements Exception {
  final AuthFailureType type;
  final String? debugMessage;
  final AuthFailureData? authFailureData;
  const AuthFailure(this.type, {this.debugMessage, this.authFailureData});
}

class AuthFailureData {
  final String? email;
  final AuthCredential? credential;
  const AuthFailureData({this.email, this.credential});
}

enum AuthFailureType {
  invalidCredentials,
  invalidEmail,
  invalidPassword,
  userNotFound,
  userDisabled,
  providerAlreadyLinked,
  providerNotLinked,
  emailAlreadyVerified,
  emailNotVerified,
  emailAlreadyInUse,
  credentialAlreadyInUse,
  accountExistsWithDifferentCred,
  weakPassword,
  network,
  tooManyRequests,
  requiresRecentLogin,
  userCancelled,
  userEmailNotFound,
  lastProvider,
  userCurrentlyNotSignedIn,
  couldNotOpenUrl,
  unknown,
}

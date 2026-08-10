import 'package:firebase_auth/firebase_auth.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure.dart';

class RepoMappers {
  static AuthFailure mapFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      // Invalid credentials group
      case 'wrong-password':
      // The 'wrong-password' error should be presented using a generic message to avoid exposing sensitive authentication details.
      case 'invalid-credential':
        return const AuthFailure(AuthFailureType.invalidCredentials);

      case 'auth/invalid-email':
      // Occurs during password reset email requests; no special handling is required.
      case 'invalid-email':
        // The exact source of this error is unclear due to abstraction in the underlying implementation.
        return const AuthFailure(AuthFailureType.invalidEmail);
      case 'invalid-password':
        // The 'invalid-password' error occurs when a null or empty password is provided.
        // This should ideally be validated on the client side and communicated to the user via UI feedback (e.g., a snackbar).
        return const AuthFailure(AuthFailureType.invalidPassword);

      // 👤 User related
      // The 'user-not-found' error occurs when attempting to sign in with email and password for a non-existent account.
      // In sign-in flows, the user should be prompted to create a new account.
      // In re-authentication flows, the user should be prompted to sign in again.
      // Both scenarios currently share the same error code and must be distinguished at the UI level.
      case 'user-not-found':
        return const AuthFailure(AuthFailureType.userNotFound);

      case 'user-disabled':
        return const AuthFailure(AuthFailureType.userDisabled);

      case 'provider-already-linked':
        return const AuthFailure(AuthFailureType.providerAlreadyLinked);

      // 📧 Email related

      case 'email-already-in-use':
        return AuthFailure(
          AuthFailureType.emailAlreadyInUse,
          authFailureData: AuthFailureData(email: e.email),
        );

      case 'account-exists-with-different-credential':
        // Occurs during credential-based sign-in when the email is associated with a different account.
        // This is relevant only within the login flow.
        return AuthFailure(
          AuthFailureType.accountExistsWithDifferentCred,
          authFailureData: AuthFailureData(
            email: e.email,
            credential: e.credential,
          ),
        );

      case 'credential-already-in-use':
        return AuthFailure(
          AuthFailureType.credentialAlreadyInUse,
          authFailureData: AuthFailureData(
            email: e.email,

            credential: e.credential,
          ),
        );

      case 'weak-password':
        return const AuthFailure(AuthFailureType.weakPassword);

      // 🌐 Network / rate limit
      case 'network-request-failed':
        return const AuthFailure(AuthFailureType.network);

      case 'too-many-requests':
        return const AuthFailure(AuthFailureType.tooManyRequests);

      // 🔁 Flow control
      case 'requires-recent-login':
        return AuthFailure(
          AuthFailureType.requiresRecentLogin,
          authFailureData: AuthFailureData(email: e.email),
        );

      default:
        return const AuthFailure(AuthFailureType.unknown);
    }
  }
}

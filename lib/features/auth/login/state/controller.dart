import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/auth/domain/user_abstract_repo.dart';
import 'package:study_hall_management/features/auth/data/firebase_user_repo.dart';
import 'package:study_hall_management/features/shared/logic/state/effects/app_effects.dart';
import 'package:study_hall_management/features/auth/login/state/auth_config.dart';

/// Provides LoginController with injected repo dependency (easy to mock in tests).
final Provider<LoginController> loginControllerProvider = Provider(
  (ref) => LoginController(repo: ref.read(userRepoProvider)),
);

class LoginController {
  final UserAbstractRepo repo;

  LoginController({required this.repo});

  /// Extracts email specifically from email/password provider (not all providers expose email reliably).
  /// In normal flows this should not be null, but may be null for some providers.

  Future<List<AppEffect>> onEmailPressed({
    required AuthFlow authFlow,
    required String email,
    required String password,
    required bool newUser,
  }) async {
    User user;
    switch (authFlow) {
      case LoginFlow():
        if (newUser) {
          user = await repo.createUserWithEmailAndPassword(
            email: email,
            password: password,
          );
        } else {
          user = await repo.signInWithEmailAndPassword(
            email: email,
            password: password,
          );
        }
        break;

      case UpgradeFlow():
        user = await repo.linkAccountToEmailAndPassword(
          email: email,
          password: password,
        );
        break;

      case ReAuthFlow():
        await repo.reauthWithEmailAndPassword(password: password);
        return [ShowSuccessSnackbar('Reauthentication successful.')];
    }
    final effects = <AppEffect>[];
    // this already checks if its on web or not

    /// Refreshes user data to ensure latest emailVerified state.
    await user.reload();

    // I'm using this long method to make sure to get the email of email&password provider
    final userEmail = user.providerData
        .where((e) => e.providerId == EmailAuthProvider.PROVIDER_ID)
        .firstOrNull
        ?.email;

    if (authFlow is LoginFlow) {
      // im just hoping that userEmail is not null
      effects.add(ShowSuccessSnackbar('Successfully signed in as $userEmail'));
    } else if (authFlow is UpgradeFlow) {
      effects.add(ShowSuccessSnackbar('Successfully linked with $userEmail'));
    }

    /// Automatically sends verification email if account is not yet verified.
    if (!user.emailVerified) {
      await user.sendEmailVerification();
      effects.add(
        const ShowInfoSnackbar(
          "Verification link has been sent to your email. Please refresh the app after verfification is completed.",
          clearAll: false,
        ),
      );
    }
    return effects;
  }
}

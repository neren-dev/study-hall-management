import 'dart:developer' as developer;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/auth/domain/user_abstract_repo.dart';
import 'package:study_hall_management/features/auth/data/repo_mappers.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure.dart';

final userRepoProvider = Provider<UserAbstractRepo>((_) => UserRepoImpl());

class UserRepoImpl implements UserAbstractRepo {
  FirebaseAuth get _firebaseAuth => FirebaseAuth.instance;

  @override
  Future<UserCredential> signInWithCreds(AuthCredential creds) async {
    return await _wrapActionWithTryCatch<UserCredential>(
      action: () async {
        return await _firebaseAuth.signInWithCredential(creds);
      },
    );
  }

  @override
  Future<UserCredential> linkWithCreds(AuthCredential creds) async {
    return await _wrapActionWithTryCatch<UserCredential>(
      action: () async {
        final user = getCurrentUserAsUserThrowIfNull();
        final userCreds = await user.linkWithCredential(creds);
        await user.reload();
        return userCreds;
      },
    );
  }

  @override
  Future<UserCredential> reAuthWithCreds(AuthCredential creds) async {
    return await _wrapActionWithTryCatch(
      action: () async {
        final user = getCurrentUserAsUserThrowIfNull();
        final userCreds = await user.reauthenticateWithCredential(creds);
        await user.reload();
        return userCreds;
      },
    );
  }

  @override
  Future<User> anonymousSignInUser() async {
    return await _wrapActionWithTryCatch<User>(
      action: () async {
        final UserCredential userCredential = await _firebaseAuth
            .signInAnonymously();
        final User user = getUserFromCredsAsUserThrowIfNull(
          userCredential: userCredential,
        );
        return user;
      },
    );
  }

  @override
  Future<void> signOutUser() async {
    await _wrapActionWithTryCatch(
      action: () async {
        await _firebaseAuth.signOut();
      },
    );
  }

  @override
  Future<void> deleteCurrentUserAccount() async {
    await _wrapActionWithTryCatch(
      action: () async {
        final User user = getCurrentUserAsUserThrowIfNull();
        await user.delete();
      },
    );
  }

  @override
  Future<void> reauthWithEmailAndPassword({required String password}) async {
    await _wrapActionWithTryCatch(
      action: () async {
        final user = getCurrentUserAsUserThrowIfNull();

        if (user.email == null) {
          throw AuthFailure(AuthFailureType.userEmailNotFound);
        }
        final creds = EmailAuthProvider.credential(
          email: user.email!,
          password: password.trim(),
        );
        await reAuthWithCreds(creds);
      },
    );
  }

  @override
  Future<void> reauthWithEmailAndPasswordThenDelete({
    required String password,
  }) async {
    await _wrapActionWithTryCatch(
      action: () async {
        await reauthWithEmailAndPassword(password: password.trim());
        await deleteCurrentUserAccount();
      },
    );
  }

  @override
  Future<User> linkAccountToEmailAndPassword({
    required String password,
    required String email,
  }) async {
    return await _wrapActionWithTryCatch<User>(
      action: () async {
        final credential = EmailAuthProvider.credential(
          email: email.trim(),
          password: password.trim(),
        );
        // If the current user is anonymous, linking may fail when credentials already exist.
        // Since the flow allows switching to sign-in in such cases, existing anonymous data may be lost.
        // The user should be warned accordingly.
        final userCred = await linkWithCreds(credential);
        return getUserFromCredsAsUserThrowIfNull(userCredential: userCred);
      },
    );
  }

  @override
  Future<User> signInWithEmailAndPassword({
    required String password,
    required String email,
  }) async {
    return await _wrapActionWithTryCatch<User>(
      action: () async {
        final UserCredential userCredential = await _firebaseAuth
            .signInWithEmailAndPassword(
              email: email.trim(),
              password: password.trim(),
            );
        final User user = getUserFromCredsAsUserThrowIfNull(
          userCredential: userCredential,
        );
        return user;
      },
    );
  }

  @override
  Future<User> createUserWithEmailAndPassword({
    required String password,
    required String email,
  }) async {
    return await _wrapActionWithTryCatch<User>(
      action: () async {
        final UserCredential userCredential = await _firebaseAuth
            .createUserWithEmailAndPassword(
              email: email.trim(),
              password: password.trim(),
            );
        final User user = getUserFromCredsAsUserThrowIfNull(
          userCredential: userCredential,
        );

        // The user should be informed to verify their email after account creation
        // and refresh the application state upon successful verification.
        return user;
      },
    );
  }

  @override
  Future<void> sendEmailVerification() async {
    await _wrapActionWithTryCatch(
      action: () async {
        final User user = getCurrentUserAsUserThrowIfNull();
        if (!user.emailVerified) {
          await user.sendEmailVerification();
        } else {
          throw AuthFailure(AuthFailureType.emailAlreadyVerified);
        }
      },
    );
  }

  @override
  Future<void> sendEmailToResetPassword({required String email}) async {
    await _wrapActionWithTryCatch(
      action: () async {
        await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
      },
    );
  }

  @override
  User getCurrentUserAsUserThrowIfNull() {
    final User? user = _firebaseAuth.currentUser;
    if (user == null) {
      throw AuthFailure(AuthFailureType.userCurrentlyNotSignedIn);
    }
    return user;
  }

  @override
  Future<void> updateDisplayName(String newName) async {
    await _wrapActionWithTryCatch(
      action: () async {
        final user = getCurrentUserAsUserThrowIfNull();
        await user.updateDisplayName(newName);
        await user.reload();
      },
    );
  }

  @override
  Future<void> updatePhotoURL(String newPhotoURL) async {
    await _wrapActionWithTryCatch(
      action: () async {
        final user = getCurrentUserAsUserThrowIfNull();
        await user.updatePhotoURL(newPhotoURL);
        await user.reload();
      },
    );
  }

  @override
  Future<void> verifyBeforeUpdateEmail(String newEmail) async {
    await _wrapActionWithTryCatch(
      action: () async {
        await getCurrentUserAsUserThrowIfNull().verifyBeforeUpdateEmail(
          newEmail,
        );
      },
    );
  }

  @override
  Future<void> updatePassword(String newPassword) async {
    await _wrapActionWithTryCatch(
      action: () async {
        await getCurrentUserAsUserThrowIfNull().updatePassword(newPassword);
      },
    );
  }

  @override
  Future<void> unlink(String provider) async {
    await _wrapActionWithTryCatch(
      action: () async {
        final user = getCurrentUserAsUserThrowIfNull();
        // Prevent unlinking the last remaining authentication provider,
        // as this would leave the account without any valid sign-in method.
        if (user.providerData.map((e) => e.providerId).length <= 1) {
          throw AuthFailure(AuthFailureType.lastProvider);
        }
        await user.unlink(provider);
        await user.reload();
      },
    );
  }

  User getUserFromCredsAsUserThrowIfNull({
    required UserCredential userCredential,
  }) {
    final User? user = userCredential.user;
    if (user == null) {
      // Represents an internal failure where no user is returned.
      // This is treated as an unknown error, as it is not actionable by the user.
      throw AuthFailure(AuthFailureType.unknown);
    }
    return user;
  }
}

Future<T> _wrapActionWithTryCatch<T>({
  required Future<T> Function() action,
}) async {
  try {
    return await action();
  } on FirebaseAuthException catch (e, st) {
    _log('$e\n$st');
    throw RepoMappers.mapFirebaseError(e);
  } on AuthFailure catch (e, st) {
    _log('$e\n$st');
    rethrow;
  } catch (e, st) {
    _log('$e\n$st');
    throw AuthFailure(AuthFailureType.unknown);
  }
}

void _log(String message) {
  if (kDebugMode) {
    developer.log(message, name: 'UserRepoImpl');
  }
}

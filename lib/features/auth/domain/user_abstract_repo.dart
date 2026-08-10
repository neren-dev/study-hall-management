import 'package:firebase_auth/firebase_auth.dart';

abstract class UserAbstractRepo {
  const UserAbstractRepo();

  Future<User> anonymousSignInUser();
  Future<User> signInWithEmailAndPassword({
    required String password,
    required String email,
  });
  Future<UserCredential> signInWithCreds(AuthCredential creds);
  Future<UserCredential> linkWithCreds(AuthCredential creds);
  Future<UserCredential> reAuthWithCreds(AuthCredential creds);
  Future<User> createUserWithEmailAndPassword({
    required String password,
    required String email,
  });
  Future<void> sendEmailVerification();
  User getCurrentUserAsUserThrowIfNull();
  Future<void> signOutUser();
  Future<User> linkAccountToEmailAndPassword({
    required String password,
    required String email,
  });
  Future<void> sendEmailToResetPassword({required String email});

  Future<void> deleteCurrentUserAccount();
  Future<void> reauthWithEmailAndPasswordThenDelete({required String password});
  Future<void> reauthWithEmailAndPassword({required String password});
  Future<void> updateDisplayName(String newName);
  Future<void> updatePhotoURL(String newPhotoURL);
  Future<void> verifyBeforeUpdateEmail(String newEmail);
  Future<void> updatePassword(String newPassword);
  Future<void> unlink(String provider);
}

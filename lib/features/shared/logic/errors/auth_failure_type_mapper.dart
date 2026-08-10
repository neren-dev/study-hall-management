import 'package:study_hall_management/features/shared/logic/errors/auth_failure.dart';
import 'package:study_hall_management/features/auth/login/state/auth_config.dart';

String authFailureTypeMapper(AuthFailureType type) {
  switch (type) {
    case AuthFailureType.invalidCredentials:
      return "Invalid credentials.";
    case AuthFailureType.userNotFound:
      return "No account found.";
    case AuthFailureType.userDisabled:
      return "This user account has been disabled.";
    case AuthFailureType.providerAlreadyLinked:
      return "This user account is already linked with this provider.";
    case AuthFailureType.providerNotLinked:
      return "This user account is NOT linked with this provider.";
    case AuthFailureType.emailAlreadyInUse:
      return "This email is already in use with a different sign-in method. Try signing in.";
    case AuthFailureType.credentialAlreadyInUse:
      return "An account exists with a different sign-in method.";
    case AuthFailureType.weakPassword:
      return "Your password is too weak. Please choose a stronger password.";
    case AuthFailureType.network:
      return "Internet unavailable, please connect to internet to continue.";
    case AuthFailureType.tooManyRequests:
      return "Too many requests, please try again later.";
    case AuthFailureType.requiresRecentLogin:
      return "Please re-login to perform this action.";
    case AuthFailureType.userCancelled:
      return "Operation cancelled by user.";
    case AuthFailureType.lastProvider:
      return "Cannot unlink the last provider. Link with another provider first.";
    case AuthFailureType.userCurrentlyNotSignedIn:
      return "No user is currently signed in.";
    case AuthFailureType.emailAlreadyVerified:
      return "Email is already verified.\nPlease restart the app.";
    case AuthFailureType.emailNotVerified:
      return "Email has not been verified yet.";

    case AuthFailureType.userEmailNotFound:
      return "Email is missing. Please try again.";

    case AuthFailureType.unknown:
      return "Some unknown error occurred.";

    case AuthFailureType.invalidEmail:
      return "Please enter a valid email address.";
    case AuthFailureType.invalidPassword:
      return "Invalid password. Please try again.";
    case AuthFailureType.couldNotOpenUrl:
      return "Could not open url.";
    case AuthFailureType.accountExistsWithDifferentCred:
      return "An account already exists with a different sign-in method. Please sign in using that method.";
  }
}

// 'es' denotes errors intended to be displayed via a snackbar.

AuthFailureType filterAuthFailure(AuthFailureType type, AuthFlow flow) {
  switch (type) {
    // Errors that are passed through unchanged across all authentication flows.    case AuthFailureType.network: // es
    case AuthFailureType.network:
    case AuthFailureType.invalidEmail: // es
    case AuthFailureType.weakPassword: // es
    case AuthFailureType.userDisabled:
    // This error is intentionally ignored in the UI layer.
    case AuthFailureType.userCancelled:
    case AuthFailureType.tooManyRequests: // es
    case AuthFailureType.invalidPassword: // es
    case AuthFailureType.invalidCredentials: // es
      return type;
    default:
      break;
  }
  switch (flow) {
    case LoginFlow():
      return _loginFilter(type);
    case UpgradeFlow():
      return _linkFilter(type);
    case ReAuthFlow():
      return _reAuthFilter(type);
  }
}

AuthFailureType _loginFilter(AuthFailureType type) {
  switch (type) {
    // Prompt the user to create a new account.
    case AuthFailureType.userNotFound:
    case AuthFailureType.emailAlreadyInUse:
    case AuthFailureType.couldNotOpenUrl: // es
    case AuthFailureType.accountExistsWithDifferentCred:
      return type;
    default:
      return AuthFailureType.unknown;
  }
}

AuthFailureType _linkFilter(AuthFailureType type) {
  switch (type) {
    case AuthFailureType.emailAlreadyInUse:
    // Close the linking UI and display a success message indicating the provider is already linked.
    case AuthFailureType.providerAlreadyLinked:
    // Prompt the user to sign in using the associated credential.
    case AuthFailureType.credentialAlreadyInUse:
    case AuthFailureType.couldNotOpenUrl: // es
      return type;

    default:
      return AuthFailureType.unknown;
  }
}

AuthFailureType _reAuthFilter(AuthFailureType type) {
  switch (type) {
    case AuthFailureType.userNotFound:
      return type;
    default:
      return AuthFailureType.unknown;
  }
}

AuthFailureType filterProfileFailure(AuthFailureType type) {
  switch (type) {
    case AuthFailureType.network:
    case AuthFailureType.invalidEmail: // es
    case AuthFailureType.weakPassword: // es
    case AuthFailureType.userDisabled: // Prompt the user to sign out.
    case AuthFailureType.lastProvider: // es
    case AuthFailureType.invalidPassword: // es
    case AuthFailureType.tooManyRequests:
    case AuthFailureType.requiresRecentLogin:
    case AuthFailureType.providerNotLinked: // es
    case AuthFailureType.emailAlreadyInUse: // es
    case AuthFailureType
        .invalidCredentials: // es; represents a non-specific error
      return type;
    default:
      return AuthFailureType.unknown;
  }
}

AuthFailureType filterVerifyEmailFailure(AuthFailureType type) {
  switch (type) {
    case AuthFailureType.network:
    case AuthFailureType.invalidEmail: // es
    case AuthFailureType.userDisabled: // ask sign out
    case AuthFailureType.tooManyRequests:
    case AuthFailureType.emailNotVerified:
    case AuthFailureType.providerNotLinked: //es
    case AuthFailureType.invalidCredentials: // es (not a specific error)
    case AuthFailureType.emailAlreadyVerified:
      return type;
    default:
      return AuthFailureType.unknown;
  }
}

AuthFailureType filterForgotPasswordFailure(AuthFailureType type) {
  switch (type) {
    case AuthFailureType.network:
    case AuthFailureType.invalidEmail:
    case AuthFailureType.tooManyRequests:
    case AuthFailureType.userDisabled:
    case AuthFailureType.userNotFound:
      return type;
    default:
      return AuthFailureType.unknown;
  }
}

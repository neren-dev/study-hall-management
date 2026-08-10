class AuthContext {
  final Set<AuthProviderType> connectedProviders;
  final String? email;

  const AuthContext({this.connectedProviders = const {}, this.email});

  /// Returns:
  /// - `null` → email provider not linked
  /// - `true` → email provider linked, but email is empty
  /// - `false` → email provider linked and email is present
  bool? get emailEmptyWhenEmailConnected {
    if (connectedProviders.contains(AuthProviderType.email)) {
      return email?.isEmpty == true;
    }
    return null;
  }
}

/// Represents the current authentication flow driving UI + behavior.
sealed class AuthFlow {
  const AuthFlow();
}

class LoginFlow extends AuthFlow {
  const LoginFlow();
  @override
  bool operator ==(Object other) => other is LoginFlow;

  @override
  int get hashCode => runtimeType.hashCode;
}

class UpgradeFlow extends AuthFlow {
  const UpgradeFlow();
  @override
  bool operator ==(Object other) => other is UpgradeFlow;

  @override
  int get hashCode => runtimeType.hashCode;
}

/// Re-authentication flow (e.g., for sensitive actions like delete/change password).
class ReAuthFlow extends AuthFlow {
  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is ReAuthFlow;

  @override
  int get hashCode => runtimeType.hashCode;
}

/// UI configuration model derived from [AuthFlow] + [AuthContext].
///
/// Decouples UI rendering from business logic by providing
/// all necessary labels, flags, and constraints in one place.
class AuthUIModel {
  final String title;

  final String Function(bool newUser)? headerTitleBuilder;
  final String Function(bool newUser)? emailButtonTextBuilder;

  final String googleButtonText;
  final String emailButtonText;
  final String guestButtonText;

  final bool showNewUserToggle;
  final bool showForgotPassword;
  final bool showGuest;

  final Set<AuthProviderType> visibleProviders;

  final bool emailReadOnly;

  final String? prefilledEmail;

  const AuthUIModel({
    required this.title,
    required this.visibleProviders,
    this.headerTitleBuilder,
    this.emailButtonTextBuilder,
    this.googleButtonText = "Continue with Google",
    this.emailButtonText = "Login",
    this.guestButtonText = "Continue as Guest",
    this.showNewUserToggle = false,
    this.showForgotPassword = false,
    this.showGuest = false,
    this.emailReadOnly = false,
    this.prefilledEmail,
  });

  /// UI config for standard login/signup flow.
  static AuthUIModel _login(AuthContext ctx) {
    return AuthUIModel(
      title: "Continue",

      headerTitleBuilder: (newUser) => newUser ? "Get Started" : "Continue",

      emailButtonTextBuilder: (newUser) => newUser ? "Create Account" : "Login",

      showNewUserToggle: true,
      showForgotPassword: true,
      showGuest: true,

      visibleProviders: {AuthProviderType.email},
    );
  }

  /// UI config for re-authentication using already linked providers.
  static AuthUIModel _reauth(AuthContext ctx) {
    return AuthUIModel(
      title: "Confirm it's you",

      emailButtonText: "Confirm",

      visibleProviders: ctx.connectedProviders,

      prefilledEmail: ctx.email,

      emailReadOnly: true,
    );
  }

  /// UI config for linking additional providers to an existing account.
  static AuthUIModel _upgrade(AuthContext ctx) {
    final available = AuthProviderType.values.toSet().difference(
      ctx.connectedProviders,
    );

    return AuthUIModel(
      title: "Link Your Account",

      emailButtonText: "Link Account",

      visibleProviders: available,
    );
  }
}

/// Factory that maps [AuthFlow] to its corresponding [AuthUIModel].
class AuthUIFactory {
  static AuthUIModel build(AuthFlow flow, AuthContext ctx) {
    return switch (flow) {
      LoginFlow() => AuthUIModel._login(ctx),
      ReAuthFlow() => AuthUIModel._reauth(ctx),
      UpgradeFlow() => AuthUIModel._upgrade(ctx),
    };
  }
}

enum AuthProviderType { email }

enum ReAuthCause { delete, changePassword, changeEmail }

enum AuthFlowType { login, upgrade, reauth }

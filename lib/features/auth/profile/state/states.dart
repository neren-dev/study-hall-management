import 'package:firebase_auth/firebase_auth.dart';
import 'package:study_hall_management/features/auth/login/state/auth_config.dart';

class ProfileState {
  final User user;
  final bool isAnonymous;
  final Set<AuthProviderType> providers;

  final String? email;

  final String? displayName;
  final DateTime? accountCreatedAt;

  final bool isEmailVerified;

  final VerifyEmailBtnState verifyEmailBtnState;

  const ProfileState({
    required this.user,
    required this.isAnonymous,
    required this.providers,
    required this.email,
    required this.displayName,
    required this.accountCreatedAt,
    required this.isEmailVerified,
    required this.verifyEmailBtnState,
  });
  bool get allowLinking =>
      !(providers.containsAll(AuthProviderType.values.toSet()));
  bool get allowUnlinking => providers.length > 1;
  bool get hasEmail => providers.contains(AuthProviderType.email);
  ProfileState copyWith({
    User? user,
    bool? isAnonymous,
    Set<AuthProviderType>? providers,

    String? email,
    String? googleEmail,
    String? phoneNumber,
    String? displayName,
    DateTime? accountCreatedAt,
    bool? isEmailVerified,
    VerifyEmailBtnState? verifyEmailBtnState,
  }) {
    return ProfileState(
      user: user ?? this.user,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      providers: providers ?? this.providers,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      accountCreatedAt: accountCreatedAt ?? this.accountCreatedAt,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      verifyEmailBtnState: verifyEmailBtnState ?? this.verifyEmailBtnState,
    );
  }
}

enum VerifyEmailBtnState { idle, loading }

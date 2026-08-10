import 'package:firebase_auth/firebase_auth.dart';
import 'package:study_hall_management/features/auth/login/state/auth_config.dart';

/// Maps between Firebase provider identifiers and domain-level [AuthProviderType].
///
/// Ensures a clear separation between external (Firebase) representations
/// and internal application models.
class AuthProviderMapper {
  /// Converts a set of Firebase provider IDs into [AuthProviderType] values.
  ///
  /// Throws an [UnsupportedError] if an unknown provider ID is encountered.
  static Set<AuthProviderType> fromFirebase(Set<String> providers) {
    final map = {EmailAuthProvider.PROVIDER_ID: AuthProviderType.email};
    return providers.map((p) {
      final type = map[p];
      if (type == null) {
        throw UnsupportedError('Unknown provider: $p');
      }
      return type;
    }).toSet();
  }

  /// Converts an [AuthProviderType] into its corresponding Firebase provider ID.
  static String toFirebase(AuthProviderType type) {
    switch (type) {
      case AuthProviderType.email:
        return EmailAuthProvider.PROVIDER_ID;
    }
  }

  /// Returns a user-friendly display name for the given [AuthProviderType].
  ///
  /// Intended for UI representation only.
  static String toName(AuthProviderType type) {
    return switch (type) {
      AuthProviderType.email => 'Email',
    };
  }
}

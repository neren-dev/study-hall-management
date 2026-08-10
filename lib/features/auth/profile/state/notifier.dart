import 'dart:async';
import 'dart:developer' as developer;

import 'package:study_hall_management/core/navigation/app_routes.dart';
import 'package:study_hall_management/features/auth/data/auth_provider_mapper.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure_type_mapper.dart';
import 'package:study_hall_management/features/shared/logic/services/network_service.dart';
import 'package:study_hall_management/features/shared/logic/state/effects/app_effects.dart';
import 'package:study_hall_management/features/shared/logic/state/effects/app_effects_notifier.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/auth/domain/user_abstract_repo.dart';
import 'package:study_hall_management/features/auth/data/user_auth_provider.dart';
import 'package:study_hall_management/features/auth/data/firebase_user_repo.dart';
import 'package:study_hall_management/features/auth/login/state/auth_config.dart';
import 'package:study_hall_management/features/auth/profile/state/effects.dart';
import 'package:study_hall_management/features/auth/profile/state/states.dart';

/// Screen-scoped effects (dialogs, overlays).
/// Navigation/snackbars go through globalEffectProvider.
final profileEffectProvider =
    NotifierProvider<ProfileEffectNotifier, ProfileEffect?>(
      ProfileEffectNotifier.new,
    );

class ProfileEffectNotifier extends Notifier<ProfileEffect?> {
  @override
  ProfileEffect? build() => null;

  void _emit(ProfileEffect effect) {
    state = effect;
  }

  void clear() {
    state = null;
  }
}

/// Loads and exposes current user profile data.
/// Auto-disposed when screen is removed to refresh on re-entry.
final profileProvider =
    AsyncNotifierProvider.autoDispose<ProfileNotifier, ProfileState>(
      ProfileNotifier.new,
    );

class ProfileNotifier extends AsyncNotifier<ProfileState> {
  late UserAbstractRepo _userRepo;
  late Future<void> Function() _checkNetwork;
  late ProfileEffectNotifier _effectsNotifier;
  late GlobalEffectNotifier _globalEffectNotifier;

  /// Fetches latest user from auth provider and maps it into ProfileState.
  /// Throws if no user is signed in.
  @override
  Future<ProfileState> build() async {
    final user = await ref.watch(userAuthProvider.future);
    _userRepo = ref.read(userRepoProvider);
    _checkNetwork = ref.read(networkCheckProvider);
    _effectsNotifier = ref.read(profileEffectProvider.notifier);
    _globalEffectNotifier = ref.read(globalEffectProvider.notifier);

    if (user == null) {
      throw AuthFailure(AuthFailureType.userCurrentlyNotSignedIn);
    }

    final isAnonymous = user.isAnonymous;

    final displayName = user.displayName;

    final accountCreatedAt = user.metadata.creationTime;

    final providers = AuthProviderMapper.fromFirebase(
      user.providerData.map((e) => e.providerId).toSet(),
    );

    final isEmailVerified = user.emailVerified;

    // final hasGoogle = providers.contains(AuthProviderType.google);

    /// Extract email specifically from email/password provider.
    final String? email = user.providerData
        .where((e) => e.providerId == EmailAuthProvider.PROVIDER_ID)
        .firstOrNull
        ?.email;

    return ProfileState(
      user: user,
      isAnonymous: isAnonymous,
      providers: providers,
      email: email,
      displayName: displayName,
      accountCreatedAt: accountCreatedAt,
      isEmailVerified: isEmailVerified,
      verifyEmailBtnState: VerifyEmailBtnState.idle,
    );
  }

  /// Prevents repeated re-auth loops for sensitive operations.
  bool _didRecoverOnce = false;

  Future<bool> onVerifyEmailPressed() async {
    final s = state.value;
    if (s == null) return false;

    return await _wrapActionWithTryCatch(
      finallyAction: () {
        if (!ref.mounted) return;
        state = AsyncData(
          s.copyWith(verifyEmailBtnState: VerifyEmailBtnState.idle),
        );
      },

      () async {
        if (!ref.mounted) return;

        state = AsyncData(
          s.copyWith(verifyEmailBtnState: VerifyEmailBtnState.loading),
        );

        /// Uses current state user; reload() ensures latest verification status.
        final user = s.user;
        await user.reload();

        if (!ref.mounted) return;
        final refreshedUser = _userRepo.getCurrentUserAsUserThrowIfNull();
        state = AsyncData(
          s.copyWith(verifyEmailBtnState: VerifyEmailBtnState.idle),
        );
        if (refreshedUser.emailVerified) {
          _globalEffectNotifier.emit(
            const ShowSuccessSnackbar(
              'Looks like your email is already verified.',
            ),
          );
        } else {
          final email = s.email;
          if (email == null || email.isEmpty) {
            throw AuthFailure(AuthFailureType.unknown);
          }

          /// Navigate to email verification flow if not yet verified.
          _globalEffectNotifier.emit(
            PushRoute(route: AppRoutes.verifyEmail(email)),
          );
        }
      },
    );
  }

  Future<bool> changeUserName(String newName) async {
    return await _wrapActionWithTryCatch(() async {
      await _userRepo.updateDisplayName(newName);
    });
  }

  Future<bool> changeEmail(String newEmail) async {
    return await _wrapActionWithTryCatch(() async {
      await _userRepo.verifyBeforeUpdateEmail(newEmail);
      await Future(() {});
      _globalEffectNotifier.emit(
        const ShowInfoSnackbar(
          'Verification link has been sent to your email.\nPlease open that link to verify, then restart the app.',
        ),
      );
    });
  }

  Future<bool> changePassword(String newPassword) async {
    return await _wrapActionWithTryCatch(() async {
      await _userRepo.updatePassword(newPassword);
      _globalEffectNotifier.emitMany([
        const ShowSuccessSnackbar("Password successfully reset."),
      ]);
    });
  }

  Future<bool> unlinkProvider(AuthProviderType providerType) async {
    return await _wrapActionWithTryCatch(() async {
      final providerStr = AuthProviderMapper.toFirebase(providerType);
      final String providerName = AuthProviderMapper.toName(providerType);
      await _userRepo.unlink(providerStr);
      _globalEffectNotifier.emit(
        ShowSuccessSnackbar("$providerName successfully unlinked."),
      );
    });
  }

  Future<bool> signOut() async {
    return await _wrapActionWithTryCatch(() async {
      await _userRepo.signOutUser();
    });
  }

  Future<bool> deleteAccount() async {
    return await _wrapActionWithTryCatch(() async {
      await _userRepo.deleteCurrentUserAccount();
    });
  }

  /// Centralized wrapper for profile actions:
  /// - handles errors
  /// - manages loading overlay
  /// - supports re-auth flows
  Future<bool> _wrapActionWithTryCatch(
    Future<void> Function() action, {
    VoidCallback? finallyAction,
  }) async {
    try {
      _didRecoverOnce = false;
      await _checkNetwork();
      if (!ref.mounted) return false;
      await action();
      return true;
    } on AuthFailure catch (error, st) {
      _log('$error\n$st');
      if (!ref.mounted) return false;
      await _handleAuthFailure(error);
      return false;
    } catch (error, st) {
      _log('$error\n$st');
      _globalEffectNotifier.emit(
        ShowErrorSnackbar(
          message: authFailureTypeMapper(AuthFailureType.unknown),
        ),
      );
      return false;
    } finally {
      if (finallyAction != null) {
        finallyAction();
      }
    }
  }

  /// Maps profile-related auth failures into UI effects and recovery flows.
  Future<void> _handleAuthFailure(AuthFailure error) async {
    final s = state.value;
    if (s == null) return;

    /// Prevents infinite re-auth retry loops.
    if (_didRecoverOnce &&
        {AuthFailureType.requiresRecentLogin}.contains(error.type)) {
      // _globalEffectNotifier.emit(GoToProfileReset());
      return;
    }

    /// Use mapped errorType for consistency with profile context.
    final AuthFailureType errorType = filterProfileFailure(error.type);

    switch (errorType) {
      case AuthFailureType.userDisabled:
        return _globalEffectNotifier.emit(UserDisabled());

      /// Triggers re-auth flow for sensitive operations (password, delete, etc).
      case AuthFailureType.requiresRecentLogin:

        /// Provides necessary context for re-auth UI (available providers + email).
        final authCtx = AuthContext(
          email: s.email,
          connectedProviders: s.providers,
        );
        if (authCtx.emailEmptyWhenEmailConnected == true) {
          _globalEffectNotifier.emit(
            ShowErrorSnackbar(
              message: authFailureTypeMapper(AuthFailureType.unknown),
            ),
          );
          return;
        }

        _effectsNotifier._emit(
          ShowAccountReauthBottomSheet(authContext: authCtx),
        );
        return;

      case AuthFailureType.network:
        _globalEffectNotifier.emit(const ShowInternetErrorSnackbar());
        return;

      default:
        _globalEffectNotifier.emit(
          ShowErrorSnackbar(message: authFailureTypeMapper(error.type)),
        );
        return;
    }
  }
}

void _log(String message) {
  if (kDebugMode) {
    developer.log(message, name: 'ProfileScreen');
  }
}

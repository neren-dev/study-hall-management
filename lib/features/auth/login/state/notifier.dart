import 'dart:async';
import 'dart:developer' as developer;

import 'package:study_hall_management/core/navigation/app_routes.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/auth/domain/user_abstract_repo.dart';
import 'package:study_hall_management/features/auth/data/firebase_user_repo.dart';
import 'package:study_hall_management/features/shared/logic/state/effects/app_effects.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure_type_mapper.dart';
import 'package:study_hall_management/features/shared/logic/state/effects/app_effects_notifier.dart';
import 'package:study_hall_management/features/shared/logic/services/network_service.dart';
import 'package:study_hall_management/features/auth/login/state/auth_config.dart';
import 'package:study_hall_management/features/auth/login/ui/card.dart';
import 'package:study_hall_management/features/auth/login/state/controller.dart';
import 'package:study_hall_management/features/auth/login/state/effects.dart';
import 'package:study_hall_management/features/auth/login/state/states.dart';

/*
if controller dont give any error, the i can simply do simple navigation
if controller give any error or exception, 
that goes to the _handleAuthFailue,
which might open up more dialogs, 
so i need to maintain their isBusy status
but what about the previous main screen or bottom sheets who were initially doing the work which caused the error,
ill make them not busy again coz they arent really doing any action in that moment, just letting something happen on upper dialogs 

*/

/// Per-auth-flow state (family) + autoDispose to reset when screen is removed.
final loginProvider = NotifierProvider.autoDispose
    .family<LoginNotifier, LoginState, AuthFlow>(LoginNotifier.new);

/// Local (screen-scoped) effects like dialogs/overlays.
/// Use globalEffectProvider for app-wide effects (navigation, snackbars).
final loginEffectsProvider = NotifierProvider.autoDispose(
  LoginEffectNotifier.new,
);

class LoginEffectNotifier extends Notifier<LoginEffect?> {
  @override
  LoginEffect? build() => null;

  void _emit(LoginEffect effect) {
    state = effect;
  }

  void clear() {
    state = null;
  }
}

class LoginNotifier extends Notifier<LoginState> {
  final AuthFlow authFlow;
  late UserAbstractRepo _userRepo;
  late Future<void> Function() _checkNetwork;
  late LoginController _controller;
  late LoginEffectNotifier _effectsNotifier;
  late GlobalEffectNotifier _globalEffectNotifier;

  LoginNotifier(this.authFlow);

  /// Prevents multiple concurrent auth actions (double taps, race conditions).
  bool _actionInProgress = false;

  /// Initializes dependencies from providers.
  /// Runs again if this notifier is recreated (autoDispose).
  @override
  LoginState build() {
    _userRepo = ref.read(userRepoProvider);
    _checkNetwork = ref.read(networkCheckProvider);
    _controller = ref.read(loginControllerProvider);
    _effectsNotifier = ref.read(loginEffectsProvider.notifier);
    _globalEffectNotifier = ref.read(globalEffectProvider.notifier);

    // this gives error of using ref inside dispose, so just rely on auto dispose
    // ref.onDispose(() => _effectsNotifier.clear());
    return LoginState.initial();
  }

  void _commonEffect() {
    return switch (authFlow) {
      LoginFlow() => _globalEffectNotifier.emit(
        PushReplaceRoute(route: AppRoutes.profile()),
      ),
      UpgradeFlow() => _globalEffectNotifier.emit(PopRoute()),
      ReAuthFlow() => _globalEffectNotifier.emit(PopRoute()),
    };
  }

  Future<void> onEmailPressed({
    required String email,
    required String password,
  }) async {
    return await _runExclusive(
      button: LoginScreenButtons.login,
      action: () async {
        final effects = await _controller.onEmailPressed(
          authFlow: authFlow,
          email: email,
          password: password,
          newUser: state.newUser,
        );
        _globalEffectNotifier.emitMany(effects);
        _commonEffect();
      },
    );
  }

  // the button calling this method won't even exist for anything other than login, so no need of adding a switch case here
  Future<void> onGuestConfirmed() {
    return _runExclusive(
      button: LoginScreenButtons.guest,
      action: () async {
        await _userRepo.anonymousSignInUser();
        _globalEffectNotifier.emitMany([
          PushReplaceRoute(route: AppRoutes.profile()),
          const ShowSuccessSnackbar('Successfully signed in as guest.'),
        ]);
      },
    );
  }

  void toggleNewUser() {
    if (!ref.mounted) return;
    state = state.copyWith(newUser: !state.newUser);
  }

  void setAttemptedWhenInvalidToTrue() {
    if (!ref.mounted) return;
    if (!state.attemptedWhenInvalid) {
      state = state.copyWith(attemptedWhenInvalid: true);
    }
  }

  /// Ensures only one auth action runs at a time,
  /// handles loading state, error handling, and cleanup in one place.
  Future<void> _runExclusive({
    required LoginScreenButtons button,
    required Future<void> Function() action,
  }) async {
    if (_actionInProgress || !ref.mounted) return;

    _actionInProgress = true;
    state = state.copyWith(activeButton: button, didRecoverOnce: false);

    try {
      /// Early network validation before hitting auth APIs.
      await _checkNetwork();
      if (!ref.mounted) return;
      await action();
    } on AuthFailure catch (e, st) {
      _log('$e\n$st');
      if (!ref.mounted) return;

      /// this will allow the parent routes (having [LoginCard]) to close
      state = state.copyWith(activeButton: LoginScreenButtons.none);
      await _handleAuthFailure(e);
    } catch (e, st) {
      _log('$e\n$st');
      _globalEffectNotifier.emit(
        const ShowErrorSnackbar(message: 'Something went wrong'),
      );
    } finally {
      /// Always reset UI state and close loading, even on failure.
      _actionInProgress = false;
      if (ref.mounted) {
        state = state.copyWith(activeButton: LoginScreenButtons.none);
      }
      // _effectsNotifier._emit(CloseLoadingOverlay());
    }
  }

  /// Maps domain-level auth failures into UI effects and recovery flows.
  Future<void> _handleAuthFailure(AuthFailure error) async {
    final s = state;

    /// Prevents infinite recovery loops (e.g., credential conflicts retrying repeatedly).
    if (s.didRecoverOnce &&
        {AuthFailureType.credentialAlreadyInUse}.contains(error.type)) {
      _globalEffectNotifier.emitMany([
        const ShowErrorSnackbar(message: "Please try again."),
        GoToHomeReset(),
      ]);
      return;
    }

    /// Adjusts error type based on current auth flow context.
    final AuthFailureType errorType = filterAuthFailure(error.type, authFlow);

    switch (errorType) {
      case AuthFailureType.network:
        _globalEffectNotifier.emit(const ShowInternetErrorSnackbar());
        return;

      case AuthFailureType.userDisabled:
        switch (authFlow) {
          case LoginFlow():
            return _globalEffectNotifier.emit(
              ShowErrorSnackbar(message: authFailureTypeMapper(errorType)),
            );

          case UpgradeFlow():
          case ReAuthFlow():
            return _globalEffectNotifier.emit(UserDisabled());
        }

      // this will occur when user email does not exists in firebase already
      // ask user to create account instead, on confirmation, try to create an account with given values & change the newUser bool to true
      // **OR**
      // this occurs in reAuth if account becomes suddenly invalid (could happen by account deleted from other sources or other reasons)
      // show dialog to sign out instead with the msg of user invalid , & tell user to try to save any data by itself
      case AuthFailureType.userNotFound:
        //  Due to email enumeration protection this exception will never occur incase of sign in with email&password
        return await _handleUserNotFoundFailure(authFlow: authFlow);

      case AuthFailureType.userCancelled:
        // just return, no need to warn, it's an user explicit action during google auth
        return;

      case AuthFailureType.providerAlreadyLinked:
        _globalEffectNotifier.emitMany([
          PopRoute(),
          const ShowSuccessSnackbar("Looks like provider is already linked."),
        ]);
        return;

      case AuthFailureType.credentialAlreadyInUse:
        return await _handleCredAlreadyInUseFailure(error: error);

      default:
        _globalEffectNotifier.emit(
          ShowErrorSnackbar(message: authFailureTypeMapper(errorType)),
        );
        return;
    }
  }

  /// Handles "user not found":
  /// - Login → invalidCredentials exception
  /// - ReAuth → force sign-out and re-login
  /// - Upgrade → treated as unexpected
  Future<void> _handleUserNotFoundFailure({required AuthFlow authFlow}) async {
    switch (authFlow) {
      case LoginFlow():
      case UpgradeFlow():
        // The 'user-not-found' exception will not trigger for email & password sign in due to email enumeration protection
        // but incase it does, map it to invalidCredentials failure for safety
        _globalEffectNotifier.emit(
          ShowErrorSnackbar(
            message: authFailureTypeMapper(AuthFailureType.invalidCredentials),
          ),
        );
        return;

      case ReAuthFlow():
        _globalEffectNotifier.emitMany([
          GoToHomeReset(),
          ShowErrorSnackbar(
            message: authFailureTypeMapper(AuthFailureType.userNotFound),
          ),
        ]);
        return;
    }
  }

  /// Resolves credential conflicts by allowing user to switch accounts.
  Future<void> _handleCredAlreadyInUseFailure({
    required AuthFailure error,
  }) async {
    if (!ref.mounted) return;
    state = state.copyWith(didRecoverOnce: true);
    final cred = error.authFailureData?.credential;
    if (cred == null) {
      return;
    }
    final isAnon = _userRepo.getCurrentUserAsUserThrowIfNull().isAnonymous;
    _effectsNotifier._emit(
      CredentialConflict(
        isAnonymous: isAnon,
        signIn: () async {
          try {
            final userCreds = await _userRepo.signInWithCreds(cred);
            final email = userCreds.user?.providerData
                .where((e) => e.providerId == cred.providerId)
                .firstOrNull
                ?.email;

            /// this will pop the cred conflict sign in dialog,
            /// and then the methods in that confierm action dialog will pop the route which caused to this auth exception
            _globalEffectNotifier.emitMany([
              PopRoute(),
              ShowSuccessSnackbar(
                email == null
                    ? 'Successfully signed in.'
                    : 'Successfully signed in as $email.',
              ),
            ]);
            return true;
          } on AuthFailure catch (e, st) {
            _log('$e\n$st');
            _globalEffectNotifier.emit(
              ShowErrorSnackbar(message: authFailureTypeMapper(e.type)),
            );
            return false;
          } catch (e, st) {
            _log('$e\n$st');
            _globalEffectNotifier.emit(
              const ShowErrorSnackbar(message: 'Something went wrong'),
            );
            return false;
          }
        },
      ),
    );
  }
}

void _log(String message) {
  if (kDebugMode) {
    developer.log(message, name: 'LoginNotifier');
  }
}

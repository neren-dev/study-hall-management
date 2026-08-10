import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/auth/domain/user_abstract_repo.dart';
import 'package:study_hall_management/features/auth/data/user_auth_provider.dart';
import 'package:study_hall_management/features/auth/data/firebase_user_repo.dart';
import 'package:study_hall_management/features/shared/logic/state/effects/app_effects.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure_type_mapper.dart';
import 'package:study_hall_management/features/shared/logic/state/effects/app_effects_notifier.dart';
import 'package:study_hall_management/features/shared/logic/services/network_service.dart';
import 'package:study_hall_management/features/auth/verify_email/verify_email_screen.dart';
import 'package:study_hall_management/features/auth/verify_email/state/states.dart';

/// Handles verify-email flow state.
/// autoDispose: screen-scoped, cleans up timer + state when user leaves screen.
final verifyEmailProvider =
    NotifierProvider.autoDispose<VerifyEmailNotifier, VerifyEmailState>(
      VerifyEmailNotifier.new,
    );

/// Lazy-initialized dependencies from providers (set in build()).
/// Avoids repeated ref.read calls inside methods.
class VerifyEmailNotifier extends Notifier<VerifyEmailState> {
  Timer? _timer;
  late UserAbstractRepo _userRepo;
  late Future<void> Function() _checkNetwork;
  late GlobalEffectNotifier _globalEffectNotifier;
  // late VerifyEmailEffectNotifier _effectsNotifier;

  /// Initializes dependencies and registers dispose cleanup.
  @override
  VerifyEmailState build() {
    _userRepo = ref.read(userRepoProvider);
    _checkNetwork = ref.read(networkCheckProvider);
    _globalEffectNotifier = ref.read(globalEffectProvider.notifier);

    /// Ensures countdown timer is cancelled when provider is disposed.
    ref.onDispose(() => _timer?.cancel());
    return const VerifyEmailState();
  }

  Future<void> onSendEmailPressed() async {
    await _runExclusive(
      action: () async {
        final user = _userRepo.getCurrentUserAsUserThrowIfNull();
        await user.reload();
        if (user.emailVerified) {
          throw AuthFailure(AuthFailureType.emailAlreadyVerified);
        }
        await _userRepo.sendEmailVerification();
        state = state.copyWith(verificationEmailSentOnce: true);
        _globalEffectNotifier.emit(
          const ShowInfoSnackbar("Verification email sent."),
        );
        _startTimer();
      },
      button: VerifyEmailScreenButtons.sendEmail,
    );
  }

  Future<void> onIVerifiedPressed() async {
    await _runExclusive(
      action: () async {
        await _userRepo.getCurrentUserAsUserThrowIfNull().reload();
        final user = _userRepo.getCurrentUserAsUserThrowIfNull();

        if (!user.emailVerified) {
          throw AuthFailure(AuthFailureType.emailNotVerified);
        } else {
          if (!ref.mounted) return;
          ref.invalidate(userAuthProvider);
          _globalEffectNotifier.emitMany([
            PopRoute(),
            const ShowSuccessSnackbar('Email Successfully Verified.'),
          ]);
        }
      },
      button: VerifyEmailScreenButtons.checkVerified,
    );
  }

  /// Ensures only one action runs at a time (per screen).
  /// - Locks UI via activeButton
  /// - Performs network check
  /// - Handles AuthFailure + unknown errors centrally
  /// - Always releases lock in finally
  Future<void> _runExclusive({
    required VerifyEmailScreenButtons button,
    required Future<void> Function() action,
  }) async {
    /// Prevents concurrent actions (button spam / retry overlap).
    if (state.isBusy) return;
    state = state.copyWith(activeButton: button);
    try {
      await _checkNetwork();
      await action();
    } on AuthFailure catch (e, st) {
      _log('$e\n$st');
      await _handleAuthFailure(e);
    } catch (e, st) {
      _log('$e\n$st');
      _globalEffectNotifier.emit(
        ShowErrorSnackbar(
          message: authFailureTypeMapper(AuthFailureType.unknown),
        ),
      );
    } finally {
      if (ref.mounted) {
        state = state.copyWith(activeButton: VerifyEmailScreenButtons.none);
      }
    }
  }

  /// Maps domain failures to UI reactions (snackbar, dialog, navigation).
  /// Some cases require user interaction (via Completer).
  Future<void> _handleAuthFailure(AuthFailure error) async {
    final AuthFailureType errorType = filterVerifyEmailFailure(error.type);

    switch (errorType) {
      case AuthFailureType.network:
        // show a special hyper snackbar for this case, with an icon and a little animation
        return _globalEffectNotifier.emit(const ShowInternetErrorSnackbar());

      case AuthFailureType.userDisabled:
        return _globalEffectNotifier.emit(UserDisabled());

      case AuthFailureType.emailAlreadyVerified:
        _globalEffectNotifier.emitMany([
          PopRoute(),
          const ShowInfoSnackbar('Email already verified.'),
        ]);
        return;

      default:
        _globalEffectNotifier.emit(
          ShowErrorSnackbar(message: authFailureTypeMapper(errorType)),
        );
        return;
    }
  }

  /// Starts resend cooldown timer (30s).
  /// Updates state every second for UI countdown.
  /// Cancels previous timer if re-triggered.
  void _startTimer() {
    const total = 30;

    _timer?.cancel();

    state = state.copyWith(resendTimeRemaining: total);

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      final current = state.resendTimeRemaining;

      if (current <= 1) {
        t.cancel();
        state = state.copyWith(resendTimeRemaining: 0);
      } else {
        state = state.copyWith(resendTimeRemaining: current - 1);
      }
    });
  }
}

/// Debug-only logging to avoid noise in release builds.
void _log(String message) {
  if (kDebugMode) {
    developer.log(message, name: 'VerifyEmailNotifier');
  }
}

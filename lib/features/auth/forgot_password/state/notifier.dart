import 'dart:async';
import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/features/auth/domain/user_abstract_repo.dart';
import 'package:study_hall_management/features/auth/data/firebase_user_repo.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure_type_mapper.dart';
import 'package:study_hall_management/features/shared/logic/services/network_service.dart';
import 'package:study_hall_management/features/auth/forgot_password/ui/card.dart';
import 'package:study_hall_management/features/auth/forgot_password/state/states.dart';

final forgotPasswordProvider =
    NotifierProvider.autoDispose<ForgotPasswordNotifier, ForgotPasswordState>(
      ForgotPasswordNotifier.new,
    );

class ForgotPasswordNotifier extends Notifier<ForgotPasswordState> {
  late UserAbstractRepo _userRepo;
  late Future<void> Function() _checkNetwork;
  Timer? _timer;

  @override
  ForgotPasswordState build() {
    _userRepo = ref.read(userRepoProvider);
    _checkNetwork = ref.read(networkCheckProvider);

    ref.onDispose(() => _timer?.cancel());

    return const ForgotPasswordState();
  }

  Future<void> sendResetEmail(String email) async {
    if (state.isBusy) return;

    state = state.copyWith(buttonState: ForgotPasswordButtonStates.loading);

    try {
      await _checkNetwork();

      await _userRepo.sendEmailToResetPassword(email: email);

      showInfoSnackbar(
        message:
            "Reset email sent. Leave the screen once you have changed the password",
      );

      state = state.copyWith(emailSentOnce: true);

      _startTimer();
    } on AuthFailure catch (error, st) {
      _log('$error\n$st');
      state = state.copyWith(buttonState: ForgotPasswordButtonStates.idle);
      _handleFailure(error);
    } catch (error, st) {
      _log('$error\n$st');
      state = state.copyWith(buttonState: ForgotPasswordButtonStates.idle);
      _handleFailure(const AuthFailure(AuthFailureType.unknown));
    }
  }

  void _handleFailure(AuthFailure e) {
    final type = filterForgotPasswordFailure(e.type);
    switch (type) {
      case AuthFailureType.network:
        showInternetErrorSnackbar();
        return;
      default:
        showErrorSnackbar(error: authFailureTypeMapper(type));
        return;
    }
  }

  void _startTimer() {
    const total = 30;

    _timer?.cancel();

    state = state.copyWith(
      resendTimeRemaining: total,
      buttonState: ForgotPasswordButtonStates.underResendDelay,
    );

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      final current = state.resendTimeRemaining;

      if (current <= 1) {
        t.cancel();
        state = state.copyWith(
          resendTimeRemaining: 0,
          buttonState: ForgotPasswordButtonStates.idle,
        );
      } else {
        state = state.copyWith(resendTimeRemaining: current - 1);
      }
    });
  }
}

void _log(String message) {
  if (kDebugMode) {
    developer.log(message, name: 'ForgotPasswordNotifier');
  }
}

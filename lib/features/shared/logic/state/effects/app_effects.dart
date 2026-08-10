import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/app/providers/app_shell_reset_provider.dart';
import 'package:study_hall_management/app/providers/selected_index_provider.dart';
import 'package:study_hall_management/app/widgets/app_drawer.dart';
import 'package:study_hall_management/core/navigation/app_navigator.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure_type_mapper.dart';
import 'package:flutter/widgets.dart';
import 'package:study_hall_management/features/shared/logic/state/effects/app_effects_notifier.dart';

sealed class AppEffect {
  const AppEffect();
}

//  Snackbars
class ShowErrorSnackbar extends AppEffect {
  final String message;
  const ShowErrorSnackbar({this.message = 'Some error occurred.'});
}

class ShowInternetErrorSnackbar extends AppEffect {
  final String message;
  const ShowInternetErrorSnackbar({this.message = "No internet connection"});
}

class ShowSuccessSnackbar extends AppEffect {
  final String message;
  final bool clearAll;
  const ShowSuccessSnackbar(this.message, {this.clearAll = true});
}

class ShowInfoSnackbar extends AppEffect {
  final String message;
  final bool clearAll;
  const ShowInfoSnackbar(this.message, {this.clearAll = true});
}

//  Navigation

class GoToHomeReset extends AppEffect {}

class PushReplaceRoute extends AppEffect {
  final Route route;
  const PushReplaceRoute({required this.route});
}

class PushRoute extends AppEffect {
  final Route route;
  const PushRoute({required this.route});
}

class PopRoute extends AppEffect {}

/// used for user disabled exception when doing upgrade or reauth of account, it resets nav to home screen and shows an error snackbar
/// login just needs to show the error snackbar since there wasnt any active account logged in that time
class UserDisabled extends AppEffect {}

Future<void> handleAppEffect(AppEffect effect, WidgetRef ref) async {
  final nav = rootNavigatorKey.currentState;
  assert(nav != null, 'rootNavigatorKey is not attached to MaterialApp.');
  if (nav == null) return;

  switch (effect) {
    case ShowErrorSnackbar(:final message):
      showErrorSnackbar(error: message);
      return;

    case ShowInternetErrorSnackbar(:final message):
      showInternetErrorSnackbar(message: message);
      return;

    case ShowSuccessSnackbar(:final message, :final clearAll):
      showSuccessSnackbar(message: message, clearAll: clearAll);
      return;

    case ShowInfoSnackbar(:final message, :final clearAll):
      showInfoSnackbar(message: message, clearAll: clearAll);
      return;

    case GoToHomeReset():
      nav.popUntil((route) => route.isFirst);
      ref.read(selectedScreenProvider.notifier).changeScreen(Screen.home);
      ref.read(appShellResetProvider.notifier).reset();
      return;

    case PushReplaceRoute(:final route):
      await nav.pushReplacement(route);
      return;

    case PushRoute(:final route):
      await nav.push(route);
      return;

    case PopRoute():
      nav.pop();
      return;

    case UserDisabled():
      await ref.read(globalEffectProvider.notifier).emitMany([
        GoToHomeReset(),
        ShowErrorSnackbar(
          message: authFailureTypeMapper(AuthFailureType.userDisabled),
        ),
      ]);
  }
}

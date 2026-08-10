import 'package:study_hall_management/features/shared/logic/state/effects/app_effects_notifier.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/overlays/show_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure.dart';
import 'package:study_hall_management/features/auth/login/state/auth_config.dart';
import 'package:study_hall_management/features/auth/login/ui/card.dart';
import 'package:study_hall_management/features/auth/profile/state/effects.dart';
import 'package:study_hall_management/features/auth/profile/state/notifier.dart';
import 'package:study_hall_management/features/auth/profile/state/states.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading_widget.dart';
import 'package:study_hall_management/features/auth/profile/widgets/profile_menu.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/profile_item_card.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() {
    return _ProfileScreenState();
  }
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    ref.listen<ProfileEffect?>(profileEffectProvider, _effectsListenerMethod);
    final AsyncValue<ProfileState> asyncUser = ref.watch(profileProvider);
    final notifier = ref.read(profileProvider.notifier);
    final GlobalEffectNotifier globalEffectNotifier = ref.read(
      globalEffectProvider.notifier,
    );

    const widgetGap = SizedBox(height: 14);

    return asyncUser.when(
      /// Prevents UI flicker when data refreshes by keeping previous data visible
      /// instead of briefly showing loading state again.
      skipLoadingOnReload: true,
      data: (state) {
        final s = state;
        final user = s.user;
        final String? email = s.email;

        Widget bodyWidget() {
          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 500),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,

                    /// Tighter spacing to visually group Email field with its related action (Verify Email).
                    spacing: 4,
                    children: [
                      widgetGap,
                      ProfileItemCard(text: s.displayName, headerText: 'Name'),

                      widgetGap,
                      Badge(
                        isLabelVisible: !user.emailVerified && email != null,
                        smallSize: 14,
                        textColor: Colors.red,
                        alignment: Alignment.topLeft,
                        offset: const Offset(0, -4),
                        label: const Text('Not Verified!'),
                        child: ProfileItemCard(
                          text: email,
                          headerText: 'Email',
                        ),
                      ),

                      if (!user.emailVerified && email != null)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: AsyncScaleButton.outlined(
                            // if more async buttons are added in profile screen,
                            // this will require changes like other screen of activeBtn != ProfileBtns.none
                            // make btn disabled (isBusy == true) only when its loading for now
                            isDisabled:
                                s.verifyEmailBtnState ==
                                VerifyEmailBtnState.loading,
                            isActive:
                                s.verifyEmailBtnState ==
                                VerifyEmailBtnState.loading,
                            onPressed: notifier.onVerifyEmailPressed,
                            label: 'Verify Email',
                          ),
                        ),

                      widgetGap,
                      ProfileItemCard(
                        headerText: "Account Created At",
                        text: s.accountCreatedAt != null
                            ? formatDateAsDDMMMYYYYHHMMa(s.accountCreatedAt!)
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        /// Wraps full content so any nested action can trigger global loading UI.
        return Scaffold(
          appBar: AppBar(
            title: const Text("Profile"),

            /// AppBar is inside `data` to access current state for menu actions.
            /// Can't lift Scaffold above `when` without restructuring state access.
            actions: [
              ProfileMenu(
                notifier: notifier,
                state: state,
                globalEffectNotifier: globalEffectNotifier,
              ),
            ],
          ),
          body: bodyWidget(),
        );
      },
      error: (error, _) {
        if (error is AuthFailure &&
            error.type == AuthFailureType.userCurrentlyNotSignedIn) {
          /// If user is unexpectedly signed out, this screen should not exist.
          /// Returning empty UI avoids flashing an error during transition.
          return Scaffold(
            appBar: AppBar(title: const Text("PROFILE")),
            body: const SizedBox.shrink(),
          );
        }

        return Scaffold(
          appBar: AppBar(title: const Text("PROFILE")),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                error.toString(),
                style: const TextStyle(fontSize: 18, color: Colors.red),
              ),
            ),
          ),
        );
      },
      loading: () {
        return Scaffold(
          appBar: AppBar(title: const Text("Profile")),
          body: const LoadingWidget(),
        );
      },
    );
  }

  Future<void> _effectsListenerMethod(_, ProfileEffect? next) async {
    if (next != null) {
      await _handleEffect(next);
      if (ref.context.mounted) {
        /// Clear effect after handling to prevent duplicate execution on rebuild.
        ref.read(profileEffectProvider.notifier).clear();
      }
    }
  }

  Future<void> _handleEffect(ProfileEffect effect) async {
    switch (effect) {
      case ShowAccountReauthBottomSheet(:final authContext):
        await AppShowBottomSheet.show(
          context: context,
          // TODO
          // routeSettings: const RouteSettings(
          // name: RouterHelpers.reAuthSheetKey,
          // ),
          child: LoginCard(authFlow: ReAuthFlow(), authContext: authContext),
        );
        return;
    }
  }
}

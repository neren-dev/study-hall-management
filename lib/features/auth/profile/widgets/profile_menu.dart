import 'package:study_hall_management/features/shared/logic/state/effects/app_effects_notifier.dart';
import 'package:study_hall_management/core/widgets/dialogs/action_confirm_dialog.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/overlays/show_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:study_hall_management/features/auth/login/state/auth_config.dart';
import 'package:study_hall_management/features/auth/login/ui/card.dart';
import 'package:study_hall_management/features/auth/profile/state/notifier.dart';
import 'package:study_hall_management/features/auth/profile/state/states.dart';
import 'package:study_hall_management/features/auth/profile/widgets/action_dialog.dart';

class ProfileMenu extends StatelessWidget {
  final ProfileState state;
  final ProfileNotifier notifier;
  final GlobalEffectNotifier globalEffectNotifier;
  const ProfileMenu({
    super.key,
    required this.notifier,
    required this.state,
    required this.globalEffectNotifier,
  });

  @override
  Widget build(BuildContext context) {
    final providers = state.providers;
    final isAnonymous = state.user.isAnonymous;
    final email = state.email;
    final displayName = state.displayName;
    final allowLinking = state.allowLinking;
    final allowUnlinking = state.allowUnlinking;
    final hasEmail = state.hasEmail;

    Future<void> upgradeAccount(Set<AuthProviderType> providers) async {
      /// Uses bottom sheet instead of navigation to keep user in context.

      await AppShowBottomSheet.show(
        context: context,
        // routeSettings: null,
        child: LoginCard(
          authFlow: const UpgradeFlow(),
          authContext: AuthContext(connectedProviders: providers),
        ),
      );
    }

    Future<void> changeUserName(
      String? displayName,
      ProfileNotifier notifier,
    ) async {
      await showDialog(
        context: context,
        builder: (_) {
          return ProfileActionDialog(
            prefilledText: displayName ?? "",
            actionType: EditProfileActionType.changeUsername,
            action: notifier.changeUserName,
          );
        },
      );
    }

    Future<void> changePassword(ProfileNotifier notifier) async {
      await showDialog(
        context: context,
        builder: (_) {
          return ProfileActionDialog(
            actionType: EditProfileActionType.changePassword,
            action: notifier.changePassword,
            prefilledText: "",
          );
        },
      );
    }

    Future<void> showChangeEmailDialog(
      String email,
      ProfileNotifier notifier,
    ) async {
      await showDialog(
        context: context,
        builder: (_) {
          return ProfileActionDialog(
            prefilledText: email,
            actionType: EditProfileActionType.changeEmail,
            action: notifier.changeEmail,
          );
        },
      );
    }

    Future<void> changeEmail(String? email, ProfileNotifier notifier) async {
      if (email == null) return;
      final result = await changeEmailConfirmationDialog(context);
      if (!context.mounted || result != true) return;
      await showChangeEmailDialog(email, notifier);
    }

    /// Centralized handler for all menu actions.
    /// Keeps UI declarative and action logic in one place.
    /// All async flows check `context.mounted` before continuing.
    /// Prevents acting on disposed widget after dialogs/awaits.
    Future<void> onSelected(MenuItems value) async {
      switch (value) {
        /// Reuses LoginCard with UpgradeFlow instead of separate UI,
        /// keeping all auth flows consistent and centralized.
        case MenuItems.upgradeAccount:
          await upgradeAccount(providers);
          return;

        case MenuItems.changeUserName:
          await changeUserName(displayName, notifier);
          return;

        case MenuItems.changeEmail:
          await changeEmail(email, notifier);
          return;

        case MenuItems.changePassword:
          await changePassword(notifier);
          return;

        case MenuItems.signOut:
          await AuthActionConfirmDialogHelper.signOut(
            context,
            notifier.signOut,
            isAnonymous,
            globalEffectNotifier,
          );
          return;

        case MenuItems.deleteAccount:
          await AuthActionConfirmDialogHelper.delete(
            context,
            notifier,
            globalEffectNotifier,
          );
          return;

        case MenuItems.unlinkEmail:
          await AuthActionConfirmDialogHelper.unlink(
            context,
            notifier,
            AuthProviderType.email,
          );
          return;
      }
    }

    return MenuAnchor(
      builder: (context, controller, child) {
        return IconButton(
          icon: const Icon(AppIcons.moreVert, fontWeight: FontWeight.w600),
          onPressed: () => controller.open(),
        );
      },
      menuChildren: [
        /// 👤 ACCOUNT HEADER
        const _MenuHeader(title: "Account"),

        MenuItemButton(
          onPressed: () => onSelected(MenuItems.changeUserName),
          leadingIcon: const Icon(AppIcons.person),
          child: const Text("Change Username"),
        ),

        if (hasEmail)
          MenuItemButton(
            onPressed: () => onSelected(MenuItems.changeEmail),
            leadingIcon: const Icon(AppIcons.email),
            child: const Text("Change Email"),
          ),

        if (hasEmail)
          MenuItemButton(
            onPressed: () => onSelected(MenuItems.changePassword),
            leadingIcon: const Icon(AppIcons.password),
            child: const Text("Change Password"),
          ),

        // change username option will always be available, so show divider always
        const Divider(),

        /// 🔗 LINKED ACCOUNTS (SUBMENU)
        if (allowUnlinking)
          SubmenuButton(
            leadingIcon: const Icon(AppIcons.link),
            menuChildren: [
              if (hasEmail)
                MenuItemButton(
                  onPressed: () => onSelected(MenuItems.unlinkEmail),
                  leadingIcon: const Icon(AppIcons.email),
                  child: const Text("Unlink Email"),
                ),
            ],
            child: const Text(
              "Linked Accounts",
              style: TextStyle(color: Colors.blue),
            ),
          ),

        // unlinking option may **NOT** always be available, so **DON'T** show divider always
        if (allowUnlinking) const Divider(),

        /// ⚙️ ACTIONS
        const _MenuHeader(title: "Actions"),

        if (allowLinking)
          MenuItemButton(
            onPressed: () => onSelected(MenuItems.upgradeAccount),
            leadingIcon: const Icon(AppIcons.upgrade),
            child: const Text("Upgrade Account"),
          ),

        MenuItemButton(
          onPressed: () => onSelected(MenuItems.signOut),
          leadingIcon: const Icon(AppIcons.logout),
          child: const Text("Sign Out"),
        ),

        // sign out option will always be available, so show divider always
        const Divider(),

        /// ⚠️ DANGER ZONE
        /// Explicit visual separation for destructive actions.
        const _MenuHeader(title: "Danger", color: Colors.red),

        MenuItemButton(
          onPressed: () => onSelected(MenuItems.deleteAccount),
          leadingIcon: const Icon(AppIcons.delete, color: Colors.red),
          style: ButtonStyle(
            foregroundColor: WidgetStateProperty.all(Colors.red),
          ),
          child: const Text("Delete Account"),
        ),
      ],
    );
  }
}

class _MenuHeader extends StatelessWidget {
  final String title;
  final Color? color;

  const _MenuHeader({required this.title, this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: Text(
        title.toUpperCase(),
        style: theme.textTheme.labelSmall?.copyWith(
          color: color ?? Colors.blue,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

enum MenuItems {
  changeUserName,
  changeEmail,
  changePassword,
  upgradeAccount,
  signOut,
  deleteAccount,
  unlinkEmail,
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/navigation/app_routes.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/features/auth/data/user_auth_provider.dart';
import 'package:study_hall_management/features/settings/widgets/group_title.dart';

class ProfileTile extends ConsumerWidget {
  const ProfileTile({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final user = ref.watch(userAuthProvider);
    final doesUserExist = user.value != null;

    Widget getSubtitle() {
      if (doesUserExist) {
        if (user.value!.isAnonymous) {
          return const Text('Anonymous account.');
        }

        final displayName = user.value!.displayName;
        final email = user.value!.email;
        final isDisplayNameValid = displayName?.isNotEmpty == true;

        return Text.rich(
          TextSpan(
            text: isDisplayNameValid ? '$displayName\n' : null,
            children: [TextSpan(text: email)],
          ),
        );
      } else {
        return const Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Error : User not found.\n',
                style: TextStyle(color: Colors.red),
              ),
              TextSpan(
                text: 'Try to refresh app or login again.',
                style: TextStyle(color: Colors.amber),
              ),
            ],
          ),
        );
      }
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        shape: commonTileBorder(context),
        leading: const Icon(AppIcons.login),
        title: const Text('Profile'),
        subtitle: getSubtitle(),
        onTap: () {
          Navigator.of(context).push(AppRoutes.profile());
        },
      ),
    );
  }
}

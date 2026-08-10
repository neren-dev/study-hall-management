import 'package:flutter/material.dart';
import 'package:study_hall_management/core/navigation/app_routes.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/features/settings/widgets/group_title.dart';

class LoginTile extends StatelessWidget {
  const LoginTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        shape: commonTileBorder(context),
        leading: const Icon(AppIcons.login),
        title: const Text('Login'),
        subtitle: const Text('Enables data sync.'),
        onTap: () {
          Navigator.of(context).push(AppRoutes.login());
        },
      ),
    );
  }
}

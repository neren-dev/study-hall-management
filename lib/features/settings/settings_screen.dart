import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/auth/data/user_auth_provider.dart';
import 'package:study_hall_management/features/settings/widgets/account/login_tile.dart';
import 'package:study_hall_management/features/settings/widgets/account/profile_tile.dart';
import 'package:study_hall_management/features/settings/widgets/change_theme_menu.dart';
import 'package:study_hall_management/features/settings/widgets/cloud_backup/upload_backup_to_cloud_tile.dart';
import 'package:study_hall_management/features/settings/widgets/cloud_backup/download_backup_from_cloud_tile.dart';
import 'package:study_hall_management/features/settings/widgets/offline_backup/export_backup_tile.dart';
import 'package:study_hall_management/features/settings/widgets/group_title.dart';
import 'package:flutter/material.dart';
import 'package:study_hall_management/features/settings/widgets/offline_backup/import_backup_tile.dart';
import 'package:study_hall_management/app/widgets/app_drawer.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    const divider = Divider(height: 12);

    final user = ref.watch(userAuthProvider);

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(title: Text(Screen.settings.title)),
      // Scroll prevents overflow; Center keeps content aligned on larger screens.
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              spacing: 8,
              crossAxisAlignment: .stretch,
              children: [
                // const SettingsItemCard(
                //   text: "App Theme",

                //   /// ThemeMode is loaded asynchronously (e.g., from SharedPreferences),
                //   /// so UI reacts to loading/data/error states.
                //   rightWidget: ChangeThemeMenu(),
                // ),
                const ChangeThemeMenu(),

                divider,

                Card(
                  child: Column(
                    children: [
                      const SettingsGroupTitle(text: 'Account'),
                      user.value == null
                          ? const LoginTile()
                          : const ProfileTile(),
                    ],
                  ),
                ),

                divider,

                const Card(
                  child: Column(
                    children: [
                      SettingsGroupTitle(
                        text: 'Backup',
                        subtitle:
                            'Export your data to a JSON file or restore a previously created backup.',
                      ),

                      ExportBackupTile(),
                      ImportBackupTile(),
                    ],
                  ),
                ),

                divider,

                Card(
                  child: Column(
                    children: [
                      SettingsGroupTitle(
                        text: 'Cloud Backup',
                        subtitle:
                            'Upload your data to cloud or download a previously uploaded backup.',
                        warning: user.value == null
                            ? Text(
                                'Login to use cloud sync.',
                                style: TextStyle(
                                  color: Color.fromRGBO(210, 111, 0, 1),
                                ),
                              )
                            : null,
                      ),

                      const UploadBackupToCloudTile(),
                      const DownloadBackupFromCloudTile(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:convert';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/features/settings/services/backup/backup.dart';
import 'package:study_hall_management/features/settings/widgets/group_title.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';
import 'package:study_hall_management/features/settings/widgets/offline_backup/confirm_restore_backup_dialog.dart';

class ImportBackupTile extends StatelessWidget {
  const ImportBackupTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        shape: commonTileBorder(context),
        leading: const Icon(AppIcons.download),
        title: const Text('Restore Backup'),
        subtitle: const Text.rich(
          TextSpan(
            text: 'Replace current data using a backup.\n',
            children: [
              TextSpan(
                text: 'Current data will be overwritten.',
                style: TextStyle(color: Colors.red),
              ),
            ],
          ),
        ),

        onTap: () async {
          try {
            final typeGroup = XTypeGroup(label: 'json', extensions: ['json']);

            final file = await openFile(acceptedTypeGroups: [typeGroup]);

            if (file == null) return;

            final jsonString = await file.readAsString();

            final backup = jsonDecode(jsonString);

            DatabaseBackupService.validateBackup(backup);

            if (!context.mounted) return;

            await showDialog(
              context: context,
              builder: (context) {
                return ConfirmRestoreBackupDialog(backup: backup);
              },
            );
          } catch (e, st) {
            const Logger(name: 'Import Backup Tile').log('$e\n$st');
            if (context.mounted) {
              showErrorSnackbar(
                // msg: 'Please select a file exported from this app.',
              );
            }
          }
        },
      ),
    );
  }
}

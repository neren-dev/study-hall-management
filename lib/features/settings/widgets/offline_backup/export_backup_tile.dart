import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/settings/services/backup/backup.dart';
import 'package:study_hall_management/features/settings/widgets/group_title.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

class ExportBackupTile extends ConsumerWidget {
  const ExportBackupTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        shape: commonTileBorder(context),
        leading: const Icon(AppIcons.uploadFile),
        title: const Text('Export Backup'),
        subtitle: const Text('Save a copy of all your data as a JSON file.'),
        onTap: () async {
          showDialog(
            context: context,
            builder: (context) {
              return const PopScope(
                canPop: false,
                child: AppCommonDialog(
                  children: [
                    AppDialogTitle(
                      title: 'Creating Backup...',
                      canClose: false,
                    ),
                    CircularProgressIndicator(color: Colors.blue),
                  ],
                ),
              );
            },
          );

          try {
            final service = DatabaseBackupService(ref.read(db));

            await service.exportBackup();

            if (context.mounted) {
              Navigator.pop(context);
            }

            // I can't use this coz I don't have any proper way of knowing (for all the platforms)
            // wheather the file was actually saved, or user cancelled the operation

            // if (context.mounted) {
            //   showSuccessSnackbar(message: 'Backup exported successfully');
            //   Navigator.pop(context);
            // }
          } catch (e, st) {
            const Logger(name: 'Export Backup').log('$e\n$st');
            if (context.mounted) {
              Navigator.pop(context);

              showErrorSnackbar(error: 'Backup failed...');
            }
          }
        },
      ),
    );
  }
}

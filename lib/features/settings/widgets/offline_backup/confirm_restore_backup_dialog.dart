import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:study_hall_management/app/providers/plan_maintenance_service.dart';
import 'package:study_hall_management/core/themes/buttons/elevated.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/settings/services/backup/backup.dart';
import 'package:study_hall_management/features/settings/services/backup/backup_table_enum.dart';
import 'package:study_hall_management/features/settings/widgets/offline_backup/export_backup_tile.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';

class ConfirmRestoreBackupDialog extends ConsumerStatefulWidget {
  const ConfirmRestoreBackupDialog({super.key, required this.backup});

  final dynamic backup;

  @override
  ConsumerState<ConfirmRestoreBackupDialog> createState() =>
      _ConfirmRestoreBackupDialogState();
}

class _ConfirmRestoreBackupDialogState
    extends ConsumerState<ConfirmRestoreBackupDialog> {
  bool isActive = false;
  @override
  Widget build(BuildContext context) {
    final DateTime? backupCreatedAt = DateTime.tryParse(
      widget.backup['createdAt'],
    );
    return PopScope(
      canPop: !isActive,
      child: AppCommonDialog(
        children: [
          AppDialogTitle(title: 'Restore Backup?', canClose: !isActive),
          const AppDialogSubtitle(
            subtitle:
                'Save backup of current database before restoring another to avoid any unwanted data loss.',
            subtitleTextColor: Colors.red,
          ),
          const ExportBackupTile(),
          const Divider(),
          Text('''
            
    Created: ${backupCreatedAt == null ? 'Unknown' : formatDateAsDDMMMYYYYHHMMa(backupCreatedAt)}
            
    Schema: ${widget.backup[ExtraBackupData.schemaVersion.name]}
            
    Students: ${(widget.backup[BackupTable.students.name] as List?)?.length ?? 0}
            
    Plans: ${(widget.backup[BackupTable.plans.name] as List?)?.length ?? 0}
            
    Seats: ${(widget.backup[BackupTable.seats.name] as List?)?.length ?? 0}
            
    This will REPLACE current data.
    
    '''),

          AsyncScaleButton.elevated(
            isDisabled: isActive,
            isActive: isActive,
            style: AppElevatedButton.confirmTheme(),

            onPressed: () async {
              try {
                setState(() {
                  isActive = true;
                });
                await DatabaseBackupService(
                  ref.read(db),
                ).importBackup(widget.backup);

                await PlanMaintenanceService.runFromWidgetRef(
                  ref,
                  doInvalidate: true,
                );

                if (context.mounted) {
                  showSuccessSnackbar(message: 'Backup restored successfully');
                  Navigator.pop(context);
                }
              } catch (e, st) {
                const Logger(name: 'Import Backup Tile').log('$e\n$st');
                if (context.mounted) {
                  showErrorSnackbar(error: 'Restore failed');
                }
              } finally {
                if (context.mounted) {
                  setState(() {
                    isActive = false;
                  });
                }
              }
            },
            label: 'Restore',
          ),
        ],
      ),
    );
  }
}

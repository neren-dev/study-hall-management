import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/app/providers/plan_maintenance_service.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/core/widgets/dialogs/confirm_dialog.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading_widget.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/auth/data/user_auth_provider.dart';
import 'package:study_hall_management/features/settings/services/backup/firestore_backup_service.dart';
import 'package:study_hall_management/features/settings/widgets/group_title.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure.dart';
import 'package:study_hall_management/features/shared/logic/services/network_service.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

class DownloadBackupFromCloudTile extends ConsumerWidget {
  const DownloadBackupFromCloudTile({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final user = ref.watch(userAuthProvider);
    final doesUserExist = user.value != null;

    final checkNetwork = ref.read(networkCheckProvider);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        shape: commonTileBorder(context),
        leading: const Icon(AppIcons.download),
        title: const Text('Download Backup'),
        subtitle: Text.rich(
          TextSpan(
            text: 'Pull last uploaded data to app.\n',
            children: [
              TextSpan(
                text: 'Replaces current app data.',
                style: TextStyle(
                  color: Colors.red.withAlpha(doesUserExist ? 255 : 210),
                ),
              ),
            ],
          ),
        ),

        enabled: doesUserExist,
        onTap: () async {
          final shouldProceed = await showDialog<bool>(
            context: context,
            builder: (context) => const ConfirmDialog(
              titleText: 'Download?',
              warningText:
                  'Proceeding will delete current app data and replace it with the last uploaded cloud data.',
              confirmButtonText: 'Download',
            ),
          );

          if (!context.mounted || shouldProceed != true) {
            return;
          }

          showDialog(
            context: context,
            builder: (context) => const PopScope(
              canPop: false,
              child: AppCommonDialog(children: [LoadingWidget()]),
            ),
          );

          try {
            await checkNetwork();
            await FirestoreBackupService(
              db: ref.read(db),
              firestore: FirebaseFirestore.instance,
              uid: user.value!.uid,
            ).restoreBackup();

            await PlanMaintenanceService.runFromWidgetRef(
              ref,
              doInvalidate: true,
            );
            showSuccessSnackbar(message: 'Backup downloaded successfully.');
          } catch (e, st) {
            logger.log('$e\n$st');
            if (e is AuthFailure && e.type == AuthFailureType.network) {
              // Handle no internet
              showInternetErrorSnackbar();
            } else {
              showErrorSnackbar();
            }
          } finally {
            if (context.mounted) {
              Navigator.pop(context);
            }
          }

          //TODO
        },
      ),
    );
  }
}

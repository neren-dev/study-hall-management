import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/core/widgets/dialogs/confirm_dialog.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

class ScreenMenu extends StatelessWidget {
  const ScreenMenu({super.key, required this.onReload, required this.onDelete});

  final Future<void> Function() onReload;
  final Future<void> Function() onDelete;
  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      menuChildren: [
        MenuItemButton(
          onPressed: onReload,
          leadingIcon: const Icon(AppIcons.refresh),
          child: const Text('Reload'),
        ),

        MenuItemButton(
          onPressed: () async {
            final result = await ConfirmDialog.showDeleteConfirmationDialog(
              context,
            );

            if (result != true || !context.mounted) {
              return;
            }

            AppCommonDialog.showLoadingDialog(context);

            try {
              await onDelete();
            } catch (e, st) {
              logger.log('$e\n$st');
              if (context.mounted) {
                showErrorSnackbar();
              }
            }

            if (context.mounted) {
              Navigator.of(context).pop();
            }
          },
          style: MenuItemButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white70,
          ),
          leadingIcon: const Icon(AppIcons.deleteAll, color: Colors.white70),
          child: const Text.rich(
            TextSpan(
              text: 'Delete\n',
              children: [
                TextSpan(
                  text: 'Delete all logs older than 100 days.',
                  style: TextStyle(fontSize: 10),
                ),
              ],
            ),
          ),
        ),
      ],
      builder: (_, controller, _) {
        return IconButton(
          icon: Icon(AppIcons.moreVert),
          onPressed: () {
            if (controller.isOpen) {
              controller.close();
            } else {
              controller.open();
            }
          },
        );
      },
    );
  }
}

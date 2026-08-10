import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/features/hall/widgets/hall_item_name_dialog.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

class DeleteItemMenuBtn extends StatelessWidget {
  const DeleteItemMenuBtn({
    super.key,
    required this.nameType,

    required this.onDelete,
  });
  final HallItemType nameType;

  final Future<void> Function() onDelete;

  @override
  Widget build(BuildContext context) {
    const color = Colors.red;
    return MenuItemButton(
      onPressed: () async {
        try {
          await onDelete();
        } catch (e, st) {
          const Logger(name: 'Edit Hall Screen').log('$e\n$st');
          if (context.mounted) {
            showErrorSnackbar();
          }
        }
      },
      semanticsLabel: 'Delete ${nameType.getTitle}',
      style: MenuItemButton.styleFrom(foregroundColor: color),
      leadingIcon: const Icon(AppIcons.delete, color: color),
      child: const Text('Delete'),
    );
  }
}

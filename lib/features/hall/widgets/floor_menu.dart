import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/hall/logic/edit_hall_repo.dart';
import 'package:study_hall_management/features/hall/widgets/delete_item_menu_button.dart';
import 'package:study_hall_management/features/hall/widgets/hall_item_name_dialog.dart';
import 'package:study_hall_management/core/widgets/dialogs/confirm_dialog.dart';
import 'package:study_hall_management/features/hall/widgets/reorder_hall_items_dialog.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

class FloorMenu extends StatelessWidget {
  const FloorMenu({super.key, required this.floorLayout, required this.repo});

  final FloorLayout floorLayout;
  final EditHallRepo repo;

  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      menuChildren: [
        HallItemNameMenuButton(
          parentContext: context,
          nameType: HallItemType.floor,
          prefilled: floorLayout.floor.name,
          onConfirmPressed: (name) async {
            await repo.updateFloor(floorLayout.floor.copyWith(name: name));
          },
        ),

        ReorderHallItemsMenuButton(
          itemType: .section,
          items: floorLayout.sections
              .map((sectionLayout) => sectionLayout.section)
              .toList(),
          getId: (item) => item.id,
          getName: (item) => item.name,
          onSave: (items) => repo.updateManySections(items),
          parentContext: context,
        ),

        DeleteItemMenuBtn(
          nameType: HallItemType.floor,
          onDelete: () async {
            final bool? result =
                await ConfirmDialog.showDeleteConfirmationDialog(context);
            if (result != true) {
              return;
            }
            try {
              await repo.deleteFloor(floorLayout);
            } catch (e, st) {
              logger.log('$e\n$st');
              showErrorSnackbar(
                error:
                    'Could not delete ${floorLayout.floor.name} floor.\nIt may be in use of some plan or student plan.',
              );
            }
          },
        ),
      ],
      builder: (context, controller, _) {
        return IconButton(
          onPressed: () {
            if (controller.isOpen) {
              controller.close();
            } else {
              controller.open();
            }
          },
          icon: const Icon(AppIcons.moreVert),
        );
      },
    );
  }
}

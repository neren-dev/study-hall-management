import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/hall/logic/edit_hall_repo.dart';
import 'package:study_hall_management/features/hall/widgets/add_seat.dart';
import 'package:study_hall_management/features/hall/widgets/delete_item_menu_button.dart';
import 'package:study_hall_management/features/hall/widgets/hall_item_name_dialog.dart';
import 'package:study_hall_management/core/widgets/dialogs/confirm_dialog.dart';
import 'package:study_hall_management/features/hall/widgets/reorder_hall_items_dialog.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

class SectionMenu extends StatelessWidget {
  const SectionMenu({
    super.key,
    required this.sectionLayout,
    required this.repo,
  });

  final SectionLayout sectionLayout;
  final EditHallRepo repo;

  @override
  Widget build(BuildContext context) {
    const color = Colors.green;
    return MenuAnchor(
      menuChildren: [
        MenuItemButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) =>
                  AddManySeats(repo: repo, sectionLayout: sectionLayout),
            );
          },
          style: MenuItemButton.styleFrom(foregroundColor: color),
          leadingIcon: const Icon(AppIcons.libraryAdd, color: color),
          child: const Text('Add Many Seats'),
        ),

        ReorderHallItemsMenuButton(
          itemType: .seat,
          items: sectionLayout.seats,
          getId: (item) => item.id,
          getName: (item) => item.name,
          onSave: (items) => repo.updateManySeats(items),
          parentContext: context,
        ),

        HallItemNameMenuButton(
          parentContext: context,
          nameType: HallItemType.section,
          prefilled: sectionLayout.section.name,
          onConfirmPressed: (name) async {
            await repo.updateSection(
              sectionLayout.section.copyWith(name: name),
            );
          },
        ),

        DeleteItemMenuBtn(
          nameType: HallItemType.section,
          onDelete: () async {
            final bool? result =
                await ConfirmDialog.showDeleteConfirmationDialog(context);
            if (result != true) {
              return;
            }
            try {
              await repo.deleteSection(sectionLayout);
            } catch (e, st) {
              logger.log('$e\n$st');
              showErrorSnackbar(
                error:
                    'Could not delete ${sectionLayout.section.name} section.\nIt may be in use of some plan or student plan.',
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

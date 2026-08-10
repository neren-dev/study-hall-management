import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/features/hall/logic/edit_hall_repo.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/hall/widgets/reorder_hall_items_dialog.dart';

class HallScreenMenu extends StatelessWidget {
  const HallScreenMenu({
    super.key,
    required this.floorsLayout,
    required this.editHallRepo,
  });

  final List<FloorLayout> floorsLayout;
  final EditHallRepo editHallRepo;

  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      menuChildren: [
        ReorderHallItemsMenuButton(
          itemType: .floor,
          items: floorsLayout.map((floorLayout) => floorLayout.floor).toList(),
          getId: (item) => item.id,
          getName: (item) => item.name,
          onSave: (items) => editHallRepo.updateManyFloors(items),
          parentContext: context,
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

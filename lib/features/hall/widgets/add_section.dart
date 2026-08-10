import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/features/hall/logic/edit_hall_repo.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/hall/widgets/hall_item_name_dialog.dart';

class AddSection extends StatelessWidget {
  const AddSection({super.key, required this.repo, required this.floorLayout});

  final EditHallRepo repo;
  final FloorLayout floorLayout;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Add Section',
      icon: const Icon(AppIcons.add),
      onPressed: () async {
        showDialog(
          context: context,
          builder: (context) {
            return HallItemNameDialog(
              nameType: HallItemType.section,
              prefilled: null,
              onConfirmPressed: (name) async {
                await repo.addSection(
                  floorLayout: floorLayout,
                  sectionName: name,
                );
              },
            );
          },
        );
      },
    );
  }
}

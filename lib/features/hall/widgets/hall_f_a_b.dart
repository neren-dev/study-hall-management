import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/hall/logic/edit_hall_repo.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/hall/widgets/hall_item_name_dialog.dart';

class HallFAB extends ConsumerWidget {
  const HallFAB({super.key, required this.floorsLayout});
  final List<FloorLayout> floorsLayout;
  @override
  Widget build(BuildContext context, ref) {
    return FloatingActionButton(
      tooltip: 'Add Floor',
      heroTag: 'Hall FAB',
      child: const Icon(AppIcons.add),
      onPressed: () async {
        showDialog(
          context: context,
          builder: (context) {
            return HallItemNameDialog(
              nameType: HallItemType.floor,
              prefilled: null,
              onConfirmPressed: (name) async {
                await EditHallRepo(
                  db: ref.read(db),
                ).addFloor(floorName: name, floorsLayout: floorsLayout);
              },
            );
          },
        );
      },
    );
  }
}

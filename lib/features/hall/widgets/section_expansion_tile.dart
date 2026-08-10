import 'package:flutter/material.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/hall/logic/edit_hall_repo.dart';
import 'package:study_hall_management/features/hall/widgets/add_seat.dart';
import 'package:study_hall_management/features/hall/widgets/seats_grid.dart';
import 'package:study_hall_management/features/hall/widgets/section_menu.dart';
import 'package:study_hall_management/core/themes/miscellaneous/common_expn_tiles.dart';

class SectionExpansionTile extends StatelessWidget {
  const SectionExpansionTile({
    super.key,
    required this.sectionLayout,
    required this.repo,
  });

  final SectionLayout sectionLayout;
  final EditHallRepo repo;

  @override
  Widget build(BuildContext context) {
    return ExpansionTileTheme(
      data: AppExpansionTileThemeData.sectionThemeData(context),
      child: ExpansionTile(
        title: Wrap(
          spacing: 20,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.end,
          children: [
            Text('${sectionLayout.section.name} Section'),
            Text(
              'Seats : ${sectionLayout.seats.length}',
              style: AppExpansionTileThemeData.tileExtraDataTextStyle,
            ),
          ],
        ),
        initiallyExpanded: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 10,

          children: [
            SectionMenu(sectionLayout: sectionLayout, repo: repo),
            AddSeat(repo: repo, sectionLayout: sectionLayout),
          ],
        ),
        children: [
          sectionLayout.seats.isEmpty
              ? const Text('No seat added.')
              : SeatsGrid(seats: sectionLayout.seats, repo: repo),
        ],
      ),
    );
  }
}

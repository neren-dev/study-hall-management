import 'package:flutter/material.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/hall/logic/edit_hall_repo.dart';
import 'package:study_hall_management/features/hall/widgets/add_section.dart';
import 'package:study_hall_management/features/hall/widgets/floor_menu.dart';
import 'package:study_hall_management/features/hall/widgets/section_expansion_tile.dart';
import 'package:study_hall_management/core/themes/miscellaneous/common_expn_tiles.dart';

class FloorExpansionTile extends StatelessWidget {
  const FloorExpansionTile({
    super.key,
    required this.floorLayout,
    required this.repo,
  });

  final FloorLayout floorLayout;
  final EditHallRepo repo;

  @override
  Widget build(BuildContext context) {
    final int totalSeats = floorLayout.sections.fold(
      0,
      (result, sectionLayout) => result + sectionLayout.seats.length,
    );
    return ExpansionTileTheme(
      data: AppExpansionTileThemeData.floorThemeData,
      child: ExpansionTile(
        title: Wrap(
          spacing: 20,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.end,
          children: [
            Text('${floorLayout.floor.name} Floor'),
            Text(
              'Seats : $totalSeats',
              style: AppExpansionTileThemeData.tileExtraDataTextStyle,
            ),
          ],
        ),

        //  Text(floorLayout.floor.name),
        initiallyExpanded: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 10,

          children: [
            FloorMenu(floorLayout: floorLayout, repo: repo),
            AddSection(repo: repo, floorLayout: floorLayout),
          ],
        ),

        children: floorLayout.sections.isEmpty
            ? [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Text(
                    'No section added',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ]
            : [
                for (final s in floorLayout.sections)
                  SectionExpansionTile(sectionLayout: s, repo: repo),
              ],
      ),
    );
  }
}

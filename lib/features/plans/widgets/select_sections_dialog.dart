import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/themes/buttons/elevated.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/hall/logic/floors_layout_provider.dart';
import 'package:study_hall_management/core/themes/miscellaneous/common_expn_tiles.dart';
import 'package:study_hall_management/core/widgets/texts/error.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading.dart';

class SelectSectionsDialog extends ConsumerStatefulWidget {
  const SelectSectionsDialog({super.key, this.alreadySelectedIds});

  final Set<String>? alreadySelectedIds;

  @override
  ConsumerState<SelectSectionsDialog> createState() =>
      _SelectSectionsDialogState();
}

class _SelectSectionsDialogState extends ConsumerState<SelectSectionsDialog> {
  final Set<String> sectionIds = {};

  @override
  void initState() {
    super.initState();
    if (widget.alreadySelectedIds != null) {
      sectionIds.addAll(widget.alreadySelectedIds!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final floorsLayoutStream = ref.watch(floorsLayoutProvider);

    return AppCommonDialog(
      children: floorsLayoutStream.when(
        data: (data) {
          if (data.isEmpty) {
            return const [Center(child: Text('Hall has not been edited yet.'))];
          }
          void onPressed() {
            /// this is to create the FloorLayout data to return
            final Map<String, FloorCoverage> map = {};

            for (final d in data) {
              final floor = d.floor;
              for (final s in d.sections) {
                if (sectionIds.contains(s.section.id)) {
                  final existing = map[floor.id];
                  if (existing != null) {
                    existing.sections.add(s.section);
                  } else {
                    map[floor.id] = FloorCoverage(
                      floor: floor,
                      sections: [s.section],
                    );
                  }
                }
              }
            }

            Navigator.pop(context, map.values.toList());
          }

          return [
            const AppDialogTitle(title: 'Select Sections'),

            FilledButton(
              autofocus: true,
              style: AppElevatedButton.confirmTheme(),
              onPressed: onPressed,
              child: const Text('Confirm'),
            ),

            const Divider(),

            for (final f in data)
              if (f.sections.isNotEmpty)
                Builder(
                  builder: (context) {
                    final floorSections = f.sections
                        .map((s0) => s0.section.id)
                        .toSet();
                    final isFloorSelected = sectionIds.containsAll(
                      floorSections,
                    );
                    return ExpansionTileTheme(
                      data: AppExpansionTileThemeData.floorThemeData,
                      child: ExpansionTile(
                        // initiallyExpanded: true,
                        title: Text(f.floor.name),
                        trailing: IconButton(
                          tooltip: isFloorSelected
                              ? 'Deselect All Sections of Floor'
                              : 'Select All Sections of Floor',
                          icon: isFloorSelected
                              ? const Icon(
                                  AppIcons.checkCircle,
                                  fill: 1,
                                  color: Colors.blue,
                                )
                              : const Icon(AppIcons.circle),
                          onPressed: () {
                            setState(() {
                              isFloorSelected
                                  ? sectionIds.removeAll(floorSections)
                                  : sectionIds.addAll(floorSections);
                            });
                          },
                        ),

                        children: [
                          for (final s in f.sections)
                            Builder(
                              builder: (context) {
                                final isSelected = sectionIds.contains(
                                  s.section.id,
                                );
                                final baseTileColor =
                                    AppExpansionTileThemeData.sectionThemeData(
                                      context,
                                    ).collapsedBackgroundColor;
                                final fgColor =
                                    AppExpansionTileThemeData.sectionThemeData(
                                      context,
                                    ).collapsedTextColor;
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ListTile(
                                    title: Text(s.section.name),
                                    tileColor: baseTileColor,
                                    textColor: fgColor,
                                    iconColor: fgColor,
                                    onTap: () {
                                      setState(() {
                                        isSelected
                                            ? sectionIds.remove(s.section.id)
                                            : sectionIds.add(s.section.id);
                                      });
                                    },

                                    trailing: IconButton(
                                      tooltip: isSelected
                                          ? 'Deselect Section'
                                          : 'Select Section',

                                      onPressed: () {
                                        setState(() {
                                          isSelected
                                              ? sectionIds.remove(s.section.id)
                                              : sectionIds.add(s.section.id);
                                        });
                                      },

                                      isSelected: isSelected,

                                      selectedIcon: const Icon(
                                        AppIcons.checkCircle,
                                        fill: 1,
                                        color: Colors.blue,
                                      ),

                                      icon: Icon(AppIcons.circle),
                                    ),
                                  ),
                                );
                              },
                            ),
                        ],
                      ),
                    );
                  },
                ),
          ];
        },
        error: (error, st) {
          return [CustomErrorWidget(error: error, st: st)];
        },
        loading: () {
          return const [CustomLoadingWidget()];
        },
      ),
    );
  }
}

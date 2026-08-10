import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/hall/logic/floors_layout_provider.dart';
import 'package:study_hall_management/features/hall/logic/edit_hall_repo.dart';
import 'package:study_hall_management/features/hall/widgets/floor_expansion_tile.dart';
import 'package:study_hall_management/core/widgets/texts/error.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading.dart';
import 'package:study_hall_management/core/widgets/texts/no_data_found.dart';
import 'package:study_hall_management/features/hall/widgets/hall_f_a_b.dart';
import 'package:study_hall_management/app/widgets/app_drawer.dart';
import 'package:study_hall_management/features/hall/widgets/hall_screen_menu.dart';

class HallScreen extends ConsumerStatefulWidget {
  const HallScreen({super.key});
  @override
  ConsumerState<HallScreen> createState() => _HallScreenState();
}

class _HallScreenState extends ConsumerState<HallScreen> {
  @override
  Widget build(BuildContext context) {
    final floorsLayoutStream = ref.watch(floorsLayoutProvider);
    final editHallRepo = ref.read(editHallRepoProvider);

    Widget getScaffold({
      Widget? fab,
      required Widget body,
      List<Widget>? actions,
    }) {
      return Scaffold(
        drawer: const AppDrawer(),
        appBar: AppBar(title: Text(Screen.hall.title), actions: actions),
        floatingActionButton: fab,
        body: body,
      );
    }

    return floorsLayoutStream.when(
      data: (floorsLayout) {
        return getScaffold(
          fab: HallFAB(floorsLayout: floorsLayout),
          actions: [
            if (floorsLayout.isNotEmpty)
              HallScreenMenu(
                floorsLayout: floorsLayout,
                editHallRepo: editHallRepo,
              ),
          ],
          body: Builder(
            builder: (context) {
              if (floorsLayout.isEmpty) {
                return const NoDataFoundText(
                  text: 'Hall has not been edited yet.\nTap + to add a floor.',
                );
              }
              return ListView.builder(
                itemCount: floorsLayout.length,
                itemBuilder: (context, index) {
                  return FloorExpansionTile(
                    floorLayout: floorsLayout[index],
                    repo: editHallRepo,
                  );
                },
              );
            },
          ),
        );
      },
      error: (error, st) {
        return getScaffold(
          body: CustomErrorWidget(error: error, st: st),
        );
      },
      loading: () {
        return getScaffold(body: const CustomLoadingWidget());
      },
    );
  }
}

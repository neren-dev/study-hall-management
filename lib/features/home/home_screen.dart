import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/widgets/texts/error.dart';
import 'package:study_hall_management/features/shared/summary_cards/summary_cards_grid.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/home/logic/floors_occupancy_provider.dart';
import 'package:study_hall_management/features/home/models/seats_state_count.dart';
import 'package:study_hall_management/features/home/widgets/home_f_a_b.dart';
import 'package:study_hall_management/features/home/widgets/home_summary_builder.dart';
import 'package:study_hall_management/features/home/widgets/section_expansion_tile.dart';
import 'package:study_hall_management/core/themes/miscellaneous/common_expn_tiles.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading.dart';
import 'package:study_hall_management/core/widgets/texts/no_data_found.dart';
import 'package:study_hall_management/app/widgets/app_drawer.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final floorsOccupancyStream = ref.watch(floorsOccupancyProvider);

    Widget body() {
      return floorsOccupancyStream.when(
        skipLoadingOnReload: true,
        data: (floorsOccupancy) {
          if (floorsOccupancy.isEmpty) {
            return const NoDataFoundText(text: 'Hall has not been edited yet.');
          } else if (floorsOccupancy.every(
            // if EVERY floor has either empty section list (.every returns true for empty iterable) or
            // if EVERY section has empty seats list
            // then consider hall as NOT properly edited
            (floorOccupancy) => (floorOccupancy.sections.every(
              (sectionOccupancy) => sectionOccupancy.seatsOccupancy.isEmpty,
            )),
          )) {
            return const NoDataFoundText(
              text: 'Hall has not been properly edited yet.',
            );
          } else {
            return Body(floorsOccupancy: floorsOccupancy);
          }
        },
        error: (error, stackTrace) =>
            CustomErrorWidget(error: error, st: stackTrace),
        loading: () => const CustomLoadingWidget(),
      );
    }

    return Scaffold(
      drawer: const AppDrawer(),
      floatingActionButton: const HomeFAB(),
      appBar: floorsOccupancyStream.value?.isEmpty != false
          ? AppBar(title: Text(Screen.home.title))
          : null,
      body: body(),
    );
  }
}

class Body extends StatelessWidget {
  const Body({super.key, required this.floorsOccupancy});
  final List<FloorOccupancy> floorsOccupancy;

  SeatsStateCount get seatsStateCount => getSeatsStateCount(floorsOccupancy);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(pinned: false, title: Text(Screen.home.title)),

        SliverPadding(
          padding: const EdgeInsets.all(8),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              SummaryCardsGrid(
                title: 'Dashboard Summary',
                stats: buildHomeSummaryCards(seatsStateCount, context),
                showSubtitle: false,
              ),

              for (final floorOccupancy in floorsOccupancy)
                if (floorOccupancy.sections.isNotEmpty &&
                    floorOccupancy.sections.any(
                      (s) => s.seatsOccupancy.isNotEmpty,
                    ))
                  Builder(
                    builder: (context) {
                      final totalSeats = floorOccupancy.sections.fold(
                        0,
                        (p, e) => p + e.seatsOccupancy.length,
                      );

                      final occupiedSeats = getFloorOccupiedSeatsCount(
                        floorOccupancy,
                      );

                      return ExpansionTileTheme(
                        data: AppExpansionTileThemeData.floorThemeData,
                        child: ExpansionTile(
                          initiallyExpanded: true,
                          title: Wrap(
                            spacing: 20,
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.end,
                            children: [
                              Text('${floorOccupancy.floor.name} Floor'),
                              Text(
                                'Occupied : $occupiedSeats/$totalSeats',
                                style: AppExpansionTileThemeData
                                    .tileExtraDataTextStyle,
                              ),
                            ],
                          ),
                          children: [
                            for (final sectionOccupancy
                                in floorOccupancy.sections)
                              if (sectionOccupancy.seatsOccupancy.isNotEmpty)
                                SectionExpansionTile(
                                  sectionOccupancy: sectionOccupancy,
                                ),
                          ],
                        ),
                      );
                    },
                  ),
            ]),
          ),
        ),
      ],
    );
  }
}

int getFloorOccupiedSeatsCount(FloorOccupancy floorOccupancy) {
  return floorOccupancy.sections.fold(0, (result, sectionOccupancy) {
    return result +
        sectionOccupancy.seatsOccupancy.fold(0, (previousValue, seatOccupancy) {
          if (seatOccupancy.student != null) {
            return previousValue + 1;
          } else {
            return previousValue;
          }
        });
  });
}

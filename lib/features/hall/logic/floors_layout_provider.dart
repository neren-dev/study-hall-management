import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rxdart/rxdart.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/plans/logic/plans_with_floors_provider.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

/// Watches the live database stream of all floor structural layouts.

final floorsLayoutProvider = StreamProvider<List<FloorLayout>>((ref) {
  final dbRef = ref.read(db);

  final floorsTable = dbRef.floors;
  final sectionsTable = dbRef.sections;
  final seatsTable = dbRef.seats;

  logger.log('watchFloorsLayout outside');

  final floors$ =
      (floorsTable.select()
            ..orderBy([((tbl) => OrderingTerm(expression: tbl.sortIndex))]))
          .watch();

  final sectionsByFloor$ =
      (sectionsTable.select()
            ..orderBy([((tbl) => OrderingTerm(expression: tbl.sortIndex))]))
          .watch()
          .map((sections) {
            return groupBy(sections, (section) => section.floorId);
          });

  final seatsBySection$ =
      (seatsTable.select()
            ..orderBy([((tbl) => OrderingTerm(expression: tbl.sortIndex))]))
          .watch()
          .map((seats) {
            return groupBy(seats, (seat) => seat.sectionId);
          });

  return Rx.combineLatest3(floors$, sectionsByFloor$, seatsBySection$, (
        floors,
        sectionsByFloor,
        seatsBySection,
      ) {
        logger.log('watchFloorsLayout inside');
        final sw = Stopwatch()..start();

        final result = floors.map((floor) {
          final floorSections = sectionsByFloor[floor.id] ?? [];

          return FloorLayout(
            floor: floor,
            sections: floorSections.map((section) {
              return SectionLayout(
                section: section,
                seats: seatsBySection[section.id] ?? [],
              );
            }).toList(),
          );
        }).toList();
        logger.log('FloorsLayout build took ${sw.elapsedMilliseconds}ms');
        sw.stop();
        return result;
      })
      .doOnData((_) => logger.log('floorsLayoutProvider emitted'))
      .doOnError((e, s) => logger.log('floorsLayoutProvider ERROR: $e'));
});

Map<K, List<T>> groupBy<T, K>(Iterable<T> items, K Function(T) keySelector) {
  final map = <K, List<T>>{};

  for (final item in items) {
    map.putIfAbsent(keySelector(item), () => []);
    map[keySelector(item)]!.add(item);
  }

  return map;
}

final seatsLocationLookupProvider = FutureProvider<Map<String, SeatLocation>>(
  (ref) =>
      ref.watch(floorsLayoutProvider.selectAsync(_createSeatLocationLookup)),
);

/// Creates a flat lookup map matching seat IDs to their full physical locations.
Map<String, SeatLocation> _createSeatLocationLookup(
  List<FloorLayout> floorsLayout,
) {
  return {
    for (final floorLayout in floorsLayout)
      for (final sectionLayout in floorLayout.sections)
        for (final seat in sectionLayout.seats)
          seat.id: SeatLocation(
            floor: floorLayout.floor,
            section: sectionLayout.section,
            seat: seat,
          ),
  };
}

final sectionsLookupProvider = FutureProvider(
  (ref) => ref.watch(floorsLayoutProvider.selectAsync(createSectionLookup)),
);

/// creates a section lookup using FloorLayout
/// sectionId : SectionLookup
Map<String, SectionLookup> createSectionLookup(
  List<FloorLayout> floorsLayouts,
) {
  final Map<String, SectionLookup> sectionLookup = {};

  for (final floorLayout in floorsLayouts) {
    for (final sectionLayout in floorLayout.sections) {
      sectionLookup[sectionLayout.section.id] = SectionLookup(
        floor: floorLayout.floor,
        section: sectionLayout.section,
      );
    }
  }
  return sectionLookup;
}

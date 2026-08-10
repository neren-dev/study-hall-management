import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rxdart/rxdart.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/plans/models/plan.dart';
import 'package:study_hall_management/features/hall/logic/floors_layout_provider.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

final plansWithFloorsProvider = StreamProvider<List<PlanWithFloors>>((ref) {
  logger.log('plansWithFloorsProvider outside rx');

  final sectionLookup$ = ref.watch(sectionsLookupProvider.future).asStream();

  return Rx.combineLatest2(
    sectionLookup$,
    ref.read(db).plansDao.watchAllPlansWithSections(),
    (sectionLookup, dbPlansWithSections) {
      logger.log('plansWithFloorsProvider inside rx');
      final sw = Stopwatch()..start();

      final List<PlanWithFloors> plans = [];

      for (final p in dbPlansWithSections) {
        plans.add(
          PlanWithFloors(
            id: p.plan.id,
            name: p.plan.name,
            price: p.plan.price,
            dailyMinuteLimit: p.plan.dailyMinuteLimit!,
            validityInDays: p.plan.validityInDays!,
            sectionIds: p.sectionIds,
            floorCoverage: getFloorCoverageForPlan(sectionLookup, p.sectionIds),
          ),
        );
      }

      logger.log(
        'plansWithFloorsProvider build took ${sw.elapsedMilliseconds}ms',
      );
      sw.stop();

      return plans;
    },
  ).doOnError((p0, p1) => logger.log('$p0,$p1'));
});

List<FloorCoverage> getFloorCoverageForPlan(
  Map<String, SectionLookup> sectionLookup,
  List<String> sectionIds,
) {
  final Map<String, FloorCoverage> map = {};
  for (final s in sectionIds) {
    final item = sectionLookup[s];

    if (item == null) continue;

    final floor = item.floor;
    final sec = item.section;
    final existed = map[floor.id];
    if (existed != null) {
      existed.sections.add(sec);
    } else {
      map[floor.id] = FloorCoverage(floor: floor, sections: [sec]);
    }
  }
  return map.values.toList();
}

class SectionLookup {
  final Floor floor;
  final Section section;

  const SectionLookup({required this.floor, required this.section});
}

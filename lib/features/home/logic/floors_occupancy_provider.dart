import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rxdart/rxdart.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/home/logic/active_students_profiles_provider.dart';
import 'package:study_hall_management/features/hall/logic/floors_layout_provider.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

final floorsOccupancyProvider = StreamProvider<List<FloorOccupancy>>((ref) {
  final activeStudentsLookup$ = ref
      .watch(activeStudentLookupProvider.future)
      .asStream();

  final floorsLayout$ = ref.watch(floorsLayoutProvider.future).asStream();

  final sw = Stopwatch()..start();

  final result = Rx.combineLatest2(
    floorsLayout$,
    activeStudentsLookup$,
    _toFloorsOccupancy,
  );

  logger.log('Layout build took ${sw.elapsedMilliseconds}ms');
  sw.stop();

  return result;
});

List<FloorOccupancy> _toFloorsOccupancy(
  List<FloorLayout> floorsLayout,
  Map<String, ActiveStudentProfile> activeStudentsLookup,
) {
  return [
    for (final floorLayout in floorsLayout)
      FloorOccupancy(
        floor: floorLayout.floor,
        sections: [
          for (final secLayout in floorLayout.sections)
            SectionOccupancy(
              section: secLayout.section,
              seatsOccupancy: [
                for (final seat in secLayout.seats)
                  SeatOccupancy(
                    seat: seat,
                    student: activeStudentsLookup[seat.id],
                  ),
              ],
            ),
        ],
      ),
  ];
}

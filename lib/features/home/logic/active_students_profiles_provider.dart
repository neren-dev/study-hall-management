import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rxdart/rxdart.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';
import 'package:study_hall_management/features/hall/logic/floors_layout_provider.dart';
import 'package:study_hall_management/features/students/logic/students_profiles_provider.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

final _logger = const Logger(name: 'activeStudentsProfilesProvider');

final activeStudentsProfilesProvider = StreamProvider<List<ActiveStudentProfile>>((
  ref,
) {
  final studentsProfilesMap$ = ref
      .watch(studentsProfilesMapProvider.future)
      .asStream();

  final seatsLocationLookup$ = ref
      .watch(seatsLocationLookupProvider.future)
      .asStream();

  return Rx.combineLatest3(
    studentsProfilesMap$,
    seatsLocationLookup$,
    ref.read(db).activeStudentsDao.watchAllActiveStudents().doOnData((_) {
      logger.log('active students emitted');
    }),
    (studentsProfilesMap, seatsLocationLookup, activeStudents) {
      logger.log('activeStudentsProfilesProvider emitted');
      final sw = Stopwatch()..start();

      final Map<String, ActiveStudent> activeStudentsMap = {
        for (final activeStudent in activeStudents)
          activeStudent.id: activeStudent,
      };

      final List<ActiveStudentProfile> activeStudentsProfile = [];

      for (final studentProfileEntry in studentsProfilesMap.entries) {
        final studentPlans = studentProfileEntry.value.plans;

        final activeStudent = activeStudentsMap[studentProfileEntry.key];

        if (activeStudent == null) {
          // Inactive Student
          continue;
        } else {
          // Active Student
          final StudentPlanWithFloors? activeStudentCurrentPlan =
              _findCurrentPlan(activeStudent, studentPlans);

          final SeatLocation? location =
              seatsLocationLookup[activeStudent.seatId];

          if (activeStudentCurrentPlan == null || location == null) {
            continue;
          }

          activeStudentsProfile.add(
            ActiveStudentProfile(
              student: studentProfileEntry.value.student,
              activeStudent: activeStudent,
              plans: studentPlans,
              currentPlan: activeStudentCurrentPlan,
              location: location,
            ),
          );
        }
      }

      logger.log(
        'activeStudentsProfilesProvider build took ${sw.elapsedMilliseconds}ms',
      );
      sw.stop();

      return activeStudentsProfile;
    },
  ).doOnError((e, s) {
    _logger.log('activeStudentsProfilesProvider ERROR: $e');
  });
});

/// gives ActiveStudentLookupBySeat
final activeStudentLookupProvider = FutureProvider(
  (ref) => ref.watch(
    activeStudentsProfilesProvider.selectAsync(
      _createActiveStudentLookupBySeat,
    ),
  ),
);

Map<String, ActiveStudentProfile> _createActiveStudentLookupBySeat(
  List<ActiveStudentProfile> students,
) {
  return {
    for (final student in students) student.activeStudent.seatId: student,
  };
}

StudentPlanWithFloors? _findCurrentPlan(
  ActiveStudent activeStudent,
  List<StudentPlanWithFloors> plans,
) {
  return plans.where((p) => p.id == activeStudent.activePlanId).firstOrNull;
}

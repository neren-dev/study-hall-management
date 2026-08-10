import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rxdart/rxdart.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/students/logic/students_ids_with_plans_provider.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';
import 'package:study_hall_management/features/home/models/inactive_student_profile.dart';

final _logger = const Logger(name: 'studentsProfilesProvider');

final studentsProfilesProvider = StreamProvider<List<InactiveStudentProfile>>((
  ref,
) {
  final studentsPlansMap$ = ref
      .watch(studentsIdsWithPlansProvider.future)
      .asStream();

  return Rx.combineLatest2(
    studentsPlansMap$,
    ref.read(db).studentsDao.watchAllStudents().doOnData((_) {
      logger.log('students emitted');
    }),
    (studentsPlansMap, students) {
      logger.log('studentsProfilesProvider emitted');
      final sw = Stopwatch()..start();

      final List<InactiveStudentProfile> studentsProfile = [];

      for (final student in students) {
        final studentPlans = studentsPlansMap[student.id] ?? [];

        studentsProfile.add(
          InactiveStudentProfile(
            student: student,
            plans: List.unmodifiable(studentPlans),
          ),
        );
      }

      logger.log(
        'studentsProfilesProvider build took ${sw.elapsedMilliseconds}ms',
      );
      sw.stop();

      return studentsProfile;
    },
  ).doOnError((e, s) {
    _logger.log('studentsProfilesProvider ERROR: $e');
  });
});

final studentsProfilesMapProvider =
    FutureProvider<Map<String, InactiveStudentProfile>>(
      (ref) => ref.watch(
        studentsProfilesProvider.selectAsync(
          (studentsProfiles) => {
            for (final studentProfile in studentsProfiles)
              studentProfile.student.id: studentProfile,
          },
        ),
      ),
    );

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rxdart/rxdart.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/students/logic/students_profiles_provider.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';
import 'package:study_hall_management/features/home/models/inactive_student_profile.dart';

final _logger = const Logger(name: 'inactiveStudentsProfilesProvider');

final inactiveStudentsProfilesProvider =
    StreamProvider<List<InactiveStudentProfile>>((ref) {
      final studentsProfiles$ = ref
          .watch(studentsProfilesProvider.future)
          .asStream();

      return Rx.combineLatest2(
        studentsProfiles$,
        ref.read(db).activeStudentsDao.watchAllActiveStudents().doOnData((_) {
          logger.log('inactive students emitted');
        }),
        (studentsProfiles, activeStudents) {
          logger.log('inactiveStudentsProfilesProvider emitted');

          final sw = Stopwatch()..start();

          final Set<String> activeStudentsIdSet = activeStudents
              .map((activeStudent) => activeStudent.id)
              .toSet();

          final List<InactiveStudentProfile> inactiveStudentsProfile =
              studentsProfiles
                  .where(
                    (studentProfile) => !activeStudentsIdSet.contains(
                      studentProfile.student.id,
                    ),
                  )
                  .toList();

          logger.log(
            'inactiveStudentsProfilesProvider build took ${sw.elapsedMilliseconds}ms',
          );

          sw.stop();

          return inactiveStudentsProfile;
        },
      ).doOnError((e, s) {
        _logger.log('inactiveStudentsProfilesProvider ERROR: $e');
      });
    });

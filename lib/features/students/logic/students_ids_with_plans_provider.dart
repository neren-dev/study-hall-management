import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rxdart/rxdart.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';
import 'package:study_hall_management/features/hall/logic/floors_layout_provider.dart';
import 'package:study_hall_management/features/plans/logic/plans_with_floors_provider.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

final studentsIdsWithPlansProvider =
    StreamProvider<Map<String, List<StudentPlanWithFloors>>>((ref) {
      logger.log('studentsIdsWithPlans outside');

      final sectionLookup$ = ref
          .watch(sectionsLookupProvider.future)
          .asStream();

      return Rx.combineLatest2(
            sectionLookup$,
            ref.read(db).studentPlansDao.watchAllStudentPlansWithSections(),
            (sectionLookup, studentPlans) {
              logger.log('studentsIdsWithPlans inside');
              final sw = Stopwatch()..start();

              final Map<String, List<StudentPlanWithFloors>>
              studentsIdsWithPlans = {};

              for (final entry in studentPlans.entries) {
                final studentId = entry.key;
                final plans = entry.value;
                studentsIdsWithPlans.putIfAbsent(
                  studentId,
                  () => plans
                      .map(
                        (p) => p.toStudentPlanWithFloors(
                          floorsCoverage: getFloorCoverageForPlan(
                            sectionLookup,
                            List.unmodifiable(p.sectionIds),
                          ),
                        ),
                      )
                      .toList(),
                );
              }

              logger.log(
                'studentsIdsWithPlans build took ${sw.elapsedMilliseconds}ms',
              );
              sw.stop();

              return studentsIdsWithPlans;
            },
          )
          .doOnError((e, s) {
            logger.log('studentsIdsWithPlans ERROR: $e');
          })
          .doOnData((_) {
            logger.log('studentsIdsWithPlans emitted');
          });
    });

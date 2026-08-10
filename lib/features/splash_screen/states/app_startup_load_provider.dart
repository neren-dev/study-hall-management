import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';
import 'package:study_hall_management/features/home/logic/floors_occupancy_provider.dart';
import 'package:study_hall_management/features/plans/logic/plans_with_floors_provider.dart';
import 'package:study_hall_management/features/home/logic/inactive_students_profiles_provider.dart';
import 'package:study_hall_management/app/providers/plan_maintenance_provider.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

final appStartupLoadProvider = NotifierProvider(AppStartupLoad.new);

class AppStartupLoad extends Notifier {
  @override
  void build() {}

  Future<void> loadDbData() async {
    // Plans
    // PlanSections
    logger.log('plans start');

    /// watch is required here to make the stream providers alive
    await ref.watch(plansWithFloorsProvider.future);
    logger.log('plans done');

    // Students,
    // ActiveStudents,
    // StudentPlans,
    // StudentPlanSections,
    // Seats,
    // Sections,
    // Floors,
    logger.log('occupancy start');
    await ref.watch(floorsOccupancyProvider.future);
    logger.log('occupancy done');

    // no need to load these, they will be paginated for data
    // VisitLogs,
    // PlanPurchases,
  }

  Future<void> resetDailyPlansDataForInactiveStudents() async {
    logger.log('studentRoster start');
    final inactiveStudentsProfiles = await ref.watch(
      inactiveStudentsProfilesProvider.future,
    );
    logger.log('studentRoster done');
    final List<StudentPlanWithFloors> plansToUpdate = [];
    final now = DateTime.now();

    for (final s in inactiveStudentsProfiles) {
      for (final studentPlan in s.plans) {
        if (!studentPlan.isPlanExpired &&
            !PlanMaintenance.isSameDay(studentPlan.lastDailyResetAt, now)) {
          plansToUpdate.add(
            studentPlan.copyWith(
              dailyMinutesLimitLeft: studentPlan.dailyMinuteLimit,
              lastDailyResetAt: now,
            ),
          );
        }
      }
    }

    await ref
        .read(db)
        .studentPlansDao
        .updateManyStudentPlans(plansToUpdate: plansToUpdate);
  }
}

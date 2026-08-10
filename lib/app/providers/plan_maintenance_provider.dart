import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/app/providers/plan_maintenance_service.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';
import 'package:study_hall_management/app/providers/current_time_provider.dart';
import 'package:study_hall_management/app/models/daily_reset_info.dart';
import 'package:study_hall_management/app/models/plan_maintenance_result.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';

class PlanMaintenance {
  static PlanMaintenanceResult checkPlans({
    required List<ActiveStudentProfile> activeStudentsProfile,
    required DateTime now,
  }) {
    final dailyReset = <DailyResetInfo>[];
    final plansToUpdate = <StudentPlanWithFloors>[];

    final startOfToday = DateTime(now.year, now.month, now.day);

    for (final activeStudentProfile in activeStudentsProfile) {
      /// this is to daily reset the other inactive plans of the active student
      for (final studentPlan in activeStudentProfile.plans) {
        if (studentPlan.id != activeStudentProfile.currentPlan.id &&
            !studentPlan.isPlanExpired &&
            !isSameDay(studentPlan.lastDailyResetAt, now)) {
          plansToUpdate.add(
            studentPlan.copyWith(
              lastDailyResetAt: now,
              dailyMinutesLimitLeft: studentPlan.dailyMinuteLimit,
            ),
          );
        }
      }

      final StudentPlanWithFloors currentPlan =
          activeStudentProfile.currentPlan;

      // Already expired by validity date
      if (currentPlan.isPlanExpired) {
        continue;
      }

      // -------------------------
      // Daily Session Expired
      // -------------------------

      // and since it is checked if 'dailyMinutesLimitLeft > 0', dailyMinutesLimitLeft won't be zero,
      // so, elapsedMinutes also will not be greater than dailyMinutesLimitLeft

      if (isSameDay(currentPlan.lastDailyResetAt, now)) {
        final minutesLeft = currentPlan.dailyMinutesLimitLeft;

        if (minutesLeft <= 0) {
          continue;
        }

        final startedAt =
            activeStudentProfile.activeStudent.currentPlanStartedAt;

        final elapsedMinutes = now.difference(startedAt).inMinutes;

        final remainingMins = (minutesLeft - elapsedMinutes).clamp(
          0,
          minutesLeft,
        );

        if (remainingMins <= 0) {
          plansToUpdate.add(currentPlan.copyWith(dailyMinutesLimitLeft: 0));
        }

        /// TODO I'll add this after I've added a new column in active students which tell when the plan was last time deducted at

        // if (elapsedMinutes > 5 || remainingMins <= 0) {
        //   plansToUpdate.add(
        //     currentPlan.copyWith(
        //       dailyMinutesLimitLeft: remainingMins,
        //     ),
        //   );
        // }

        continue;
      }

      // -------------------------
      // Daily Reset
      // -------------------------

      // This helps in case student had a plan started from previous day and then it gets reset the next day,
      // so that the reset plan does not deduct from previous day's planStartedAt time for the reset plan

      final elapsedToday = now.difference(startOfToday).inMinutes;

      final remainingToday = (currentPlan.dailyMinuteLimit - elapsedToday)
          .clamp(0, currentPlan.dailyMinuteLimit);

      final updatedCurrentPlan = currentPlan.copyWith(
        lastDailyResetAt: now,
        dailyMinutesLimitLeft: remainingToday,
      );

      final updatedActiveStudent = activeStudentProfile.activeStudent.copyWith(
        // We've already deducted midnight -> now,
        // so continue counting from now.
        currentPlanStartedAt: now,
      );

      dailyReset.add(
        DailyResetInfo(
          updatedActiveStudent: updatedActiveStudent,
          updatedPlan: updatedCurrentPlan,
        ),
      );
    }

    return PlanMaintenanceResult(
      dailyReset: dailyReset,
      plansToUpdate: plansToUpdate,
    );
  }

  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}

final planMaintenanceProvider = Provider((ref) {
  ref.listen(currentTimeProvider, (_, next) async {
    final now = next.value;
    if (now == null) return;

    await PlanMaintenanceService.runFromRef(ref);
  });
});

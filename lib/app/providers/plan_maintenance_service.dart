import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/app/providers/plan_maintenance_provider.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/hall/logic/floors_layout_provider.dart';
import 'package:study_hall_management/features/home/logic/active_students_profiles_provider.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';
import 'package:study_hall_management/features/splash_screen/states/app_startup_load_provider.dart';
import 'package:study_hall_management/features/students/logic/student_repo.dart';
import 'package:study_hall_management/features/students/logic/students_ids_with_plans_provider.dart';
import 'package:study_hall_management/features/students/logic/students_profiles_provider.dart';

class PlanMaintenanceService {
  static Future<void> run({
    required StudentRepo notifier,
    required List<ActiveStudentProfile> activeStudentsProfile,
    required DateTime now,
    required Future<void> Function() resetInactivePlans,
  }) async {
    final result = PlanMaintenance.checkPlans(
      activeStudentsProfile: activeStudentsProfile,
      now: now,
    );

    final students = result.dailyReset
        .map((e) => e.updatedActiveStudent)
        .toList();

    final plansToUpdate = result.dailyReset.map((e) => e.updatedPlan).toList();

    if (result.dailyReset.isNotEmpty) {
      await notifier.dailyResetManySessions(
        students: students,
        plansToUpdate: plansToUpdate,
      );
    }

    if (result.plansToUpdate.isNotEmpty) {
      await notifier.updateManyStudentPlans(
        plansToUpdate: result.plansToUpdate,
      );
    }

    await resetInactivePlans();
  }

  static Future<void> runFromWidgetRef(
    WidgetRef ref, {
    bool doInvalidate = true,
  }) async {
    await _run(ref: ref, doInvalidate: doInvalidate);
  }

  static Future<void> runFromRef(Ref ref, {bool doInvalidate = false}) async {
    await _run(ref: ref, doInvalidate: doInvalidate);
  }

  static Future<void> _run({
    required dynamic ref,
    required bool doInvalidate,
  }) async {
    if (doInvalidate) {
      ref.invalidate(studentsIdsWithPlansProvider);
      ref.invalidate(studentsProfilesProvider);
      ref.invalidate(studentsProfilesMapProvider);
      ref.invalidate(floorsLayoutProvider);
      ref.invalidate(seatsLocationLookupProvider);
      ref.invalidate(activeStudentsProfilesProvider);
    }

    final profiles = await ref.watch(activeStudentsProfilesProvider.future);

    await run(
      notifier: StudentRepo(db: ref.read(db)),
      activeStudentsProfile: profiles,
      now: DateTime.now(),
      resetInactivePlans: () => ref
          .read(appStartupLoadProvider.notifier)
          .resetDailyPlansDataForInactiveStudents(),
    );
  }
}

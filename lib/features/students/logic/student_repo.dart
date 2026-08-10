import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/home/models/inactive_student_profile.dart';
import 'package:study_hall_management/features/home/states/inactive_students_profiles_provider.dart';
import 'package:study_hall_management/features/students/logic/students_ids_with_plans_provider.dart';
import 'package:study_hall_management/features/students/logic/students_profiles_provider.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';

class StudentRepo {
  const StudentRepo({required this.db});

  final AppDatabase db;

  Future<void> updateActiveStudent(ActiveStudent student) {
    return db.activeStudentsDao.updateActiveStudent(student);
  }

  Future<void> insertStudentPlan({
    required Student student,
    required StudentPlanWithFloors plan,
    bool isReactivated = false,
  }) {
    return db.studentPlansDao.insertStudentPlan(
      student: student,
      plan: plan.renewCopy,
      isReactivated: isReactivated,
    );
  }

  Future<void> updateManyStudentPlans({
    required List<StudentPlanWithFloors> plansToUpdate,
  }) {
    return db.studentPlansDao.updateManyStudentPlans(
      plansToUpdate: plansToUpdate,
    );
  }

  Future<void> updateStudentPlan(StudentPlanWithFloors plan) {
    return db.studentPlansDao.updateStudentPlan(plan: plan);
  }

  Future<void> dailyResetManySessions({
    required List<ActiveStudent> students,
    required List<StudentPlanWithFloors> plansToUpdate,
  }) {
    return db.activeStudentsDao.dailyResetManySessions(students, plansToUpdate);
  }

  Future<void> clearNoPlanStudents({required WidgetRef ref}) async {
    ref.invalidate(studentsIdsWithPlansProvider);
    ref.invalidate(studentsProfilesProvider);
    ref.invalidate(inactiveStudentsProfilesProvider);

    final List<InactiveStudentProfile> students = await ref.watch(
      inactiveStudentsProfilesProvider.future,
    );

    final List<String> studentIds = [];

    for (final student in students) {
      final areAllExpired = student.plans.every((plan) => plan.isPlanExpired);
      if (areAllExpired) {
        studentIds.add(student.student.id);
      }
    }

    await db.studentsDao.deleteStudentsById(studentIds);
  }
}

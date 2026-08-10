import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/active_students.dart';
import 'package:study_hall_management/data/db/table/floors.dart';
import 'package:study_hall_management/data/db/table/seats.dart';
import 'package:study_hall_management/data/db/table/sections.dart';
import 'package:study_hall_management/data/db/table/student_plans.dart';
import 'package:study_hall_management/data/db/table/students.dart';
import 'package:study_hall_management/data/db/table/visit_histories.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

part 'active_students_dao.g.dart';

@DriftAccessor(
  tables: [
    Students,
    ActiveStudents,
    StudentPlans,
    Floors,
    Sections,
    Seats,
    VisitLogs,
  ],
)
class ActiveStudentsDao extends DatabaseAccessor<AppDatabase>
    with _$ActiveStudentsDaoMixin {
  ActiveStudentsDao(super.db);

  Stream<List<ActiveStudent>> watchAllActiveStudents() {
    logger.log('watchAllActiveStudents');
    return select(activeStudents).watch();
  }

  Future<void> addStudent(
    Student studentData,
    ActiveStudentsCompanion student,
  ) async {
    final visitLog = VisitLogsCompanion.insert(
      studentId: student.id.value,
      actionType: StudentActionType.enter,
      studentName: studentData.name,
    );
    await transaction(() async {
      await into(visitLogs).insert(visitLog);
      await into(activeStudents).insert(student);
    });
  }

  Future<void> updateActiveStudent(ActiveStudent student) async {
    await update(activeStudents).replace(student);
  }

  Future<void> _updateManyActiveStudent(List<ActiveStudent> students) {
    return batch((batch) {
      batch.replaceAll(activeStudents, students);
    });
  }

  Future<void> dailyResetManySessions(
    List<ActiveStudent> students,
    List<StudentPlanWithFloors> plansToUpdate,
  ) async {
    await transaction(() async {
      await _updateManyActiveStudent(students);
      await this.db.studentPlansDao.updateManyStudentPlans(
        plansToUpdate: plansToUpdate,
      );
    });
  }

  Future<void> changeCurrentPlan(
    ActiveStudentProfile student,
    StudentPlanWithFloors plan,
  ) async {
    StudentPlan consumedPlan = _getStudentNewPlanWithTimeDeducted(student);

    await transaction(() async {
      await (update(studentPlans).replace(consumedPlan));
      await (update(activeStudents).replace(
        student.activeStudent.copyWith(
          currentPlanStartedAt: DateTime.now(),
          activePlanId: plan.id,
        ),
      ));
    });
  }

  Future<void> removeActiveStudent(ActiveStudentProfile student) async {
    StudentPlan studentPlanNew = _getStudentNewPlanWithTimeDeducted(student);
    final visitLog = VisitLogsCompanion.insert(
      studentId: student.activeStudent.id,
      actionType: StudentActionType.exit,
      studentName: student.student.name,
    );
    await transaction(() async {
      await (update(studentPlans).replace(studentPlanNew));
      await (into(visitLogs).insert(visitLog));
      await (delete(
        activeStudents,
      )..whereSamePrimaryKey(student.activeStudent)).go();
    });
  }

  StudentPlan _getStudentNewPlanWithTimeDeducted(ActiveStudentProfile student) {
    final studentPlanOld = student.currentPlan;
    final currentTime = DateTime.now()
        .difference(student.activeStudent.currentPlanStartedAt)
        .inMinutes;
    final studentPlanMinsRemain =
        studentPlanOld.dailyMinutesLimitLeft - currentTime;
    final markTimeAs = studentPlanMinsRemain.isNegative
        ? 0
        : studentPlanMinsRemain;
    final StudentPlan studentPlanNew = studentPlanOld.toStudentPlan.copyWith(
      dailyMinuteLeft: markTimeAs,
    );
    return studentPlanNew;
  }
}

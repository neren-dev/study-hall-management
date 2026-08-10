import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';

final floorsOccupancyRepoProvider = Provider(
  (ref) => FloorsOccupancyRepo(db: ref.read(db)),
);

class FloorsOccupancyRepo {
  const FloorsOccupancyRepo({required this.db});

  final AppDatabase db;

  Future<void> enterStudent(
    Student studentData,
    ActiveStudentsCompanion student,
  ) {
    return db.activeStudentsDao.addStudent(studentData, student);
  }

  Future<void> changeCurrentPlan(
    ActiveStudentProfile student,
    StudentPlanWithFloors plan,
  ) {
    return db.activeStudentsDao.changeCurrentPlan(student, plan);
  }

  Future<void> exitStudent(ActiveStudentProfile student) {
    return db.activeStudentsDao.removeActiveStudent(student);
  }
}

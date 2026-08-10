import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';

class InactiveStudentProfile {
  final Student student;
  final List<StudentPlanWithFloors> plans;

  InactiveStudentProfile({required this.student, required this.plans});
}

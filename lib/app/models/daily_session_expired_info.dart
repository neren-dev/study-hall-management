import 'package:study_hall_management/features/home/models/active_student_profile.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';

class DailySessionExpiredInfo {
  final ActiveStudentProfile student;
  final StudentPlanWithFloors updatedPlan;

  const DailySessionExpiredInfo({
    required this.student,
    required this.updatedPlan,
  });
}

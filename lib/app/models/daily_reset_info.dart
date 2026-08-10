import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';

class DailyResetInfo {
  final ActiveStudent updatedActiveStudent;
  final StudentPlanWithFloors updatedPlan;

  const DailyResetInfo({
    required this.updatedActiveStudent,
    required this.updatedPlan,
  });
}

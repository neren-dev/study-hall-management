import 'package:study_hall_management/app/models/daily_reset_info.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';

class PlanMaintenanceResult {
  final List<DailyResetInfo> dailyReset;
  final List<StudentPlanWithFloors> plansToUpdate;

  const PlanMaintenanceResult({
    required this.dailyReset,
    required this.plansToUpdate,
  });
}

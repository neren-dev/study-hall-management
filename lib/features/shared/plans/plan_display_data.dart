import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/plans/models/plan.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';

class PlanDisplayData {
  final String name;
  final num price;
  final List<FloorCoverage> floorCoverage;
  final int dailyInitialLimit;
  final int validityInDays;
  final DateTime? expiresAt;
  final DateTime? lastDailyResetAt;
  final int? dailyTimeLeft;

  const PlanDisplayData({
    required this.name,
    required this.price,
    required this.floorCoverage,
    required this.dailyInitialLimit,
    required this.validityInDays,
    this.expiresAt,
    this.lastDailyResetAt,
    this.dailyTimeLeft,
  });

  factory PlanDisplayData.fromPlanWithFloors(PlanWithFloors plan) =>
      PlanDisplayData(
        floorCoverage: plan.floorCoverage,
        name: plan.name,
        price: plan.price,
        dailyInitialLimit: plan.dailyMinuteLimit,
        validityInDays: plan.validityInDays,
      );

  factory PlanDisplayData.fromStudentPlanWithFloors(
    StudentPlanWithFloors plan,
  ) => PlanDisplayData(
    floorCoverage: plan.floorCoverage,
    name: plan.name,
    price: plan.price,
    dailyInitialLimit: plan.dailyMinuteLimit,
    dailyTimeLeft: plan.dailyMinutesLimitLeft,
    validityInDays: plan.validityInDays,
    expiresAt: plan.expiresAt,
    lastDailyResetAt: plan.lastDailyResetAt,
  );
}

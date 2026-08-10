import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/students.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';

class PlanWithSections {
  final Plan plan;
  final List<String> sectionIds;

  const PlanWithSections({required this.plan, required this.sectionIds});
}

class PlanWithFloors {
  final String id;
  final String name;
  final int price;
  final int validityInDays;
  final int dailyMinuteLimit;
  final List<String> sectionIds;
  final List<FloorCoverage> floorCoverage;

  const PlanWithFloors({
    required this.id,
    required this.name,
    required this.price,
    required this.validityInDays,
    required this.dailyMinuteLimit,
    required this.sectionIds,
    required this.floorCoverage,
  });

  Plan get toPlan => Plan(
    id: id,
    name: name,
    price: price,
    dailyMinuteLimit: dailyMinuteLimit,
    validityInDays: validityInDays,
  );

  StudentPlanWithFloors getStudentPlanWithFloors({required String studentId}) {
    final now = DateTime.now();

    return StudentPlanWithFloors(
      id: uuid.v4(),
      studentId: studentId,
      name: name,
      price: price,
      purchasedAt: now,
      validityInDays: validityInDays,
      dailyMinuteLimit: dailyMinuteLimit,
      sectionIds: sectionIds,
      floorCoverage: floorCoverage,
      dailyMinutesLimitLeft: dailyMinuteLimit,
      expiresAt: StudentPlanWithFloors.calculatePlanExpiry(now, validityInDays),
      lastDailyResetAt: now,
    );
  }

  PlanWithSections get toPlanWithSections =>
      PlanWithSections(plan: toPlan, sectionIds: sectionIds);
}

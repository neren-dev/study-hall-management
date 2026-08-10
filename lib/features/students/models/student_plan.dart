import 'dart:math' as math;

import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/students.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/plans/models/plan.dart';

class StudentPlanWithSections {
  final StudentPlan plan;
  final List<String> sectionIds;

  const StudentPlanWithSections({required this.plan, required this.sectionIds});

  StudentPlanWithFloors toStudentPlanWithFloors({
    required List<FloorCoverage> floorsCoverage,
  }) {
    return StudentPlanWithFloors(
      id: plan.id,
      studentId: plan.studentId,
      name: plan.planName,
      price: plan.price,
      purchasedAt: plan.purchasedAt,
      dailyMinutesLimitLeft: plan.dailyMinuteLeft,
      expiresAt: plan.expiresAt,
      lastDailyResetAt: plan.lastDailyResetAt,
      validityInDays: plan.validityInDays,
      dailyMinuteLimit: plan.dailyMinuteLimit,
      sectionIds: sectionIds,
      floorCoverage: floorsCoverage,
    );
  }
}

class StudentPlanWithFloors {
  final String id;
  final String studentId;
  final String name;
  final int price;
  final DateTime purchasedAt;
  final List<String> sectionIds;
  final List<FloorCoverage> floorCoverage;
  final int dailyMinutesLimitLeft;
  final DateTime expiresAt;
  final DateTime lastDailyResetAt;
  final int validityInDays;
  final int dailyMinuteLimit;

  const StudentPlanWithFloors({
    required this.id,
    required this.studentId,
    required this.name,
    required this.price,
    required this.purchasedAt,
    required this.sectionIds,
    required this.floorCoverage,

    required this.dailyMinutesLimitLeft,
    required this.expiresAt,
    required this.lastDailyResetAt,
    required this.validityInDays,
    required this.dailyMinuteLimit,
  });

  StudentPlanWithSections get toStudentPlanWithSections =>
      StudentPlanWithSections(plan: toStudentPlan, sectionIds: sectionIds);

  /// this changes the id to a new random uuid
  PlanWithFloors get toPlanWithFloors => PlanWithFloors(
    id: uuid.v4(),
    name: name,
    price: price,
    validityInDays: validityInDays,
    dailyMinuteLimit: dailyMinuteLimit,
    sectionIds: sectionIds,
    floorCoverage: floorCoverage,
  );

  bool get isPlanExpired => !(expiresAt.isAfter(DateTime.now()));

  bool get isSessionExpired => dailyMinutesLimitLeft <= 0;

  StudentPlan get toStudentPlan => StudentPlan(
    id: id,
    planName: name,
    studentId: studentId,
    dailyMinuteLeft: dailyMinutesLimitLeft,
    validityInDays: validityInDays,
    expiresAt: expiresAt,
    dailyMinuteLimit: dailyMinuteLimit,
    lastDailyResetAt: lastDailyResetAt,
    price: price,
    purchasedAt: purchasedAt,
  );

  PlanPurchase toPlanPurchase({
    required Student student,
    required bool isReactivated,
  }) {
    return PlanPurchase(
      studentId: studentId,
      snapshotStudentName: student.name,
      snapshotPlanName: name,
      purchasedAt: DateTime.now(),
      price: price,
      dailyMinuteLimit: dailyMinuteLimit,
      validityInDays: validityInDays,
      isReactivated: isReactivated,
    );
  }

  StudentPlanWithFloors copyWith({
    String? id,
    String? studentId,
    String? name,
    int? price,
    DateTime? purchasedAt,
    List<String>? sectionIds,
    int? dailyMinutesLimitLeft,
    DateTime? expiresAt,
    DateTime? lastDailyResetAt,
    int? validityInDays,
    int? dailyMinuteLimit,
    List<FloorCoverage>? floorCoverage,
  }) {
    return StudentPlanWithFloors(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      name: name ?? this.name,
      price: price ?? this.price,
      purchasedAt: purchasedAt ?? this.purchasedAt,
      sectionIds: sectionIds ?? this.sectionIds,
      dailyMinutesLimitLeft:
          dailyMinutesLimitLeft ?? this.dailyMinutesLimitLeft,
      expiresAt: expiresAt ?? this.expiresAt,
      lastDailyResetAt: lastDailyResetAt ?? this.lastDailyResetAt,
      validityInDays: validityInDays ?? this.validityInDays,
      dailyMinuteLimit: dailyMinuteLimit ?? this.dailyMinuteLimit,
      floorCoverage: floorCoverage ?? this.floorCoverage,
    );
  }

  /// can change based on client's requirements,
  ///
  /// currently its based on the logic that today will always be inculded in validity days,
  /// even if today is about to end in time less than [dailyMinuteLimit],
  ///
  /// e.g. [dailyMinuteLimit] is 4 hours, but currently its 10 PM & plan is bought,
  /// meaning 2 hours in today's session will be wasted from student's plan,
  /// the remaining days will continue as usual without waste from seller's side
  static DateTime calculatePlanExpiry(DateTime now, int validityInDays) =>
      DateTime(now.year, now.month, now.day + validityInDays - 1, 23, 59, 59);

  static int calculatePlanValidDaysLeft(DateTime now, DateTime validTill) {
    final today = DateTime(now.year, now.month, now.day);

    final expiryDate = DateTime(validTill.year, validTill.month, validTill.day);

    final validityDaysLeft = math.max(
      0,
      expiryDate.difference(today).inDays + 1,
    );

    return validityDaysLeft;
  }

  StudentPlanWithFloors get renewCopy {
    final now = DateTime.now();
    return copyWith(
      id: uuid.v4(),
      purchasedAt: now,
      expiresAt: StudentPlanWithFloors.calculatePlanExpiry(now, validityInDays),
      lastDailyResetAt: now,
    );
  }
}

import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/plan_purchases.dart';
import 'package:study_hall_management/data/db/table/student_plan_sections.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';

import 'package:study_hall_management/data/db/table/student_plans.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

part 'student_plans_dao.g.dart';

@DriftAccessor(tables: [StudentPlans, StudentPlanSections, PlanPurchases])
class StudentPlansDao extends DatabaseAccessor<AppDatabase>
    with _$StudentPlansDaoMixin {
  StudentPlansDao(super.db);

  Stream<List<StudentPlan>> watchAllStudentPlans() {
    logger.log('watchAllStudentPlans');
    return select(studentPlans).watch();
  }

  Stream<Map<String, List<StudentPlanWithSections>>>
  watchAllStudentPlansWithSections() {
    logger.log('watchAllPlansWithSections');
    final query = (studentPlans.select().join([
      leftOuterJoin(
        studentPlanSections,
        studentPlans.id.equalsExp(studentPlanSections.studentPlanId),
      ),
    ]));

    return query.watch().map((rows) {
      final Map<String, StudentPlanWithSections> plansMap = {};

      for (final row in rows) {
        final plan = row.readTable(studentPlans);

        final junction = row.readTableOrNull(studentPlanSections);

        final existing = plansMap[plan.id];

        if (existing != null) {
          if (junction != null) {
            existing.sectionIds.add(junction.sectionId);
          }
        } else {
          plansMap[plan.id] = StudentPlanWithSections(
            plan: plan,
            sectionIds: [?junction?.sectionId],
          );
        }
      }

      Map<String, List<StudentPlanWithSections>> studentIdsWithPlans = {};
      for (final p in plansMap.values) {
        final plansWithSections = studentIdsWithPlans.putIfAbsent(
          p.plan.studentId,
          () => [],
        );
        plansWithSections.add(p);
      }
      return studentIdsWithPlans;
    });
  }

  Future<void> insertStudentPlan({
    required Student student,
    bool isReactivated = false,
    required StudentPlanWithFloors plan,
  }) async {
    await transaction(() async {
      await batch((batch) {
        batch.insert(
          studentPlans,
          plan.toStudentPlan,
          mode: InsertMode.insertOrReplace,
        );

        batch.insertAll(
          studentPlanSections,
          plan.sectionIds.map(
            (sId) => StudentPlanSection(studentPlanId: plan.id, sectionId: sId),
          ),
          mode: InsertMode.insertOrReplace,
        );

        batch.insert(
          planPurchases,
          plan.toPlanPurchase(student: student, isReactivated: isReactivated),
        );
      });
    });
  }

  Future<void> updateManyStudentPlans({
    required List<StudentPlanWithFloors> plansToUpdate,
  }) {
    return batch((batch) {
      batch.replaceAll(studentPlans, plansToUpdate.map((p) => p.toStudentPlan));
    });
  }

  Future<void> updateStudentPlan({required StudentPlanWithFloors plan}) async {
    await transaction(() async {
      update(studentPlans).replace(plan.toStudentPlan);
    });
  }

  Future<void> deleteStudentPlan({required StudentPlan plan}) async {
    return batch((batch) {
      batch.deleteWhere(studentPlanSections, (tbl) {
        return tbl.studentPlanId.equals(plan.id);
      });
      batch.delete(studentPlans, plan);
    });
  }
}

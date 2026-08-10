import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/plans/models/plan.dart';
import 'package:study_hall_management/data/db/table/plan_sections.dart';
import 'package:study_hall_management/data/db/table/plans.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

part 'plans_dao.g.dart';

@DriftAccessor(tables: [Plans, PlanSections])
class PlansDao extends DatabaseAccessor<AppDatabase> with _$PlansDaoMixin {
  PlansDao(super.db);

  Stream<List<Plan>> watchAllPlans() {
    logger.log('watchAllPlans');
    return (plans.select()).watch();
  }

  Stream<List<PlanWithSections>> watchAllPlansWithSections() {
    logger.log('watchAllPlansWithSections');
    final query = (plans.select().join([
      leftOuterJoin(planSections, plans.id.equalsExp(planSections.planId)),
    ]));

    return query.watch().map((rows) {
      final Map<String, PlanWithSections> plansMap = {};

      for (final row in rows) {
        final plan = row.readTable(plans);

        final junction = row.readTableOrNull(planSections);

        final existing = plansMap[plan.id];

        if (existing != null) {
          if (junction != null) {
            existing.sectionIds.add(junction.sectionId);
          }
        } else {
          plansMap[plan.id] = PlanWithSections(
            plan: plan,
            sectionIds: [?junction?.sectionId],
          );
        }
      }

      return plansMap.values.toList();
    });
  }

  Future<void> insertPlan({required PlanWithSections plan}) async {
    await batch((batch) {
      batch.insert(plans, plan.plan, mode: InsertMode.insertOrReplace);
      batch.insertAll(
        planSections,
        plan.sectionIds.map(
          (sId) => PlanSection(planId: plan.plan.id, sectionId: sId),
        ),
        mode: InsertMode.insertOrReplace,
      );
    });
  }

  Future<void> deletePlan({required Plan plan}) async {
    await batch((batch) {
      batch.deleteWhere(planSections, (tbl) {
        return tbl.planId.equals(plan.id);
      });
      batch.delete(plans, plan);
    });
  }
}

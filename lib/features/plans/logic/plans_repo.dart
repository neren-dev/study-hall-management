import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/plans/models/plan.dart';

class PlansRepo {
  const PlansRepo({required this.db});

  final AppDatabase db;
  Future<void> insertPlan({required PlanWithSections plan}) {
    return db.plansDao.insertPlan(plan: plan);
  }

  Future<void> deletePlan({required Plan plan}) {
    return db.plansDao.deletePlan(plan: plan);
  }
}

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/data/db/connection/connection.dart';
import 'package:study_hall_management/features/home/data/active_students_dao.dart';
import 'package:study_hall_management/features/hall/data/floors_dao.dart';
import 'package:study_hall_management/features/plan_purchases/data/plan_purchases_dao.dart';
import 'package:study_hall_management/features/plans/data/plans_dao.dart';
import 'package:study_hall_management/features/hall/data/seats_dao.dart';
import 'package:study_hall_management/features/hall/data/sections_dao.dart';
import 'package:study_hall_management/features/students/data/student_plans_dao.dart';
import 'package:study_hall_management/features/students/data/students_dao.dart';
import 'package:study_hall_management/features/visit_logs/data/visit_logs_dao.dart';
import 'package:study_hall_management/data/db/table/active_students.dart';
import 'package:study_hall_management/data/db/table/floors.dart';
import 'package:study_hall_management/data/db/table/plan_purchases.dart';
import 'package:study_hall_management/data/db/table/plan_sections.dart';
import 'package:study_hall_management/data/db/table/plans.dart';
import 'package:study_hall_management/data/db/table/seats.dart';
import 'package:study_hall_management/data/db/table/sections.dart';
import 'package:study_hall_management/data/db/table/student_plan_sections.dart';
import 'package:study_hall_management/data/db/table/student_plans.dart';
import 'package:study_hall_management/data/db/table/visit_histories.dart';

import 'table/students.dart';

part 'app_database.g.dart';

final db = Provider((_) => AppDatabase());

@DriftDatabase(
  tables: [
    Students,
    ActiveStudents,
    StudentPlans,
    VisitLogs,
    PlanPurchases,
    PlanSections,
    StudentPlanSections,
    Plans,
    Seats,
    Sections,
    Floors,
  ],
  daos: [
    StudentsDao,
    ActiveStudentsDao,
    PlansDao,
    StudentPlansDao,
    VisitLogsDao,
    PlanPurchasesDao,
    SeatsDao,
    SectionsDao,
    FloorsDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}

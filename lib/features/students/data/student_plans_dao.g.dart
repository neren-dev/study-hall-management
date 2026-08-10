// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_plans_dao.dart';

// ignore_for_file: type=lint
mixin _$StudentPlansDaoMixin on DatabaseAccessor<AppDatabase> {
  $StudentsTable get students => attachedDatabase.students;
  $StudentPlansTable get studentPlans => attachedDatabase.studentPlans;
  $FloorsTable get floors => attachedDatabase.floors;
  $SectionsTable get sections => attachedDatabase.sections;
  $StudentPlanSectionsTable get studentPlanSections =>
      attachedDatabase.studentPlanSections;
  $PlanPurchasesTable get planPurchases => attachedDatabase.planPurchases;
  StudentPlansDaoManager get managers => StudentPlansDaoManager(this);
}

class StudentPlansDaoManager {
  final _$StudentPlansDaoMixin _db;
  StudentPlansDaoManager(this._db);
  $$StudentsTableTableManager get students =>
      $$StudentsTableTableManager(_db.attachedDatabase, _db.students);
  $$StudentPlansTableTableManager get studentPlans =>
      $$StudentPlansTableTableManager(_db.attachedDatabase, _db.studentPlans);
  $$FloorsTableTableManager get floors =>
      $$FloorsTableTableManager(_db.attachedDatabase, _db.floors);
  $$SectionsTableTableManager get sections =>
      $$SectionsTableTableManager(_db.attachedDatabase, _db.sections);
  $$StudentPlanSectionsTableTableManager get studentPlanSections =>
      $$StudentPlanSectionsTableTableManager(
        _db.attachedDatabase,
        _db.studentPlanSections,
      );
  $$PlanPurchasesTableTableManager get planPurchases =>
      $$PlanPurchasesTableTableManager(_db.attachedDatabase, _db.planPurchases);
}

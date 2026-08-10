import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/app_database.dart';

enum BackupTable {
  students,
  floors,
  sections,
  seats,
  plans,
  planSections,
  studentPlans,
  studentPlanSections,
  activeStudents,
  visitLogs,
  planPurchases,
}

enum ExtraBackupData { schemaVersion, createdAt }

extension BackupTableX on BackupTable {
  TableInfo getTable(AppDatabase db) {
    return switch (this) {
      BackupTable.students => db.students,

      BackupTable.activeStudents => db.activeStudents,

      BackupTable.studentPlans => db.studentPlans,

      BackupTable.visitLogs => db.visitLogs,

      BackupTable.planPurchases => db.planPurchases,

      BackupTable.plans => db.plans,

      BackupTable.planSections => db.planSections,

      BackupTable.studentPlanSections => db.studentPlanSections,

      BackupTable.floors => db.floors,

      BackupTable.sections => db.sections,

      BackupTable.seats => db.seats,
    };
  }

  dynamic fromJson(Map<String, dynamic> json) {
    return switch (this) {
      BackupTable.students => Student.fromJson(json),
      BackupTable.activeStudents => ActiveStudent.fromJson(json),
      BackupTable.studentPlans => StudentPlan.fromJson(json),
      BackupTable.visitLogs => VisitLog.fromJson(json),
      BackupTable.planPurchases => PlanPurchase.fromJson(json),
      BackupTable.plans => Plan.fromJson(json),
      BackupTable.planSections => PlanSection.fromJson(json),
      BackupTable.studentPlanSections => StudentPlanSection.fromJson(json),
      BackupTable.floors => Floor.fromJson(json),
      BackupTable.sections => Section.fromJson(json),
      BackupTable.seats => Seat.fromJson(json),
    };
  }

  String? firestoreDocId(Map<String, dynamic> json) {
    return switch (this) {
      BackupTable.students => json['id'] as String,
      BackupTable.floors => json['id'] as String,
      BackupTable.sections => json['id'] as String,
      BackupTable.seats => json['id'] as String,
      BackupTable.plans => json['id'] as String,
      BackupTable.studentPlans => json['id'] as String,
      BackupTable.activeStudents => json['id'] as String,

      // Firestore will generate ids
      BackupTable.planSections => null,
      BackupTable.studentPlanSections => null,
      BackupTable.visitLogs => null,
      BackupTable.planPurchases => null,
    };
  }
}

import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/table/sections.dart';
import 'package:study_hall_management/data/db/table/student_plans.dart';

class StudentPlanSections extends Table {
  TextColumn get studentPlanId => text().references(
    StudentPlans,
    #id,
    onUpdate: KeyAction.cascade,
    onDelete: KeyAction.cascade,
  )();

  TextColumn get sectionId =>
      text().references(Sections, #id, onDelete: KeyAction.restrict)();

  @override
  Set<Column> get primaryKey => {studentPlanId, sectionId};
}

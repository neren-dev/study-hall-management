import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/table/plans.dart';
import 'package:study_hall_management/data/db/table/sections.dart';

class PlanSections extends Table {
  TextColumn get planId => text().references(
    Plans,
    #id,
    onUpdate: KeyAction.cascade,
    onDelete: KeyAction.cascade,
  )();

  TextColumn get sectionId => text().references(
    Sections,
    #id,
    onUpdate: KeyAction.cascade,
    onDelete: KeyAction.cascade,
  )();

  @override
  Set<Column> get primaryKey => {planId, sectionId};
}

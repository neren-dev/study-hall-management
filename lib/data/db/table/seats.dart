import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/table/sections.dart';
import 'package:study_hall_management/data/db/table/students.dart';

class Seats extends Table {
  TextColumn get id => text().clientDefault(() => uuid.v4())();
  TextColumn get sectionId => text().references(
    Sections,
    #id,
    onUpdate: KeyAction.cascade,
    onDelete: KeyAction.cascade,
  )();

  TextColumn get name => text()();

  IntColumn get sortIndex => integer()();

  DateTimeColumn get lastUpdatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

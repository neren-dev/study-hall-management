import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/table/floors.dart';
import 'package:study_hall_management/data/db/table/students.dart';

class Sections extends Table {
  TextColumn get id => text().clientDefault(() => uuid.v4())();

  TextColumn get floorId => text().references(
    Floors,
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

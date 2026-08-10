import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/table/students.dart';

class Plans extends Table {
  TextColumn get id => text().clientDefault(() => uuid.v4())();

  TextColumn get name => text()();

  IntColumn get price => integer()();

  IntColumn get validityInDays => integer().nullable()();
  IntColumn get dailyMinuteLimit => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

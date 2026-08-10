import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/table/students.dart';

class StudentPlans extends Table {
  TextColumn get id => text().clientDefault(() => uuid.v4())();

  TextColumn get planName => text()();

  TextColumn get studentId =>
      text().references(Students, #id, onDelete: KeyAction.cascade)();

  IntColumn get dailyMinuteLeft => integer()();

  IntColumn get validityInDays => integer()();

  DateTimeColumn get expiresAt => dateTime()();

  IntColumn get dailyMinuteLimit => integer()();

  DateTimeColumn get lastDailyResetAt => dateTime()();

  IntColumn get price => integer()();

  DateTimeColumn get purchasedAt =>
      dateTime().clientDefault(() => DateTime.now())();

  @override
  Set<Column> get primaryKey => {id};
}

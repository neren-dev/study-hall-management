import 'package:drift/drift.dart';

@DataClassName('PlanPurchase')
class PlanPurchases extends Table {
  TextColumn get studentId => text()();

  TextColumn get snapshotStudentName => text()();

  TextColumn get snapshotPlanName => text()();

  DateTimeColumn get purchasedAt =>
      dateTime().clientDefault(() => DateTime.now())();

  IntColumn get validityInDays => integer()();

  IntColumn get dailyMinuteLimit => integer()();

  IntColumn get price => integer()();

  BoolColumn get isReactivated => boolean()();
}

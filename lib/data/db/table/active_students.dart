import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/table/seats.dart';
import 'package:study_hall_management/data/db/table/student_plans.dart';
import 'package:study_hall_management/data/db/table/students.dart';

class ActiveStudents extends Table {
  TextColumn get id => text().references(
    Students,
    #id,
    onUpdate: KeyAction.cascade,
    onDelete: KeyAction.restrict,
  )();

  TextColumn get activePlanId => text().references(
    StudentPlans,
    #id,
    onUpdate: KeyAction.cascade,
    onDelete: KeyAction.restrict,
  )();

  DateTimeColumn get enteredAt =>
      dateTime().clientDefault(() => DateTime.now())();

  DateTimeColumn get currentPlanStartedAt =>
      dateTime().clientDefault(() => DateTime.now())();

  TextColumn get seatId => text().references(
    Seats,
    #id,
    onUpdate: KeyAction.cascade,
    onDelete: KeyAction.restrict,
  )();

  @override
  Set<Column> get primaryKey => {id};
}

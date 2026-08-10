import 'package:drift/drift.dart';

class VisitLogs extends Table {
  TextColumn get studentId => text()();
  TextColumn get studentName => text()();
  DateTimeColumn get time => dateTime().clientDefault(() => DateTime.now())();

  TextColumn get actionType => textEnum<StudentActionType>()();
}

enum StudentActionType { enter, exit }

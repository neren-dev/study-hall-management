// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_students_dao.dart';

// ignore_for_file: type=lint
mixin _$ActiveStudentsDaoMixin on DatabaseAccessor<AppDatabase> {
  $StudentsTable get students => attachedDatabase.students;
  $StudentPlansTable get studentPlans => attachedDatabase.studentPlans;
  $FloorsTable get floors => attachedDatabase.floors;
  $SectionsTable get sections => attachedDatabase.sections;
  $SeatsTable get seats => attachedDatabase.seats;
  $ActiveStudentsTable get activeStudents => attachedDatabase.activeStudents;
  $VisitLogsTable get visitLogs => attachedDatabase.visitLogs;
  ActiveStudentsDaoManager get managers => ActiveStudentsDaoManager(this);
}

class ActiveStudentsDaoManager {
  final _$ActiveStudentsDaoMixin _db;
  ActiveStudentsDaoManager(this._db);
  $$StudentsTableTableManager get students =>
      $$StudentsTableTableManager(_db.attachedDatabase, _db.students);
  $$StudentPlansTableTableManager get studentPlans =>
      $$StudentPlansTableTableManager(_db.attachedDatabase, _db.studentPlans);
  $$FloorsTableTableManager get floors =>
      $$FloorsTableTableManager(_db.attachedDatabase, _db.floors);
  $$SectionsTableTableManager get sections =>
      $$SectionsTableTableManager(_db.attachedDatabase, _db.sections);
  $$SeatsTableTableManager get seats =>
      $$SeatsTableTableManager(_db.attachedDatabase, _db.seats);
  $$ActiveStudentsTableTableManager get activeStudents =>
      $$ActiveStudentsTableTableManager(
        _db.attachedDatabase,
        _db.activeStudents,
      );
  $$VisitLogsTableTableManager get visitLogs =>
      $$VisitLogsTableTableManager(_db.attachedDatabase, _db.visitLogs);
}

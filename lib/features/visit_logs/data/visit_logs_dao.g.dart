// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_logs_dao.dart';

// ignore_for_file: type=lint
mixin _$VisitLogsDaoMixin on DatabaseAccessor<AppDatabase> {
  $VisitLogsTable get visitLogs => attachedDatabase.visitLogs;
  VisitLogsDaoManager get managers => VisitLogsDaoManager(this);
}

class VisitLogsDaoManager {
  final _$VisitLogsDaoMixin _db;
  VisitLogsDaoManager(this._db);
  $$VisitLogsTableTableManager get visitLogs =>
      $$VisitLogsTableTableManager(_db.attachedDatabase, _db.visitLogs);
}

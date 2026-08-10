// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'floors_dao.dart';

// ignore_for_file: type=lint
mixin _$FloorsDaoMixin on DatabaseAccessor<AppDatabase> {
  $FloorsTable get floors => attachedDatabase.floors;
  FloorsDaoManager get managers => FloorsDaoManager(this);
}

class FloorsDaoManager {
  final _$FloorsDaoMixin _db;
  FloorsDaoManager(this._db);
  $$FloorsTableTableManager get floors =>
      $$FloorsTableTableManager(_db.attachedDatabase, _db.floors);
}

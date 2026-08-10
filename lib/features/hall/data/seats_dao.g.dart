// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seats_dao.dart';

// ignore_for_file: type=lint
mixin _$SeatsDaoMixin on DatabaseAccessor<AppDatabase> {
  $FloorsTable get floors => attachedDatabase.floors;
  $SectionsTable get sections => attachedDatabase.sections;
  $SeatsTable get seats => attachedDatabase.seats;
  SeatsDaoManager get managers => SeatsDaoManager(this);
}

class SeatsDaoManager {
  final _$SeatsDaoMixin _db;
  SeatsDaoManager(this._db);
  $$FloorsTableTableManager get floors =>
      $$FloorsTableTableManager(_db.attachedDatabase, _db.floors);
  $$SectionsTableTableManager get sections =>
      $$SectionsTableTableManager(_db.attachedDatabase, _db.sections);
  $$SeatsTableTableManager get seats =>
      $$SeatsTableTableManager(_db.attachedDatabase, _db.seats);
}

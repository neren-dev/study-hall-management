import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/seats.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

part 'seats_dao.g.dart';

@DriftAccessor(tables: [Seats])
class SeatsDao extends DatabaseAccessor<AppDatabase> with _$SeatsDaoMixin {
  SeatsDao(super.db);

  Stream<List<Seat>> watchAllSeats() {
    logger.log('watchAllSeats');
    return (select(
      seats,
    )..orderBy([(t) => OrderingTerm(expression: t.sortIndex)])).watch();
  }

  Future<void> insert(SeatsCompanion seat) async {
    await into(seats).insert(seat);
  }

  Future<void> insertMany(List<Seat> seatList) async {
    return batch((batch) => batch.insertAll(seats, seatList));
  }

  Future<void> updateSeat(Seat seat) async {
    await update(seats).replace(seat);
  }

  Future<void> updateManySeats(List<Seat> seatsToUpdate) async {
    await batch((batch) {
      batch.replaceAll(seats, seatsToUpdate);
    });
  }

  Future<void> deleteSeat(Seat seat) async {
    await (delete(seats)..whereSamePrimaryKey(seat)).go();
  }
}

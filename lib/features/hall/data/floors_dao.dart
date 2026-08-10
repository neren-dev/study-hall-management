import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/floors.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';

part 'floors_dao.g.dart';

@DriftAccessor(tables: [Floors])
class FloorsDao extends DatabaseAccessor<AppDatabase> with _$FloorsDaoMixin {
  FloorsDao(super.db);

  Future<void> insert(FloorsCompanion floor) async {
    await into(floors).insert(floor);
  }

  Future<void> updateFloor(Floor floor) async {
    await update(floors).replace(floor);
  }

  Future<void> updateManyFloors(List<Floor> floorsToUpdate) async {
    await batch((batch) {
      batch.replaceAll(floors, floorsToUpdate);
    });
  }

  Future<void> deleteFloor(FloorLayout fws) async {
    await (delete(floors)..whereSamePrimaryKey(fws.floor)).go();
  }
}

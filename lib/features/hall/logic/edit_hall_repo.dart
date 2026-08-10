import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/students.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';

final editHallRepoProvider = Provider((ref) => EditHallRepo(db: ref.read(db)));

class EditHallRepo {
  const EditHallRepo({required this.db});

  final AppDatabase db;

  Future<void> addFloor({
    required List<FloorLayout> floorsLayout,
    required String floorName,
  }) async {
    final sortIndex =
        _getLastSortIndex(
          items: floorsLayout.map((floorLayout) => floorLayout.floor).toList(),
          getSortIndex: (item) => item.sortIndex,
        ) +
        1;

    final floor = FloorsCompanion.insert(
      name: floorName,
      sortIndex: sortIndex,
      lastUpdatedAt: DateTime.now(),
    );

    await db.floorsDao.insert(floor);
  }

  Future<void> updateFloor(Floor floor) async {
    await db.floorsDao.updateFloor(floor);
  }

  Future<void> updateManyFloors(List<Floor> floorsToUpdate) async {
    final updatedFloors = floorsToUpdate.asMap().entries.map((entry) {
      return entry.value.copyWith(sortIndex: entry.key);
    }).toList();

    await db.floorsDao.updateManyFloors(updatedFloors);
  }

  Future<void> deleteFloor(FloorLayout floor) async {
    await db.floorsDao.deleteFloor(floor);
  }

  Future<void> addSection({
    required String sectionName,
    required FloorLayout floorLayout,
  }) async {
    final sortIndex =
        _getLastSortIndex(
          items: floorLayout.sections
              .map((sectionLayout) => sectionLayout.section)
              .toList(),
          getSortIndex: (item) => item.sortIndex,
        ) +
        1;

    final section = SectionsCompanion.insert(
      floorId: floorLayout.floor.id,
      name: sectionName,
      sortIndex: sortIndex,
      lastUpdatedAt: DateTime.now(),
    );

    await db.sectionsDao.insert(section);
  }

  Future<void> updateSection(Section section) async {
    await db.sectionsDao.updateSection(section);
  }

  Future<void> updateManySections(List<Section> sectionsToUpdate) async {
    final updatedSections = sectionsToUpdate.asMap().entries.map((entry) {
      return entry.value.copyWith(sortIndex: entry.key);
    }).toList();

    await db.sectionsDao.updateManySections(updatedSections);
  }

  Future<void> deleteSection(SectionLayout section) async {
    await db.sectionsDao.deleteSection(section);
  }

  /// this is important because on deletion of any seat, other remaining seats' sort index will not change,
  /// so using seats.length will not give correct result
  int _getLastSortIndex<T>({
    required List<T> items,
    required int Function(T item) getSortIndex,
  }) {
    if (items.isEmpty) return 0;

    return items.map(getSortIndex).reduce(max);
  }

  Future<void> addSeat({
    required String seatName,
    required SectionLayout sectionLayout,
  }) async {
    final sortIndex =
        _getLastSortIndex(
          items: sectionLayout.seats,
          getSortIndex: (item) => item.sortIndex,
        ) +
        1;

    final seat = SeatsCompanion.insert(
      sectionId: sectionLayout.section.id,
      name: seatName,
      sortIndex: sortIndex,
      lastUpdatedAt: DateTime.now(),
    );

    await db.seatsDao.insert(seat);
  }

  Future<void> addManySeats({
    required String prefix,
    required SectionLayout sectionLayout,
    required int count,
  }) async {
    final currentLastSortIndex = _getLastSortIndex(
      items: sectionLayout.seats,
      getSortIndex: (item) => item.sortIndex,
    );

    final List<Seat> seats = List.generate(count, (index) {
      final seatNumber = (index + 1).toString().padLeft(
        count.toString().length,
        '0',
      );

      final now = DateTime.now();

      return Seat(
        id: uuid.v4(),
        sectionId: sectionLayout.section.id,
        name: '$prefix$seatNumber',
        sortIndex: currentLastSortIndex + index + 1,
        lastUpdatedAt: now,
      );
    });

    await db.seatsDao.insertMany(seats);
  }

  Future<void> updateSeat(Seat seat) async {
    await db.seatsDao.updateSeat(seat);
  }

  Future<void> updateManySeats(List<Seat> seatsToUpdate) async {
    final updatedSeats = seatsToUpdate.asMap().entries.map((entry) {
      return entry.value.copyWith(sortIndex: entry.key);
    }).toList();
    await db.seatsDao.updateManySeats(updatedSeats);
  }

  Future<void> deleteSeat(Seat seat) async {
    await db.seatsDao.deleteSeat(seat);
  }
}

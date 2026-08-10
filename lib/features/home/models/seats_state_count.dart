import 'package:study_hall_management/features/hall/models/hall_data.dart';

class SeatsStateCount {
  final int totalSeats;
  final int totalOccupiedSeats;
  final int validOccupiedSeats;
  final int expiredOccupiedSeats;
  final int emptySeats;

  const SeatsStateCount({
    required this.totalSeats,
    required this.totalOccupiedSeats,
    required this.validOccupiedSeats,
    required this.expiredOccupiedSeats,
    required this.emptySeats,
  });
}

SeatsStateCount getSeatsStateCount(List<FloorOccupancy> floorsOccupancy) {
  int totalSeats = 0;
  int validOccupiedSeats = 0;
  int expiredOccupiedSeats = 0;

  for (final floorOccupancy in floorsOccupancy) {
    for (final sectionOccupancy in floorOccupancy.sections) {
      for (final seatOccupancy in sectionOccupancy.seatsOccupancy) {
        totalSeats++;
        final student = seatOccupancy.student;
        if (student == null) {
          continue;
        }
        if (student.currentPlan.isPlanExpired ||
            student.currentPlan.isSessionExpired) {
          expiredOccupiedSeats++;
        } else {
          validOccupiedSeats++;
        }
      }
    }
  }

  return SeatsStateCount(
    totalSeats: totalSeats,
    totalOccupiedSeats: validOccupiedSeats + expiredOccupiedSeats,
    validOccupiedSeats: validOccupiedSeats,
    expiredOccupiedSeats: expiredOccupiedSeats,
    emptySeats: totalSeats - (validOccupiedSeats + expiredOccupiedSeats),
  );
}

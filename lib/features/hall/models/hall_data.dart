import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';

/// Physical hall structure containing floors, sections, and seats.
class FloorLayout {
  final Floor floor;
  final List<SectionLayout> sections;

  const FloorLayout({required this.floor, required this.sections});
}

/// A section and the seats that belong to it.
class SectionLayout {
  final Section section;
  final List<Seat> seats;

  const SectionLayout({required this.section, required this.seats});
}

/// Sections covered by a plan within a floor.
class FloorCoverage {
  final Floor floor;
  final List<Section> sections;

  const FloorCoverage({required this.floor, required this.sections});
}

/// Current hall occupancy, including seat assignments for students.
class FloorOccupancy {
  final Floor floor;
  final List<SectionOccupancy> sections;

  const FloorOccupancy({required this.floor, required this.sections});
}

/// A section and the seat assignments within it.
class SectionOccupancy {
  final Section section;
  final List<SeatOccupancy> seatsOccupancy;

  const SectionOccupancy({required this.section, required this.seatsOccupancy});
}

/// Assignment of a seat to its currently active student, if any.
class SeatOccupancy {
  final Seat seat;

  final ActiveStudentProfile? student;

  const SeatOccupancy({required this.seat, this.student});
}

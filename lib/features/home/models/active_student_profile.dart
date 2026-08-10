import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';
import 'package:study_hall_management/features/home/models/inactive_student_profile.dart';

class ActiveStudentProfile {
  final Student student;
  final ActiveStudent activeStudent;
  final StudentPlanWithFloors currentPlan;
  final List<StudentPlanWithFloors> plans;
  final SeatLocation location;

  ActiveStudentProfile({
    required this.student,
    required this.activeStudent,
    required this.plans,
    required this.currentPlan,
    required this.location,
  });

  InactiveStudentProfile toInactiveStudent() =>
      InactiveStudentProfile(student: student, plans: plans);
}

class ActiveStudentLocation {
  final Floor floor;
  final Section section;
  final Seat seat;
  final ActiveStudentProfile student;

  const ActiveStudentLocation({
    required this.floor,
    required this.section,
    required this.seat,
    required this.student,
  });
}

class SeatLocation {
  final Floor floor;
  final Section section;
  final Seat seat;

  const SeatLocation({
    required this.floor,
    required this.section,
    required this.seat,
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';
import 'package:study_hall_management/features/home/widgets/seat_card/seat_grid_card.dart';
import 'package:study_hall_management/features/home/widgets/seat_card/seat_status_label.dart';
import 'package:study_hall_management/features/home/widgets/seat_card/student_name_label.dart';
import 'package:study_hall_management/features/home/widgets/student_menu.dart';

class EditStudentOnSeatGridItem extends ConsumerStatefulWidget {
  const EditStudentOnSeatGridItem({
    super.key,
    required this.seat,
    required this.student,
    required this.sectionId,
  });
  final Seat seat;
  final ActiveStudentProfile student;
  final String sectionId;

  @override
  ConsumerState<EditStudentOnSeatGridItem> createState() =>
      _EditStudentOnSeatGridItemState();
}

class _EditStudentOnSeatGridItemState
    extends ConsumerState<EditStudentOnSeatGridItem> {
  @override
  Widget build(BuildContext context) {
    final ActiveStudentProfile studentData = widget.student;
    final Seat seat = widget.seat;
    final Student student = studentData.student;

    final isExpired =
        studentData.currentPlan.isPlanExpired ||
        studentData.currentPlan.isSessionExpired;

    return StudentMenu(
      student: studentData,
      sectionId: widget.sectionId,
      child: (controller) {
        return SeatGridCard(
          controller: controller,
          seatName: seat.name,
          borderColor: isExpired ? Colors.orange : Colors.blue,
          children: [
            StudentNameLabel(name: student.name),
            if (studentData.currentPlan.isPlanExpired)
              SeatStatusLabel.planExpired()
            else if (studentData.currentPlan.isSessionExpired)
              SeatStatusLabel.sessionExpired()
            else
              SeatStatusLabel.occupied(),
          ],
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/home/widgets/activate_student_dialog.dart';
import 'package:study_hall_management/features/home/widgets/seat_card/seat_grid_card.dart';
import 'package:study_hall_management/features/home/widgets/seat_card/seat_status_label.dart';

class AddStudentOnSeatGridItem extends ConsumerStatefulWidget {
  const AddStudentOnSeatGridItem({
    super.key,
    required this.seat,
    required this.sectionId,
  });
  final Seat seat;
  final String sectionId;

  @override
  ConsumerState<AddStudentOnSeatGridItem> createState() =>
      _AddStudentOnSeatGridItemState();
}

class _AddStudentOnSeatGridItemState
    extends ConsumerState<AddStudentOnSeatGridItem> {
  Seat get seat => widget.seat;
  String get sectionId => widget.sectionId;
  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      menuChildren: [
        MenuItemButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return ActivateStudentDialog(seat: seat, sectionId: sectionId);
              },
            );
          },

          child: const Text('Add Student'),
        ),
      ],
      builder: (context, controller, _) {
        return SeatGridCard(
          controller: controller,
          seatName: seat.name,
          borderColor: Colors.green,
          children: [SeatStatusLabel.available()],
        );
      },
    );
  }
}

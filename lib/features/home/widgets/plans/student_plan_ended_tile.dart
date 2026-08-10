import 'package:flutter/material.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';

class StudentPlanEndedTile extends StatelessWidget {
  const StudentPlanEndedTile({super.key, required this.student});

  static TextSpan boldTextSpan(String text) => TextSpan(
    text: text,
    style: TextStyle(fontWeight: FontWeight.bold),
  );

  final ActiveStudentProfile student;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(student.student.name),
      subtitle: Text.rich(
        TextSpan(
          children: [
            boldTextSpan('Floor : '),
            TextSpan(text: student.location.floor.name),
            boldTextSpan(', Section : '),
            TextSpan(text: student.location.section.name),
            boldTextSpan(', Seat : '),
            TextSpan(text: student.location.seat.name),
          ],
        ),
        maxLines: 6,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

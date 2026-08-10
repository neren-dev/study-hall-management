import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/features/students/widgets/add_student_dialog.dart';

class StudentsFAB extends StatelessWidget {
  const StudentsFAB({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      tooltip: 'Add Student',
      heroTag: 'Students FAB',
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) => const AddStudentDialog(),
        );
      },
      child: const Icon(AppIcons.add),
    );
  }
}

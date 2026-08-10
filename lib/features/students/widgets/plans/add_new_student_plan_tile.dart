import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/students/widgets/plans/add_student_plan_dialog.dart';

class AddNewStudentPlanTile extends StatelessWidget {
  const AddNewStudentPlanTile({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: const Icon(AppIcons.addBoxRounded, color: Colors.blue),
        shape: const RoundedRectangleBorder(
          side: BorderSide(color: Colors.blue),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        title: const Text('Add New', style: TextStyle(color: Colors.blue)),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => AddStudentPlanDialog(student: student),
          );
        },
      ),
    );
  }
}

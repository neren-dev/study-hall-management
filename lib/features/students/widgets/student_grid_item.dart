import 'package:flutter/material.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/features/home/models/inactive_student_profile.dart';
import 'package:study_hall_management/features/students/widgets/plans/student_plans_view.dart';
import 'package:study_hall_management/features/students/widgets/student_profile_dialog.dart';

class StudentGridItem extends StatelessWidget {
  const StudentGridItem({super.key, required this.inactiveStudent});

  final InactiveStudentProfile inactiveStudent;

  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      menuChildren: [
        MenuItemButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return StudentProfileDialog(
                  studentId: inactiveStudent.student.id,
                );
              },
            );
          },
          child: const Text('View Profile'),
        ),
        MenuItemButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return AppCommonDialog(
                  children: [
                    AppDialogTitle(
                      title: '${inactiveStudent.student.name}\'s Plans',
                    ),
                    StudentPlansView(student: inactiveStudent.student),
                  ],
                );
              },
            );
          },
          child: const Text('View Plans'),
        ),
      ],

      builder: (context, controller, _) {
        return Padding(
          padding: const EdgeInsets.all(8),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                side: BorderSide(color: Colors.blue.withAlpha(220), width: 2),
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
            onPressed: () {
              if (controller.isOpen) {
                controller.close();
              } else {
                controller.open();
              }
            },
            child: Text(
              inactiveStudent.student.name,
              style: TextStyle(color: Colors.blue),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        );
      },
    );
  }
}

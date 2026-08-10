import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';
import 'package:study_hall_management/features/home/logic/floors_occupancy_repo.dart';
import 'package:study_hall_management/features/home/widgets/select_student_to_activate_dialog.dart';
import 'package:study_hall_management/core/widgets/texts/text_rich_bold_normal.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';
import 'package:study_hall_management/features/home/models/inactive_student_profile.dart';
import 'package:study_hall_management/features/students/widgets/plans/student_plans_view.dart';

class ActivateStudentDialog extends ConsumerStatefulWidget {
  const ActivateStudentDialog({
    super.key,
    required this.seat,
    required this.sectionId,
  });

  final Seat seat;
  final String sectionId;

  @override
  ConsumerState<ActivateStudentDialog> createState() =>
      _ActivateStudentDialogState();
}

class _ActivateStudentDialogState extends ConsumerState<ActivateStudentDialog> {
  InactiveStudentProfile? student;

  StudentPlanWithFloors? plan;

  @override
  Widget build(BuildContext context) {
    return AppCommonDialog(
      children: [
        ListTile(
          shape: const RoundedRectangleBorder(
            side: BorderSide(),
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          title: Text(student?.student.name ?? 'Select Student'),
          onTap: () async {
            final result = await showDialog(
              context: context,
              builder: (context) {
                return const SelectStudentToActivateDialog();
              },
            );
            if (result is InactiveStudentProfile) {
              setState(() {
                student = result;
                plan = null;
              });
            }
          },
        ),
        ...[
          if (student != null)
            ListTile(
              shape: const RoundedRectangleBorder(
                side: BorderSide(),
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
              title: Text(plan?.name ?? 'Select Plan'),
              subtitle: plan == null
                  ? null
                  : TextRichBoldNormal(
                      maxLines: 3,
                      boldText: 'Time Left : ',
                      normalText: formatMinutes(plan!.dailyMinutesLimitLeft),
                    ),

              onTap: () async {
                final result = await showDialog(
                  context: context,
                  builder: (context) {
                    return AppCommonDialog(
                      children: [
                        const AppDialogTitle(title: 'Select Plan.'),
                        StudentPlansView(
                          student: student!.student,
                          sectionId: widget.sectionId,
                        ),
                      ],
                    );
                  },
                );
                if (result is StudentPlanWithFloors) {
                  setState(() {
                    plan = result;
                  });
                }
              },
            ),
        ],
        ListTile(
          title: const Text('Confirm'),
          enabled: plan != null && student != null,
          tileColor: Colors.green,
          textColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),

          onTap: () async {
            await ref
                .read(floorsOccupancyRepoProvider)
                .enterStudent(
                  student!.student,
                  ActiveStudentsCompanion.insert(
                    id: student!.student.id,
                    activePlanId: plan!.id,
                    seatId: widget.seat.id,
                  ),
                );
            if (context.mounted) {
              Navigator.pop(context);
            }
          },
        ),
      ],
    );
  }
}

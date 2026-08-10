import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';
import 'package:study_hall_management/app/providers/current_time_provider.dart';
import 'package:study_hall_management/features/home/logic/floors_occupancy_repo.dart';
import 'package:study_hall_management/features/home/widgets/plans/change_current_plan_dialog.dart';
import 'package:study_hall_management/features/settings/widgets/group_title.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';
import 'package:study_hall_management/core/widgets/texts/text_rich_bold_normal.dart';
import 'package:study_hall_management/features/students/widgets/student_profile_dialog.dart';

class StudentMenu extends ConsumerWidget {
  const StudentMenu({
    super.key,
    required this.student,
    required this.child,
    required this.sectionId,
  });
  final Widget Function(MenuController) child;
  final String sectionId;
  final ActiveStudentProfile student;

  @override
  Widget build(BuildContext context, ref) {
    final currentPlan = student.currentPlan;
    final activeStudent = student.activeStudent;

    final now = ref.watch(currentTimeProvider).value ?? DateTime.now();

    return MenuAnchor(
      builder: (_, controller, _) {
        return child(controller);
      },
      menuChildren: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: SubmenuButton(
            style: SubmenuButton.styleFrom(shape: commonTileBorder(context)),
            menuChildren: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: MenuItemButton(
                  style: MenuItemButton.styleFrom(
                    shape: commonTileBorder(context),
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return ChangeCurrentPlanDialog(
                          sectionId: sectionId,
                          studentId: activeStudent.id,
                        );
                      },
                    );
                  },
                  child: const Text('Change'),
                ),
              ),
            ],
            child: ListTile(
              title: TextRichBoldNormal(
                boldText: 'Current Plan : ',
                normalText: currentPlan.name,
                maxLines: 1,
              ),
              subtitle: Builder(
                builder: (context) {
                  final minsRemain =
                      (Duration(minutes: currentPlan.dailyMinutesLimitLeft) -
                      now.difference(activeStudent.currentPlanStartedAt));
                  final int minsRemainInt = minsRemain.isNegative
                      ? const Duration().inMinutes
                      : minsRemain.inMinutes;
                  return TextRichBoldNormal(
                    boldText: 'Time Left : ',
                    normalText: formatMinutes(minsRemainInt),
                  );
                },
              ),
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(8.0),
          child: MenuItemButton(
            style: MenuItemButton.styleFrom(shape: commonTileBorder(context)),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) =>
                    StudentProfileDialog(studentId: activeStudent.id),
              );
            },
            child: const Text('Student\'s Profile'),
          ),
        ),

        /* TODO
        MenuItemButton(
          leadingIcon: const Icon(AppIcons.changeCircle),
          onPressed: () {
            showInfoSnackbar(message: 'Does Nothing');
            // showDialog(
            //   context: context,
            //   builder: (context) {
            //     return;
            //   },
            // );
          },
          child: const Text('Change Seat'),
        ),
      */
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: MenuItemButton(
            style: MenuItemButton.styleFrom(
              shape: commonTileBorder(context),
              // .copyWith(side: BorderSide(color: Colors.white70)),
              backgroundColor: Colors.red,
            ),
            onPressed: () {
              ref.read(floorsOccupancyRepoProvider).exitStudent(student);
            },
            leadingIcon: const Icon(AppIcons.exitToApp, color: Colors.white70),
            child: const Text(
              'Exit Student',
              style: TextStyle(inherit: false, color: Colors.white70),
            ),
          ),
        ),
      ],
    );
  }
}

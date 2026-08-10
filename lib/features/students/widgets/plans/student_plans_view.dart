import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/buttons/elevated.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading_widget.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/shared/plans/plan_display_data.dart';
import 'package:study_hall_management/features/shared/plans/plan_info_dialog.dart';
import 'package:study_hall_management/features/students/logic/students_profiles_provider.dart';
import 'package:study_hall_management/app/providers/current_time_provider.dart';
import 'package:study_hall_management/core/widgets/texts/error.dart';
import 'package:study_hall_management/core/widgets/texts/no_data_found.dart';
import 'package:study_hall_management/features/home/models/inactive_student_profile.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';
import 'package:study_hall_management/features/students/widgets/plans/add_new_student_plan_tile.dart';
import 'package:study_hall_management/features/students/widgets/plans/plan_reactivate_dialog.dart';
import 'package:study_hall_management/features/shared/plans/plan_button.dart';

class StudentPlansView extends ConsumerWidget {
  const StudentPlansView({
    super.key,
    this.sectionId,
    required this.student,
    this.selectedPlanId,
    this.planToHide,
    this.onPlanSelected,
  });

  /// section id is being used to know if any function is required on plan or not
  final String? sectionId;
  final Student student;
  final String? selectedPlanId;
  final String? planToHide;
  final void Function(StudentPlanWithFloors plan)? onPlanSelected;

  static const notAvailableForThisSectionText = Text(
    'Not available for this section',
    style: TextStyle(color: Colors.red),
  );

  @override
  Widget build(BuildContext context, ref) {
    ref.watch(currentTimeProvider);

    final studentsProfilesStream = ref.watch(studentsProfilesProvider);

    final List<Widget> body = studentsProfilesStream.when(
      data: (studentsProfiles) {
        final InactiveStudentProfile? studentProfile = studentsProfiles
            .where(
              (inactiveStudentProfile) =>
                  inactiveStudentProfile.student.id == student.id,
            )
            .firstOrNull;
        if (studentProfile == null) {
          return const [CustomErrorWidget(error: 'Student not found.', st: '')];
        }

        final validPlans = studentProfile.plans.where((p) => !p.isPlanExpired);

        final expiredPlans = studentProfile.plans.where((p) => p.isPlanExpired);

        final (validPlanButtons, expiredPlanButtons) = getStudentPlanButtons(
          sectionId: sectionId,
          studentProfile: studentProfile,
          selectedPlanId: selectedPlanId,
          planToHide: planToHide,
          onPlanSelected: onPlanSelected,
          context: context,
        );

        return [
          ...[
            if (validPlans.isEmpty && expiredPlans.isNotEmpty)
              const NoDataFoundText(text: 'No valid plans available.'),
            if (validPlans.isEmpty && expiredPlans.isEmpty)
              const NoDataFoundText(text: 'No plans available.'),
          ],
          ...validPlanButtons,
          if (expiredPlans.isNotEmpty)
            ExpansionTile(
              initiallyExpanded: true,
              title: const Text('Expired Plans'),
              children: expiredPlanButtons,
            ),
        ];
      },
      error: (error, stackTrace) => [
        CustomErrorWidget(error: error, st: stackTrace),
      ],
      loading: () => const [LoadingWidget()],
    );

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AddNewStudentPlanTile(student: student),

        ...body,
      ],
    );
  }
}

/// returns `(List<PlanButton> validPlanButtons, List<PlanButton> expiredPlanButtons)`
(List<PlanButton>, List<PlanButton>) getStudentPlanButtons({
  required String? sectionId,
  required String? selectedPlanId,
  required String? planToHide,

  required InactiveStudentProfile studentProfile,
  required BuildContext context,
  void Function(StudentPlanWithFloors plan)? onPlanSelected,
}) {
  final List<PlanButton> validPlanButtons = [];
  final List<PlanButton> expiredPlanButtons = [];

  for (final studentPlanWithFloors in studentProfile.plans) {
    if (studentPlanWithFloors.id == planToHide) {
      continue;
    }

    final bool? isInSection = sectionId == null
        ? null
        : studentPlanWithFloors.sectionIds.contains(sectionId);

    final planWidget = PlanButton(
      extraWidgets: [
        if (isInSection == false)
          StudentPlansView.notAvailableForThisSectionText,
        if (!studentPlanWithFloors.isPlanExpired &&
            studentPlanWithFloors.isSessionExpired)
          const Text('Session Expired', style: TextStyle(color: Colors.red)),
      ],
      planDisplayData: PlanDisplayData.fromStudentPlanWithFloors(
        studentPlanWithFloors,
      ),
      actions: studentPlanWithFloors.isPlanExpired
          ? PlanButtonActions(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return PlanInfoDialog(
                      planDisplayData:
                          PlanDisplayData.fromStudentPlanWithFloors(
                            studentPlanWithFloors,
                          ),
                      btn: FilledButton(
                        onPressed: () {
                          Navigator.pop(context);
                          showDialog(
                            context: context,
                            builder: (context) {
                              return ReactivatePlanDialog(
                                student: studentProfile.student,
                                studentPlanWithFloors: studentPlanWithFloors,
                              );
                            },
                          );
                        },
                        style: AppElevatedButton.confirmTheme(),
                        child: const Text('Reactivate Plan'),
                      ),
                    );
                  },
                );
              },
            )
          : PlanButtonActions(
              isSelected: selectedPlanId == studentPlanWithFloors.id,
              onPressed:
                  (isInSection) == true &&
                      !studentPlanWithFloors.isSessionExpired
                  ? () {
                      if (onPlanSelected != null) {
                        onPlanSelected(studentPlanWithFloors);
                      } else {
                        Navigator.pop(context, studentPlanWithFloors);
                      }
                    }
                  : null,
              onLongPress:
                  (isInSection == null) ||
                      (isInSection == true &&
                          !studentPlanWithFloors.isSessionExpired)
                  ? () {
                      showDialog(
                        context: context,
                        builder: (_) => PlanInfoDialog(
                          planDisplayData:
                              PlanDisplayData.fromStudentPlanWithFloors(
                                studentPlanWithFloors,
                              ),
                        ),
                      );
                    }
                  : null,
            ),
    );
    if (studentPlanWithFloors.isPlanExpired) {
      expiredPlanButtons.add(planWidget);
    } else {
      validPlanButtons.add(planWidget);
    }
  }

  return (validPlanButtons, expiredPlanButtons);
}

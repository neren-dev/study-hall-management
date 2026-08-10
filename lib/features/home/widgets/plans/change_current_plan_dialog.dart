import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/buttons/elevated.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';
import 'package:study_hall_management/features/home/logic/active_students_profiles_provider.dart';
import 'package:study_hall_management/app/providers/current_time_provider.dart';
import 'package:study_hall_management/features/home/logic/floors_occupancy_repo.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';
import 'package:study_hall_management/core/widgets/texts/error.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading.dart';
import 'package:study_hall_management/features/students/widgets/plans/student_plans_view.dart';

class ChangeCurrentPlanDialog extends ConsumerStatefulWidget {
  const ChangeCurrentPlanDialog({
    super.key,
    required this.sectionId,
    required this.studentId,
  });

  /// section id is being used to know if any function is required on plan or not
  final String sectionId;
  final String studentId;

  static const notAvailableForThisSectionText = Text(
    'Not available for this section',
    style: TextStyle(color: Colors.red),
  );

  @override
  ConsumerState<ChangeCurrentPlanDialog> createState() =>
      _ChangeCurrentPlanDialogState();
}

class _ChangeCurrentPlanDialogState
    extends ConsumerState<ChangeCurrentPlanDialog> {
  bool _isSaving = false;
  StudentPlanWithFloors? _selectedPlan;

  void changeSelectedPlan(StudentPlanWithFloors p) {
    setState(() {
      _selectedPlan = p;
    });
  }

  void changeIsSaving(bool value) {
    setState(() {
      _isSaving = value;
    });
  }

  Future<void> onConfirm(ActiveStudentProfile currentStudent) async {
    if (_isSaving) {
      return;
    }
    if (_selectedPlan == null) {
      showInfoSnackbar(message: 'Please select a plan first.');
      return;
    }

    try {
      changeIsSaving(true);
      await ref
          .read(floorsOccupancyRepoProvider)
          .changeCurrentPlan(currentStudent, _selectedPlan!);

      if (mounted) {
        showInfoSnackbar(message: 'Current plan changed.');
        Navigator.of(context).pop();
      }
    } catch (e, st) {
      const Logger(name: 'ChangeCurrentPlanDialog').log('$e\n$st');
      if (mounted) {
        showErrorSnackbar();
      }
    } finally {
      if (mounted) {
        changeIsSaving(false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(currentTimeProvider);

    final activeStudentsProfileWatch = ref.watch(
      activeStudentsProfilesProvider,
    );

    return activeStudentsProfileWatch.when(
      data: (activeStudentsProfile) {
        final currentStudent = activeStudentsProfile
            .where((elem) => elem.activeStudent.id == widget.studentId)
            .firstOrNull;

        if (currentStudent == null) {
          return const Text(
            'Some error occurred.',
            style: TextStyle(color: Colors.red),
          );
        }

        final String currentPlanId = currentStudent.activeStudent.activePlanId;

        if (currentStudent.plans.isEmpty) {
          return const Text('No plans purchased.');
        }

        return PopScope(
          canPop: !_isSaving,
          child: AppCommonDialog(
            children: [
              AppDialogTitle(
                title: 'Change Current Plan',
                canClose: !_isSaving,
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: AsyncScaleButton.filled(
                  style: AppElevatedButton.confirmTheme(),

                  label: 'Confirm',
                  onPressed: () async {
                    await onConfirm(currentStudent);
                  },
                  isDisabled: _isSaving || _selectedPlan == null,
                  isActive: _isSaving,
                ),
              ),

              StudentPlansView(
                sectionId: widget.sectionId,
                student: currentStudent.student,
                planToHide: currentPlanId,
                selectedPlanId: _selectedPlan?.id,
                onPlanSelected: changeSelectedPlan,
              ),
            ],
          ),
        );
      },
      error: (e, st) => CustomErrorWidget(error: e, st: st),
      loading: () => const CustomLoadingWidget(),
    );
  }
}

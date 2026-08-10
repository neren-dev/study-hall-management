import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/buttons/elevated.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';
import 'package:study_hall_management/features/shared/plans/plan_display_data.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';
import 'package:study_hall_management/features/shared/plans/plan_info_dialog.dart';
import 'package:study_hall_management/core/widgets/dialogs/confirm_dialog.dart';
import 'package:study_hall_management/features/students/logic/student_repo.dart';

class ReactivatePlanDialog extends ConsumerStatefulWidget {
  const ReactivatePlanDialog({
    super.key,
    required this.studentPlanWithFloors,
    required this.student,
  });

  final Student student;
  final StudentPlanWithFloors studentPlanWithFloors;

  @override
  ConsumerState<ReactivatePlanDialog> createState() =>
      _ReactivatePlanDialogState();
}

class _ReactivatePlanDialogState extends ConsumerState<ReactivatePlanDialog> {
  bool _isSaving = false;

  StudentRepo get repo => StudentRepo(db: ref.read(db));

  Future<void> addStudentPlan({
    required StudentPlanWithFloors plan,
    required WidgetRef ref,
  }) async {
    try {
      final result = await ConfirmDialog.show(context);
      if (result != true) {
        return;
      }

      _isSaving = true;
      setState(() {});

      await repo.insertStudentPlan(
        student: widget.student,
        plan: plan,
        isReactivated: true,
      );
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e, st) {
      logger.log('$e\n$st');
      if (mounted) {
        showErrorSnackbar();
      }
    } finally {
      if (context.mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PlanInfoDialog(
      planDisplayData: PlanDisplayData.fromStudentPlanWithFloors(
        widget.studentPlanWithFloors.renewCopy,
      ),
      canClose: !_isSaving,
      btn: AsyncScaleButton.filled(
        style: AppElevatedButton.confirmTheme(),

        label: 'Purchase Plan',
        onPressed: () async {
          final bool? result = await showDialog(
            context: context,
            builder: (context) => const ConfirmDialog(),
          );
          if (context.mounted && result == true) {
            addStudentPlan(
              plan: widget.studentPlanWithFloors.renewCopy,
              ref: ref,
            );
          }
        },
        // isDisabled disables the button
        // isActive tells which button is supposed to show loading indicator,
        // distinction was useful with multiple buttons where only one was allowed to work at a time
        isDisabled: _isSaving,
        isActive: _isSaving,
      ),
    );
  }
}

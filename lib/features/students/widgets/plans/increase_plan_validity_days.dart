import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/buttons/elevated.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/core/widgets/texts/custom_text_field.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';
import 'package:study_hall_management/features/students/logic/students_ids_with_plans_provider.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';
import 'package:study_hall_management/features/students/logic/student_repo.dart';

class IncreasePlanValidityDaysDialog extends ConsumerStatefulWidget {
  const IncreasePlanValidityDaysDialog({super.key});

  @override
  ConsumerState<IncreasePlanValidityDaysDialog> createState() =>
      _IncreasePlanValidityDaysDialogState();
}

class _IncreasePlanValidityDaysDialogState
    extends ConsumerState<IncreasePlanValidityDaysDialog> {
  bool isSaving = false;
  static const _maxDaysAddLimit = 366;
  final _daysInputFormatters = [
    FilteringTextInputFormatter.digitsOnly,
    RangeInputFormatter(1, _maxDaysAddLimit),
  ];
  late final TextEditingController _daysToIncController;
  late final TextEditingController _daysToReactivateController;
  StudentRepo get repo => StudentRepo(db: ref.read(db));

  @override
  void initState() {
    super.initState();
    _daysToIncController = TextEditingController();
    _daysToReactivateController = TextEditingController();
  }

  @override
  void dispose() {
    _daysToIncController.dispose();
    _daysToReactivateController.dispose();
    super.dispose();
  }

  Future<void> onSave() async {
    if (isSaving) {
      return;
    }

    try {
      final incDays = int.tryParse(_daysToIncController.text);
      final reactivateDays = int.tryParse(_daysToReactivateController.text);

      if (incDays == null || reactivateDays == null) {
        showInfoSnackbar(message: 'Please enter valid amount of days.');
        return;
      }

      setState(() {
        isSaving = true;
      });

      final List<StudentPlanWithFloors> studentsPlansWithFloors = await ref
          .read(studentsIdsWithPlansProvider.future)
          .then((map) => [for (final entry in map.entries) ...entry.value]);

      final List<StudentPlanWithFloors> plansToUpdate = [];

      final cutoffDate = subtractTimeToDay(
        DateTime.now().subtract(Duration(days: reactivateDays)),
      );

      for (final p in studentsPlansWithFloors) {
        if (p.isPlanExpired) {
          /* Example
            Today = 25
            Reactivate Days = 4

            Cutoff = 21

            Plans expired on:

            25 -> included
            24 -> included
            23 -> included
            22 -> included
            21 -> included
            20 -> excluded

            because:

            !expiresAt.isBefore(cutoffDate)
          */

          if (!p.expiresAt.isBefore(cutoffDate)) {
            plansToUpdate.add(
              p.copyWith(expiresAt: p.expiresAt.add(Duration(days: incDays))),
            );
          }
        } else {
          plansToUpdate.add(
            p.copyWith(expiresAt: p.expiresAt.add(Duration(days: incDays))),
          );
        }
      }

      await repo.updateManyStudentPlans(plansToUpdate: plansToUpdate);
      if (mounted) {
        Navigator.pop(context);
        showInfoSnackbar(message: 'Plans updated successfully.');
      }
    } catch (e, st) {
      const Logger(name: 'IncreasePlanValidityDaysDialog').log('$e\n$st');

      if (mounted) {
        showErrorSnackbar();
      }
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !isSaving,
      child: AppCommonDialog(
        children: [
          AppDialogTitle(title: 'Increase Validity Days', canClose: !isSaving),

          // const AppDialogSubtitle(
          //   subtitle:
          //       'You can only add $_maxDaysAddLimit days at max at once.',
          // ),
          const Text('Enter number of days to increase in valid till date : '),

          CustomTextField(
            textController: _daysToIncController,
            inputFormatters: _daysInputFormatters,
            suffixText: 'days',
          ),

          const Text('Reactivate plans expired within the last : '),

          CustomTextField(
            textController: _daysToReactivateController,
            inputFormatters: _daysInputFormatters,
            suffixText: 'days',
          ),

          AsyncScaleButton.filled(
            style: AppElevatedButton.confirmTheme(),
            isDisabled: isSaving,
            isActive: isSaving,
            onPressed: onSave,
            label: 'Confirm',
          ),
        ],
      ),
    );
  }
}

class RangeInputFormatter extends TextInputFormatter {
  final int min;
  final int max;

  RangeInputFormatter(this.min, this.max);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) return newValue;

    final value = int.tryParse(newValue.text);

    if (value == null || value < min || value > max) {
      return oldValue;
    }

    return newValue;
  }
}

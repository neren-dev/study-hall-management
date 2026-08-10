import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/buttons/elevated.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/core/widgets/texts/custom_text_field.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/core/themes/theme_helpers.dart';
import 'package:study_hall_management/core/widgets/texts/text_rich_bold_normal.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/students.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/plans/models/plan.dart';
import 'package:study_hall_management/features/plans/logic/plans_repo.dart';
import 'package:study_hall_management/features/shared/plans/plan_sections_card.dart';
import 'package:study_hall_management/features/plans/widgets/select_sections_dialog.dart';
import 'package:study_hall_management/features/students/widgets/plans/increase_plan_validity_days.dart';

class PlanEnterDialog extends ConsumerStatefulWidget {
  const PlanEnterDialog({super.key, this.editPlan});

  final PlanWithFloors? editPlan;

  @override
  ConsumerState<PlanEnterDialog> createState() => _PlanEnterDialogState();
}

class _PlanEnterDialogState extends ConsumerState<PlanEnterDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _priceController;
  late final TextEditingController _minutesController;
  late final TextEditingController _validityInDaysController;
  late final TextEditingController _hoursController;

  final nameFieldKey = GlobalKey();
  final priceFieldKey = GlobalKey();
  final hoursFieldKey = GlobalKey();
  final minutesFieldKey = GlobalKey();
  final validityFieldKey = GlobalKey();

  final validityFieldFocusNode = FocusNode();

  List<FloorCoverage> _selectedSections = [];
  @override
  void initState() {
    super.initState();
    final editPlan = widget.editPlan;

    _nameController = TextEditingController(text: editPlan?.name);

    _priceController = TextEditingController(
      text: editPlan?.price.toString() ?? '0',
    );

    _selectedSections = editPlan?.floorCoverage ?? [];

    _validityInDaysController = TextEditingController(
      text: editPlan?.validityInDays.toString() ?? '0',
    );

    _hoursController = TextEditingController(
      text: editPlan == null
          ? '0'
          : (editPlan.dailyMinuteLimit ~/ 60).toString(),
    );

    _minutesController = TextEditingController(
      text: editPlan?.dailyMinuteLimit.remainder(60).toString() ?? '0',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _minutesController.dispose();
    _hoursController.dispose();
    _validityInDaysController.dispose();
    super.dispose();
  }

  // bool _isIntParsable(TextEditingController controller) {
  //   final value = int.tryParse(controller.text.trim());
  //   if (value == null || value <= 0) {
  //     return false;
  //   } else {
  //     return true;
  //   }
  // }

  int _getIntFromTextController(TextEditingController controller) {
    return int.tryParse(controller.text.trim()) ?? 0;
  }

  bool _isControllerTextNotEmpty(TextEditingController controller) {
    return controller.text.trim().isNotEmpty;
  }

  bool _enableConfirmBtn() {
    final result =
        _isControllerTextNotEmpty(_nameController) &&
        (_isControllerTextNotEmpty(_validityInDaysController) &&
            (_isControllerTextNotEmpty(_minutesController) ||
                _isControllerTextNotEmpty(_hoursController)) &&
            _getIntFromTextController(_validityInDaysController) != 0 &&
            (_getIntFromTextController(_hoursController) != 0 ||
                _getIntFromTextController(_minutesController) != 0));

    return result;
  }

  List<String> get _sectionIds => [
    for (final f in _selectedSections)
      for (final s in f.sections) s.id,
  ];

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (context, setDialogState) {
        return AppCommonDialog(
          children: [
            AppDialogTitle(
              title: widget.editPlan == null ? 'Add Plan' : 'Edit Plan',
            ),
            CustomTextField(
              key: nameFieldKey,
              autofocus: true,
              onTap: () {
                final currentCtx = nameFieldKey.currentContext;
                if (currentCtx != null) {
                  Scrollable.ensureVisible(
                    currentCtx,
                    duration: Durations.long4,
                  );
                }
              },
              textInputAction: TextInputAction.next,
              textController: _nameController,
              maxLength: 200,
              onChanged: (_) => setState(() {}),
              labelText: 'Name',
            ),
            CustomTextField(
              key: priceFieldKey,
              onTap: () {
                final currentCtx = priceFieldKey.currentContext;
                if (currentCtx != null) {
                  Scrollable.ensureVisible(
                    currentCtx,
                    duration: Durations.long4,
                  );
                }
              },
              textInputAction: TextInputAction.next,
              textController: _priceController,
              keyboardType: TextInputType.numberWithOptions(),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                RangeInputFormatter(0, 999999),
              ],
              onChanged: (_) => setState(() {}),
              labelText: 'Price (in INR)',
            ),
            PlanSectionsCard(
              floorsCoverage: _selectedSections,
              noSectionsText: const Text('Tap to add sections for this plan.'),
              parent: (child) => ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: AppElevatedButton.commonBtnCardBorder,
                  foregroundColor: AppThemeHelpers.fgBlackOrWhite(context),
                ),
                onPressed: () async {
                  final result = await showDialog(
                    context: context,
                    builder: (context) {
                      final Set<String> sectionIdsSet = {
                        for (final f in _selectedSections)
                          for (final s in f.sections) s.id,
                      };

                      return SelectSectionsDialog(
                        alreadySelectedIds: sectionIdsSet,
                      );
                    },
                  );
                  if (result is List<FloorCoverage>) {
                    setDialogState(() {
                      _selectedSections = result;
                    });
                    validityFieldFocusNode.requestFocus();
                  }
                },

                child: child,
              ),
            ),

            ...[
              CustomTextField(
                key: validityFieldKey,
                focusNode: validityFieldFocusNode,
                onTap: () {
                  final currentCtx = validityFieldKey.currentContext;
                  if (currentCtx != null) {
                    Scrollable.ensureVisible(
                      currentCtx,
                      duration: Durations.long4,
                    );
                  }
                },
                textInputAction: TextInputAction.next,
                textController: _validityInDaysController,
                onChanged: (_) => setDialogState(() {}),
                suffixText: 'days',
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  RangeInputFormatter(0, 999999999),
                ],
                labelText: 'Validity Days',
                keyboardType: TextInputType.numberWithOptions(),
              ),
              const Align(
                alignment: Alignment.centerLeft,
                child: TextRichBoldNormal(boldText: 'Time Limit : '),
              ),
              Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: CustomTextField(
                      key: hoursFieldKey,
                      onTap: () {
                        final currentCtx = hoursFieldKey.currentContext;
                        if (currentCtx != null) {
                          Scrollable.ensureVisible(
                            currentCtx,
                            duration: Durations.long4,
                          );
                        }
                      },
                      textInputAction: TextInputAction.next,
                      textController: _hoursController,
                      onChanged: (_) => setDialogState(() {}),
                      suffixText: 'hours',
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        RangeInputFormatter(0, 24),
                      ],
                      labelText: 'Hours',
                      keyboardType: TextInputType.numberWithOptions(),
                    ),
                  ),

                  Expanded(
                    child: CustomTextField(
                      key: minutesFieldKey,
                      onTap: () {
                        final currentCtx = minutesFieldKey.currentContext;
                        if (currentCtx != null) {
                          Scrollable.ensureVisible(
                            currentCtx,
                            duration: Durations.long4,
                          );
                        }
                      },
                      textInputAction: TextInputAction.next,
                      textController: _minutesController,
                      onChanged: (_) => setDialogState(() {}),
                      suffixText: 'minutes',
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        RangeInputFormatter(0, 59),
                      ],
                      labelText: 'Minutes',
                      keyboardType: TextInputType.numberWithOptions(),
                    ),
                  ),
                ],
              ),
            ],

            ElevatedButton(
              style: AppElevatedButton.confirmTheme(),
              onPressed: !_enableConfirmBtn()
                  ? null
                  : () async {
                      if (!_enableConfirmBtn()) {
                        showInfoSnackbar(
                          message: 'Please enter all required fields',
                        );
                        return;
                      }
                      final editPlan = widget.editPlan;
                      final String id = editPlan == null
                          ? uuid.v4()
                          : editPlan.id;
                      final name = _nameController.text.trim();
                      final price = int.parse(_priceController.text.trim());

                      final planToAdd = PlanWithSections(
                        plan: Plan(
                          id: id,
                          name: name,
                          price: price,
                          validityInDays: int.parse(
                            _validityInDaysController.text.trim(),
                          ),
                          dailyMinuteLimit:
                              (int.parse(_hoursController.text.trim()) * 60) +
                              (int.parse(_minutesController.text.trim())),
                        ),

                        sectionIds: _sectionIds,
                      );
                      await PlansRepo(
                        db: ref.read(db),
                      ).insertPlan(plan: planToAdd);

                      if (context.mounted) {
                        Navigator.of(context).pop();
                      }
                    },
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );
  }
}

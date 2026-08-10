import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/buttons/elevated.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/core/widgets/texts/custom_text_field.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';
import 'package:study_hall_management/features/students/widgets/plans/increase_plan_validity_days.dart';

class AddStudentDialog extends ConsumerStatefulWidget {
  const AddStudentDialog({super.key});

  @override
  ConsumerState<AddStudentDialog> createState() => _AddStudentDialogState();
}

class _AddStudentDialogState extends ConsumerState<AddStudentDialog> {
  final formKey = GlobalKey<FormState>();

  late final TextEditingController nameController;
  late final TextEditingController phoneController;
  late final TextEditingController ageController;

  final nameFieldKey = GlobalKey();
  final phoneFieldKey = GlobalKey();
  final ageFieldKey = GlobalKey();

  bool isSaving = false;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController();
    phoneController = TextEditingController();
    ageController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    ageController.dispose();
    super.dispose();
  }

  Future<void> saveStudent() async {
    if (!formKey.currentState!.validate()) return;

    setState(() {
      isSaving = true;
    });

    try {
      await ref
          .read(db)
          .studentsDao
          .insert(
            StudentsCompanion.insert(
              name: nameController.text.trim(),
              age: drift.Value(int.tryParse(ageController.text)),
              phoneNum: drift.Value(
                phoneController.text.trim().isEmpty
                    ? null
                    : phoneController.text.trim(),
              ),
            ),
          );

      if (!mounted) return;

      Navigator.of(context).pop(true);
    } catch (e, st) {
      const Logger(name: 'AddStudentDialog').log('$e\n$st');
      showErrorSnackbar();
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
          AppDialogTitle(title: 'Add Student', canClose: !isSaving),

          Form(
            key: formKey,
            child: Column(
              spacing: 12,
              children: [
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
                  textController: nameController,
                  labelText: 'Name',
                  maxLength: 200,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Name is required';
                    }

                    return null;
                  },
                ),

                CustomTextField(
                  key: ageFieldKey,
                  onTap: () {
                    final currentCtx = ageFieldKey.currentContext;
                    if (currentCtx != null) {
                      Scrollable.ensureVisible(
                        currentCtx,
                        duration: Durations.long4,
                      );
                    }
                  },
                  textController: ageController,
                  labelText: 'Age',
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    RangeInputFormatter(0, 999),
                  ],
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return null;
                    }

                    if (int.tryParse(value) == null) {
                      return 'Enter a valid age';
                    }

                    return null;
                  },
                ),

                CustomTextField(
                  key: phoneFieldKey,
                  onTap: () {
                    final currentCtx = phoneFieldKey.currentContext;
                    if (currentCtx != null) {
                      Scrollable.ensureVisible(
                        currentCtx,
                        duration: Durations.long4,
                      );
                    }
                  },
                  textController: phoneController,
                  labelText: 'Phone Number',
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return null;
                    }

                    if (value.trim().length != 10) {
                      return 'Phone number must be 10 digits';
                    }

                    return null;
                  },
                ),
              ],
            ),
          ),

          AsyncScaleButton.filled(
            isDisabled: isSaving,
            isActive: isSaving,
            style: AppElevatedButton.confirmTheme(),
            label: 'Save',
            onPressed: saveStudent,
          ),
        ],
      ),
    );
  }
}

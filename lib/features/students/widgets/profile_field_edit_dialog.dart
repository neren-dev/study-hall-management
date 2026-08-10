import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/buttons/elevated.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/core/widgets/texts/custom_text_field.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

class ProfileFieldEditDialog extends StatefulWidget {
  const ProfileFieldEditDialog({
    super.key,
    required this.field,
    this.prefilledText,
    required this.student,
    required this.onSubmit,
  });

  final StudentField field;
  final Student student;
  final Future<void> Function(Student) onSubmit;
  final String? prefilledText;

  @override
  State<ProfileFieldEditDialog> createState() => _ProfileFieldEditDialogState();
}

class _ProfileFieldEditDialogState extends State<ProfileFieldEditDialog> {
  late final TextEditingController _textController;
  final formKey = GlobalKey<FormState>();
  bool _isSaving = false;

  Future<void> updateStudent({required String fieldValue}) async {
    if (!formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    try {
      await widget.onSubmit(switch (widget.field) {
        StudentField.name => widget.student.copyWith(name: fieldValue),
        StudentField.phoneNum => widget.student.copyWith(
          phoneNum: Value(fieldValue),
        ),
        StudentField.age => widget.student.copyWith(
          age: Value(int.tryParse(fieldValue)),
        ),
      });

      if (!mounted) return;

      Navigator.of(context).pop(true);
    } catch (e, st) {
      const Logger(name: 'AddStudentDialog').log('$e\n$st');
      showErrorSnackbar();
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  void initState() {
    _textController = TextEditingController(text: widget.prefilledText);
    super.initState();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  bool get _disableConfirmBtn =>
      _textController.text.trim().isEmpty || _isSaving;

  @override
  Widget build(BuildContext context) {
    final StudentField field = widget.field;
    return AppCommonDialog(
      children: [
        AppDialogTitle(title: 'Edit ${field.title}', canClose: !_isSaving),
        Form(
          key: formKey,
          child: CustomTextField(
            autofocus: true,
            textController: _textController,
            labelText: field.title,
            textInputAction: TextInputAction.done,
            autofillHints: [
              ?switch (field) {
                StudentField.name => AutofillHints.name,
                StudentField.phoneNum => AutofillHints.telephoneNumber,
                StudentField.age => null,
              },
            ],
            keyboardType: switch (field) {
              StudentField.age => TextInputType.numberWithOptions(),
              StudentField.name => TextInputType.name,
              StudentField.phoneNum => TextInputType.phone,
            },
            onChanged: (_) => setState(() {}),
            onFieldSubmitted: (p0) {
              updateStudent(fieldValue: p0);
            },

            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return '${field.title} is required';
              }
              switch (field) {
                case StudentField.age:
                  final ageInt = int.tryParse(value);
                  if (ageInt == null || ageInt < 0) {
                    return 'Please provide a valid age.';
                  }

                case StudentField.name:
                case StudentField.phoneNum:
              }
              return null;
            },
          ),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          spacing: 18,

          children: [
            /// Cancel Button
            Flexible(
              child: FilledButton(
                style: AppElevatedButton.cancelTheme(),

                onPressed: _isSaving
                    ? null
                    : () {
                        Navigator.of(context).pop(false);
                      },

                child: const Text('Cancel'),
              ),
            ),

            /// Confirm Button
            Flexible(
              child: AsyncScaleButton.filled(
                style: AppElevatedButton.confirmTheme(),
                label: 'Confirm',
                onPressed: () async {
                  updateStudent(fieldValue: _textController.text.trim());
                },
                isDisabled: _disableConfirmBtn,
                isActive: _isSaving,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

enum StudentField { name, phoneNum, age }

extension StudentFieldX on StudentField {
  String get title => switch (this) {
    StudentField.name => 'Name',
    StudentField.phoneNum => 'Phone Number',
    StudentField.age => 'Age',
  };

  String? studentStringData(Student student) => switch (this) {
    StudentField.name => student.name,
    StudentField.phoneNum => student.phoneNum,
    StudentField.age => student.age?.toString(),
    // null aware operator (?) stops execution and returns null if the LHS is null
    // null.toString() will give 'null', but coz execution stops, that won't happen
  };
}

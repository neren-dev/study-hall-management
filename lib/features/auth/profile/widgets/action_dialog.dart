import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/themes/buttons/filled.dart';
import 'package:study_hall_management/core/themes/overlays/dialog.dart';
import 'package:flutter/material.dart';
import 'package:study_hall_management/core/widgets/texts/custom_text_field.dart';
import 'package:study_hall_management/features/shared/logic/validators/login_fields_validator.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';

class ProfileActionDialog extends StatefulWidget {
  final EditProfileActionType actionType;

  final Future<void> Function(String) action;

  final String prefilledText;

  /// Title
  final TextStyle titleStyle;

  /// Optional subtitle (hidden if null)
  final String? subtitle;
  final Color? subtitleTextColor;

  /// Button texts
  final String confirmText;
  final String cancelText;

  /// Button background colors
  final Color? confirmBgColor;
  final Color? cancelBgColor;

  /// Button text colors
  final Color? confirmTextColor;
  final Color? cancelTextColor;

  const ProfileActionDialog({
    super.key,
    required this.prefilledText,
    required this.actionType,
    required this.action,
    this.titleStyle = titleTextStyle,
    this.subtitle,
    this.subtitleTextColor,
    this.confirmText = "Confirm",
    this.cancelText = "Cancel",
    this.confirmBgColor,
    this.cancelBgColor,
    this.confirmTextColor,
    this.cancelTextColor,
  });

  @override
  State<ProfileActionDialog> createState() =>
      _DialogWithTextFieldAndActionState();
}

class _DialogWithTextFieldAndActionState extends State<ProfileActionDialog> {
  late final TextEditingController _textController;
  bool _isObscure = true;
  bool _attemptedWhenInvalid = false;
  void _toggleIsObscure() {
    _isObscure = !_isObscure;
  }

  bool get _isValid {
    final result = switch (widget.actionType) {
      EditProfileActionType.changeEmail => emailValidator(
        _textController.text.trim(),
      ),
      EditProfileActionType.changePassword => passwordValidator(
        _textController.text.trim(),
      ),
      // allowing no name (empty)
      EditProfileActionType.changeUsername => null,
    };
    return result == null;
  }

  bool get _isBtnDisabled => _isActive || (_attemptedWhenInvalid && !_isValid);

  bool _isActive = false;

  final _formKey = GlobalKey<FormState>();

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

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_isActive,
      child: Theme(
        data: Theme.of(context).copyWith(
          progressIndicatorTheme: ProgressIndicatorThemeData(
            color: Colors.white,
          ),
        ),

        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 16,
                  children: [
                    /// Title
                    Text(
                      switch (widget.actionType) {
                        EditProfileActionType.changeUsername =>
                          'Change Username',
                        EditProfileActionType.changeEmail => 'Change Email',
                        EditProfileActionType.changePassword =>
                          'Change Password',
                      },
                      style: widget.titleStyle,
                      textAlign: TextAlign.center,
                    ),

                    /// Subtitle (only if provided)
                    if (widget.subtitle != null)
                      Text(
                        widget.subtitle!,
                        style: TextStyle(color: widget.subtitleTextColor),
                        textAlign: TextAlign.center,
                      ),

                    Form(
                      key: _formKey,
                      child: mainField(
                        action: widget.actionType,
                        controller: _textController,
                        enabled: !_isActive,
                        isObscure: _isObscure,
                        toggleIsObscure: _toggleIsObscure,
                      ),
                    ),

                    /// Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      spacing: 18,

                      children: [
                        /// Cancel Button
                        Flexible(
                          child: FilledButton(
                            // style: AuthDialogButtonStyle.elevated(
                            //   bgColor: widget.cancelBgColor,
                            //   textColor: widget.cancelTextColor,
                            //   theme: AuthFilledButton.cancelTheme(),
                            // ),
                            onPressed: _isActive
                                ? null
                                : () {
                                    Navigator.of(context).pop(false);
                                  },

                            child: Text(widget.cancelText),
                          ),
                        ),

                        /// Confirm Button
                        Flexible(
                          child: AsyncScaleButton.filled(
                            style: AppFilledButton.confirmTheme(),
                            label: widget.confirmText,
                            onPressed: _onBtnPressed,
                            isDisabled: _isBtnDisabled,
                            isActive: _isActive,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onBtnPressed() async {
    if (_formKey.currentState?.validate() != true) {
      if (!_attemptedWhenInvalid) {
        setState(() {
          _attemptedWhenInvalid = true;
        });
      }
      return;
    }
    _isActive = true;
    setState(() {});
    await widget.action(_textController.text.trim());
    if (mounted) {
      Navigator.pop(context);
      // popping topmost route here can close the reAuth sheet, which is unwanted behavior
      // the dialog first needs to finsh the work
      _isActive = false;
      setState(() {});
    }
  }

  Widget mainField({
    required EditProfileActionType action,
    required TextEditingController controller,
    required bool enabled,
    required bool isObscure,
    required VoidCallback toggleIsObscure,
  }) {
    switch (action) {
      case EditProfileActionType.changeEmail:
        return CustomTextField(
          textController: controller,
          hintText: "New Email",
          helperText: "",
          autofocus: true,
          autofillHints: [AutofillHints.email],
          keyboardType: TextInputType.emailAddress,
          enabled: enabled,
          onChanged: !_attemptedWhenInvalid
              ? null
              : (_) {
                  _formKey.currentState?.validate();
                  setState(() {});
                },
          onFieldSubmitted: (_) {
            _onBtnPressed();
          },
          validator: emailValidator,
          autovalidateMode: _attemptedWhenInvalid
              ? AutovalidateMode.always
              : AutovalidateMode.disabled,
          prefixIcon: const Icon(AppIcons.email),
        );

      case EditProfileActionType.changePassword:
        return CustomTextField(
          textController: controller,
          enabled: enabled,
          autofocus: true,
          validator: passwordValidator,
          autovalidateMode: _attemptedWhenInvalid
              ? AutovalidateMode.always
              : AutovalidateMode.disabled,
          onChanged: !_attemptedWhenInvalid
              ? null
              : (_) {
                  _formKey.currentState?.validate();
                  setState(() {});
                },
          onFieldSubmitted: (_) {
            _onBtnPressed();
          },
          hintText: "New Password",
          helperText: "",
          autofillHints: [AutofillHints.password],
          keyboardType: TextInputType.visiblePassword,
          isObscure: isObscure,

          prefixIcon: const Icon(AppIcons.password),
          suffixIcon: IconButton(
            onPressed: () => setState(toggleIsObscure),
            icon: Icon(
              isObscure ? AppIcons.visibilityOff : AppIcons.visibility,
              fill: 0,
            ),
          ),
        );

      case EditProfileActionType.changeUsername:
        return CustomTextField(
          textController: controller,
          hintText: "Username",
          autofocus: true,
          onFieldSubmitted: (_) {
            _onBtnPressed();
          },
          keyboardType: TextInputType.name,
          autofillHints: [AutofillHints.name],
        );
    }
  }
}

enum EditProfileActionType { changeEmail, changePassword, changeUsername }

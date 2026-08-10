import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/shared/logic/validators/login_fields_validator.dart';
import 'package:study_hall_management/core/navigation/app_routes.dart';
import 'package:study_hall_management/features/auth/login/state/states.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/features/auth/login/state/auth_config.dart';
import 'package:study_hall_management/features/auth/login/ui/card.dart';
import 'package:study_hall_management/features/auth/login/state/notifier.dart';
import 'package:study_hall_management/core/widgets/texts/custom_text_field.dart';

/// Handles email/password input section of the login card.
///
/// Manages:
/// - Field validation UX (delayed until first submit)
/// - Autofill + input state
/// - Interaction with login notifier
/// - UI behavior based on [AuthUIModel] and [LoginState]
class LoginCardFields extends ConsumerStatefulWidget {
  final LoginState state;
  final AuthUIModel authUIModel;
  final VoidCallback toggleNewUser;
  final LoginNotifier notifier;

  const LoginCardFields({
    super.key,
    required this.state,
    required this.toggleNewUser,
    required this.authUIModel,
    required this.notifier,
  });

  @override
  ConsumerState<LoginCardFields> createState() => _LoginCardFieldsState();
}

class _LoginCardFieldsState extends ConsumerState<LoginCardFields> {
  bool _isObscure = true;

  LoginState get state => widget.state;
  LoginNotifier get notifier => widget.notifier;
  void toggleNewUser() => widget.toggleNewUser();

  bool get newUser => state.newUser;
  bool get isBusy => state.isBusy;
  bool get attemptedWhenInvalid => state.attemptedWhenInvalid;
  LoginScreenButtons get activeButton => state.activeButton;

  /// Whether both email and password fields are valid.
  bool get _areFieldsValid =>
      emailValidator(_emailController.text.trim()) == null &&
      passwordValidator(_passwordController.text.trim()) == null;

  /// Disables button when:
  /// - async operation is in progress
  /// - OR validation fails (after first submit attempt)
  bool get _isButtonDisabled =>
      isBusy || (attemptedWhenInvalid && !_areFieldsValid);
  final _loginFormKey = GlobalKey<FormState>(debugLabel: "loginFormKey");

  AuthUIModel get authUIModel => widget.authUIModel;

  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: authUIModel.prefilledEmail);
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _loginFormKey,
      child: AutofillGroup(
        child: Column(
          spacing: 12,
          children: [
            // Email Field
            CustomTextField(
              textController: _emailController,
              // Keeps field visually enabled when read-only to avoid disabled styling,
              // otherwise disables during async operations.
              enabled: authUIModel.emailReadOnly ? true : !isBusy,
              validator: emailValidator,
              hintText: "Email",
              helperText: "",
              autofillHints: [AutofillHints.email],
              autovalidateMode: attemptedWhenInvalid
                  ? AutovalidateMode.always
                  : AutovalidateMode.disabled,
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.emailAddress,
              readOnly: authUIModel.emailReadOnly,
              onChanged: !attemptedWhenInvalid
                  ? null
                  : (_) {
                      _loginFormKey.currentState?.validate();
                      setState(() {});
                      // Rebuilds to update button state based on current validation.
                    },
              prefixIcon: const Icon(AppIcons.email),
            ),

            // Password Field
            CustomTextField(
              textController: _passwordController,
              enabled: !isBusy,
              validator: passwordValidator,
              hintText: "Password",
              helperText: "",
              autofillHints: [AutofillHints.password],
              autovalidateMode: attemptedWhenInvalid
                  ? AutovalidateMode.always
                  : AutovalidateMode.disabled,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) {
                _onLoginButtonPressed();
              },
              keyboardType: TextInputType.visiblePassword,
              isObscure: _isObscure,
              onChanged: !attemptedWhenInvalid
                  ? null
                  : (_) {
                      _loginFormKey.currentState?.validate();
                      setState(() {});
                    },
              prefixIcon: const Icon(AppIcons.password),

              // Toggles password visibility.
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _isObscure = !_isObscure;
                  });
                },
                icon: Icon(
                  _isObscure ? AppIcons.visibilityOff : AppIcons.visibility,
                  fill: 0,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 16,
              children: [
                if (authUIModel.showNewUserToggle)
                  Flexible(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: isBusy ? null : toggleNewUser,
                        child: Text(
                          newUser
                              ? "Returning User?\nSign In with your existing account."
                              : "New User?\nCreate an account.",
                        ),
                      ),
                    ),
                  ),
                if (authUIModel.showForgotPassword)
                  Flexible(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: isBusy
                            ? null
                            : () {
                                // Navigates with current email as prefill.
                                Navigator.push(
                                  context,
                                  AppRoutes.forgotPassword(
                                    _emailController.text.trim(),
                                  ),
                                );
                              },
                        child: const Text("Forgot Password?"),
                      ),
                    ),
                  ),
              ],
            ),
            AsyncScaleButton.outlined(
              // Disabled based on validation + async state.
              isDisabled: _isButtonDisabled,
              // Shows loading only when this button is the active async trigger.
              icon: const Icon(AppIcons.login),
              isActive: activeButton == LoginScreenButtons.login,
              onPressed: _onLoginButtonPressed,
              label: authUIModel.emailButtonTextBuilder == null
                  ? authUIModel.emailButtonText
                  : authUIModel.emailButtonTextBuilder!(newUser),
            ),
          ],
        ),
      ),
    );
  }

  /// Handles email/password login flow.
  ///
  /// - Validates form
  /// - Enables validation feedback after first failed attempt
  /// - Commits autofill context
  /// - Triggers login via notifier
  Future<void> _onLoginButtonPressed() async {
    // If invalid, enable validation feedback after first attempt.
    if (_loginFormKey.currentState?.validate() == false) {
      notifier.setAttemptedWhenInvalidToTrue();
      return;
    }

    TextInput.finishAutofillContext();

    final String email = _emailController.text.trim();
    final String password = _passwordController.text.trim();
    await notifier.onEmailPressed(email: email, password: password);
  }
}

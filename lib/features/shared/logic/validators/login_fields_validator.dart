import 'package:email_validator/email_validator.dart';

String? passwordValidator(String? password) {
  if (password == null || password.trim().isEmpty) {
    return "Password is required";
  }

  final trimmed = password.trim();

  final passwordRegex = RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)[^\s]{8,}$');

  if (!passwordRegex.hasMatch(trimmed)) {
    return "Use 8+ chars, upper, lower, number, no spaces";
  }

  return null;
}

String? emailValidator(String? email) {
  if (email == null || email.trim().isEmpty) {
    return "Email is required";
  }

  if (!EmailValidator.validate(email.trim())) {
    return "Please enter a valid email.";
  }
  return null;
}

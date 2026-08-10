import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {
  final bool isObscure;
  final bool? enabled;
  final bool autofocus;
  final FocusNode? focusNode;
  final int maxLines;
  final int? maxLength;
  final TextInputAction? textInputAction;
  final VoidCallback? onTap;

  final bool? readOnly;
  final TextEditingController textController;
  final String? hintText;
  final String? labelText;

  final String? helperText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? suffixText;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function()? onEditingComplete;
  final void Function(String)? onFieldSubmitted;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final AutovalidateMode? autovalidateMode;

  const CustomTextField({
    super.key,
    this.isObscure = false,
    this.enabled,
    this.autofocus = false,
    this.focusNode,
    this.maxLines = 1,
    this.maxLength,
    this.textInputAction,
    this.onTap,

    this.readOnly = false,
    required this.textController,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    this.onEditingComplete,
    this.onFieldSubmitted,
    this.keyboardType,
    this.autofillHints,
    this.autovalidateMode,
    this.hintText,
    this.labelText,
    this.helperText,
    this.prefixIcon,
    this.suffixIcon,
    this.suffixText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: textController,
      enabled: enabled,
      autofocus: autofocus,
      focusNode: focusNode,
      maxLines: maxLines,
      maxLength: maxLength,
      textInputAction: textInputAction,
      readOnly: readOnly ?? false,
      validator: validator,
      onChanged: onChanged,
      autofillHints: autofillHints,
      autovalidateMode: autovalidateMode,
      keyboardType: keyboardType,
      onEditingComplete: onEditingComplete,
      onFieldSubmitted: onFieldSubmitted,
      obscureText: isObscure,
      inputFormatters: inputFormatters,
      onTap: onTap,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText ?? hintText,

        errorMaxLines: 20,

        helperText: helperText,

        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        suffixText: suffixText,
      ),
    );
  }
}

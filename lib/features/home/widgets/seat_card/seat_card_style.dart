import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/buttons/elevated.dart';

class SeatCardStyle {
  static ButtonStyle button({required Color borderColor}) {
    return ElevatedButton.styleFrom(
      animationDuration: const Duration(milliseconds: 450),
      shape: AppElevatedButton.commonBtnCardBorder.copyWith(
        side: BorderSide(color: borderColor.withAlpha(215), width: 1),
      ),
    ).copyWith(
      elevation: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.hovered)) {
          return 8;
        }
        return null;
      }),
    );
  }
}

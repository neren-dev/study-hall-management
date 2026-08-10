import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';

class StudentNameLabel extends StatelessWidget {
  const StudentNameLabel({super.key, required this.name});

  final String name;

  static const studentLabelextStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      mainAxisSize: .min,
      mainAxisAlignment: .center,
      children: [
        const Icon(AppIcons.person, fill: 1),
        Flexible(
          child: Text(
            name,
            style: studentLabelextStyle,
            maxLines: 2,
            textAlign: .center,
          ),
        ),
      ],
    );
  }
}

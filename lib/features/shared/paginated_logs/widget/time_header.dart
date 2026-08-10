import 'package:flutter/material.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';

class TimeHeaderWidget extends StatelessWidget {
  const TimeHeaderWidget({super.key, required this.time});

  final DateTime time;

  @override
  Widget build(BuildContext context) {
    final day = DateTime(time.year, time.month, time.day);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        _formatHeader(day),
        style: Theme.of(context).textTheme.titleSmall,
      ),
    );
  }

  String _formatHeader(DateTime day) {
    final today = DateTime.now();

    final todayOnly = DateTime(today.year, today.month, today.day);

    final yesterday = todayOnly.subtract(const Duration(days: 1));

    if (day == todayOnly) {
      return 'Today';
    }

    if (day == yesterday) {
      return 'Yesterday';
    }

    return formatDateAsDDMMMYYYY(day);
  }
}

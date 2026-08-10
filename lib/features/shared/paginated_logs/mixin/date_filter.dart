import 'package:flutter/material.dart';
import 'package:study_hall_management/features/shared/paginated_logs/models/date_filter.dart';

mixin DateFilterMixin<T extends StatefulWidget> on State<T> {
  Future<void> onDateFilterChanged();

  DateFilter dateFilter = DateFilter.today;

  DateTimeRange? customRange;

  Future<void> updateDateFilter(DateFilter value) async {
    if (value == DateFilter.custom) {
      final range = await showDateRangePicker(
        context: context,
        firstDate: DateTime(2025),
        lastDate: DateTime.now(),
        builder: (context, child) {
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500, maxHeight: 650),
              child: SingleChildScrollView(child: child!),
            ),
          );
        },
      );

      if (range == null) {
        return;
      }

      customRange = range;
    }

    setState(() {
      dateFilter = value;
    });

    await onDateFilterChanged();
  }
}

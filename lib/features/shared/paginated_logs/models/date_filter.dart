import 'package:flutter/material.dart';

enum DateFilter { today, yesterday, last7Days, thisMonth, custom }

extension DateFilterX on DateFilter {
  String get label => switch (this) {
    DateFilter.today => 'Today',
    DateFilter.yesterday => 'Yesterday',
    DateFilter.last7Days => 'Last 7 Days',
    DateFilter.thisMonth => 'This Month',
    DateFilter.custom => 'Custom',
  };

  (DateTime?, DateTime?) dateBounds({required DateTimeRange? customRange}) {
    final now = DateTime.now();

    switch (this) {
      case DateFilter.today:
        final start = DateTime(now.year, now.month, now.day);

        return (start, start.add(const Duration(days: 1)));

      case DateFilter.yesterday:
        final start = DateTime(
          now.year,
          now.month,
          now.day,
        ).subtract(const Duration(days: 1));

        return (start, start.add(const Duration(days: 1)));

      case DateFilter.last7Days:
        return (now.subtract(const Duration(days: 7)), now);

      case DateFilter.thisMonth:
        return (DateTime(now.year, now.month), now);

      case DateFilter.custom:
        return (
          customRange?.start,
          customRange?.end.add(const Duration(days: 1)),
        );
    }
  }
}

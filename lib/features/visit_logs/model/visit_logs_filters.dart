import 'package:flutter/material.dart';
import 'package:study_hall_management/data/db/table/visit_histories.dart';
import 'package:study_hall_management/features/shared/paginated_logs/models/date_filter.dart';

class VisitLogsFilters {
  const VisitLogsFilters({
    this.search = '',
    this.actionType,
    this.dateFilter = DateFilter.today,
    this.customRange,
  });

  final String search;

  final StudentActionType? actionType;

  final DateFilter dateFilter;

  final DateTimeRange? customRange;

  (DateTime?, DateTime?) get dateBounds {
    return dateFilter.dateBounds(customRange: customRange);
  }
}

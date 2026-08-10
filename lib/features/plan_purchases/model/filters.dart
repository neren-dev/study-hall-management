import 'package:flutter/material.dart';
import 'package:study_hall_management/features/shared/paginated_logs/models/date_filter.dart';

class PlanPurchaseFilters {
  const PlanPurchaseFilters({
    this.search = '',
    this.dateFilter = DateFilter.today,
    this.customRange,
  });

  final String search;

  final DateFilter dateFilter;

  final DateTimeRange? customRange;

  (DateTime?, DateTime?) get dateBounds =>
      dateFilter.dateBounds(customRange: customRange);
}

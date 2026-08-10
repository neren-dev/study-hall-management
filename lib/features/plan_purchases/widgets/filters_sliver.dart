import 'package:flutter/material.dart';
import 'package:study_hall_management/features/shared/paginated_logs/models/date_filter.dart';

class PlanPurchasesFiltersSliver extends StatelessWidget {
  const PlanPurchasesFiltersSliver({
    super.key,
    required this.dateFilter,
    required this.onDateChanged,
  });

  final DateFilter dateFilter;

  final Future<void> Function(DateFilter) onDateChanged;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Align(
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: DropdownButtonFormField<DateFilter>(
            initialValue: dateFilter,
            items: DateFilter.values
                .map((e) => DropdownMenuItem(value: e, child: Text(e.label)))
                .toList(),
            onChanged: (value) async {
              if (value != null) {
                await onDateChanged(value);
              }
            },
          ),
        ),
      ),
    );
  }
}

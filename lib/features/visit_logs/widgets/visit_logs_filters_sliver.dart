import 'package:flutter/material.dart';
import 'package:study_hall_management/data/db/table/visit_histories.dart';
import 'package:study_hall_management/features/shared/paginated_logs/models/date_filter.dart';

class VisitLogsFiltersSliver extends StatelessWidget {
  const VisitLogsFiltersSliver({
    super.key,
    required this.dateFilter,
    required this.actionType,
    required this.onDateChanged,
    required this.onActionChanged,
  });

  final DateFilter dateFilter;
  final StudentActionType? actionType;

  final Future<void> Function(DateFilter) onDateChanged;

  final ValueChanged<StudentActionType?> onActionChanged;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: DropdownButtonFormField<DateFilter>(
              isExpanded: true,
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

          Expanded(
            child: DropdownButtonFormField<StudentActionType?>(
              isExpanded: true,
              initialValue: actionType,

              items: [
                const DropdownMenuItem(value: null, child: Text('All Actions')),

                ...StudentActionType.values.map(
                  (e) => DropdownMenuItem(value: e, child: Text(e.name)),
                ),
              ],

              onChanged: onActionChanged,
            ),
          ),
        ],
      ),
    );
  }
}

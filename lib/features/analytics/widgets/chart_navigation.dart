import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/features/analytics/models/chart_series.dart';

class ChartNavigation extends StatelessWidget {
  const ChartNavigation({
    super.key,
    required this.allowPrevious,
    required this.series,
    required this.allowNext,
    required this.goToPrevious,
    required this.goToNext,
  });

  final bool allowPrevious;
  final VoidCallback goToPrevious;
  final ChartSeries series;
  final bool allowNext;
  final VoidCallback goToNext;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.center,
      spacing: 8,
      children: [
        IconButton(
          onPressed: allowPrevious ? goToPrevious : null,
          icon: const Icon(AppIcons.chevronLeft),
          tooltip: 'Previous',
        ),

        Text(series.label, overflow: TextOverflow.ellipsis),

        IconButton(
          onPressed: allowNext ? goToNext : null,
          icon: const Icon(AppIcons.chevronRight),
          tooltip: 'Next',
        ),
      ],
    );
  }
}

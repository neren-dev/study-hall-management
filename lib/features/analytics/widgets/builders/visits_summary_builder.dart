import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/features/shared/summary_cards/summary_card_data.dart';
import 'package:study_hall_management/features/analytics/models/chart_point.dart';
import 'package:study_hall_management/features/analytics/models/series_stats.dart';

List<SummaryCardData> buildVisitCards(
  SeriesStats stats,
  TimeGrouping grouping,
) {
  return [
    SummaryCardData(
      title: 'Visits',
      value: '${stats.total}',
      icon: AppIcons.login,
      borderColor: Colors.indigo,
    ),

    SummaryCardData(
      title: grouping == TimeGrouping.day ? 'Average / Day' : 'Average / Month',
      value: stats.average.toStringAsFixed(1),
      icon: AppIcons.analytics,
      borderColor: Colors.teal,
    ),

    SummaryCardData(
      title: grouping == TimeGrouping.day ? 'Busiest Day' : 'Busiest Month',
      value: '${stats.highest.value}',
      subtitle: grouping == TimeGrouping.day
          ? DateFormat('d MMM').format(stats.highest.date)
          : DateFormat('MMM').format(stats.highest.date),
      icon: AppIcons.trendingUp,
      borderColor: Colors.deepOrange,
    ),

    SummaryCardData(
      title: grouping == TimeGrouping.day ? 'Quietest Day' : 'Quietest Month',
      value: '${stats.lowest.value}',
      subtitle: grouping == TimeGrouping.day
          ? DateFormat('d MMM').format(stats.lowest.date)
          : DateFormat('MMM').format(stats.lowest.date),
      icon: AppIcons.trendingDown,
      borderColor: Colors.blueGrey,
    ),
  ];
}

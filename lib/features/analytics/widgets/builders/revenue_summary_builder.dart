import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/features/shared/summary_cards/summary_card_data.dart';
import 'package:study_hall_management/features/analytics/models/chart_point.dart';
import 'package:study_hall_management/features/analytics/models/series_stats.dart';

List<SummaryCardData> buildRevenueCards(
  SeriesStats stats,
  TimeGrouping grouping,
) {
  return [
    SummaryCardData(
      title: 'Revenue',
      value: '₹${stats.total}',
      icon: AppIcons.currencyRupee,
      borderColor: Colors.green,
    ),

    SummaryCardData(
      title: grouping == TimeGrouping.day ? 'Average / Day' : 'Average / Month',
      value: '₹${stats.average.round()}',
      icon: AppIcons.showChart,
      borderColor: Colors.blue,
    ),

    SummaryCardData(
      title: grouping == TimeGrouping.day ? 'Highest Day' : 'Highest Month',
      value: '₹${stats.highest.value}',
      subtitle: grouping == TimeGrouping.day
          ? DateFormat('d MMM').format(stats.highest.date)
          : DateFormat('MMM').format(stats.highest.date),
      icon: AppIcons.trendingUp,
      borderColor: Colors.orange,
    ),

    SummaryCardData(
      title: grouping == TimeGrouping.day ? 'Lowest Day' : 'Lowest Month',
      value: '₹${stats.lowest.value}',
      subtitle: grouping == TimeGrouping.day
          ? DateFormat('d MMM').format(stats.lowest.date)
          : DateFormat('MMM').format(stats.lowest.date),
      icon: AppIcons.trendingDown,
      borderColor: Colors.red,
    ),
  ];
}

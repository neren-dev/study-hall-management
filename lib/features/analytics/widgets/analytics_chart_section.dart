import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/analytics/models/chart_series.dart';
import 'package:study_hall_management/features/analytics/models/chart_point.dart';
import 'package:study_hall_management/features/analytics/models/series_stats.dart';
import 'package:study_hall_management/features/analytics/widgets/builders/analytics_summary_builder.dart';
import 'package:study_hall_management/features/shared/summary_cards/summary_cards_grid.dart';
import 'package:study_hall_management/features/analytics/widgets/chart_navigation.dart';
import 'package:study_hall_management/features/analytics/widgets/analytics_chart_header.dart';
import 'package:study_hall_management/features/analytics/widgets/chart_body.dart';

class AnalyticsChartSection extends ConsumerStatefulWidget {
  const AnalyticsChartSection({
    super.key,
    required this.graph,
    required this.title,
    required this.onRefresh,
    required this.getMinChartMax,

    required this.summaryBuilder,
  });

  final String title;

  final ChartData graph;

  final VoidCallback onRefresh;

  final double Function(TimeGrouping) getMinChartMax;

  final AnalyticsSummaryBuilder summaryBuilder;

  @override
  ConsumerState<AnalyticsChartSection> createState() =>
      _AnalyticsChartSectionState();
}

class _AnalyticsChartSectionState extends ConsumerState<AnalyticsChartSection> {
  TimeGrouping grouping = TimeGrouping.day;

  int currentDailyIndex = -1;

  int currentMonthlyIndex = -1;

  @override
  void initState() {
    super.initState();
    List<ChartSeries> daySeries = widget.graph.daySeries;
    List<ChartSeries> monthSeries = widget.graph.monthSeries;

    currentDailyIndex = daySeries.indexWhere(
      (e) =>
          e.period.year == DateTime.now().year &&
          e.period.month == DateTime.now().month,
    );

    currentMonthlyIndex = monthSeries.indexWhere(
      (e) => e.period.year == DateTime.now().year,
    );
  }

  ChartSeries get currentSeries => switch (grouping) {
    TimeGrouping.day => widget.graph.daySeries[currentDailyIndex],
    TimeGrouping.month => widget.graph.monthSeries[currentMonthlyIndex],
  };

  void switchGrouping(TimeGrouping newGrouping) {
    setState(() {
      grouping = newGrouping;
    });
  }

  bool get allowPrevious =>
      switch (grouping) {
        TimeGrouping.day => currentDailyIndex,
        TimeGrouping.month => currentMonthlyIndex,
      } !=
      0;

  bool get allowNext =>
      switch (grouping) {
        TimeGrouping.day => widget.graph.daySeries.elementAtOrNull(
          currentDailyIndex + 1,
        ),
        TimeGrouping.month => widget.graph.monthSeries.elementAtOrNull(
          currentMonthlyIndex + 1,
        ),
      } !=
      null;

  void goToPrevious() {
    if (!allowPrevious) {
      return;
    }
    setState(() {
      switch (grouping) {
        case TimeGrouping.day:
          currentDailyIndex--;
        case TimeGrouping.month:
          currentMonthlyIndex--;
      }
    });
  }

  void goToNext() {
    if (!allowNext) {
      return;
    }
    setState(() {
      switch (grouping) {
        case TimeGrouping.day:
          currentDailyIndex++;
        case TimeGrouping.month:
          currentMonthlyIndex++;
      }
    });
  }

  SeriesStats get stats => currentSeries.getStats(grouping);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnalyticsChartHeader(
          switchGrouping: switchGrouping,
          title: widget.title,
          onPressed: widget.onRefresh,
        ),

        SummaryCardsGrid(
          title: 'Summary',
          stats: widget.summaryBuilder(stats, grouping),
        ),

        const SizedBox(height: 16),

        SizedBox(
          height: 320,
          child: ChartBody(
            grouping: grouping,
            allowPrevious: allowPrevious,
            period: currentSeries,
            allowNext: allowNext,
            goToPrevious: goToPrevious,
            goToNext: goToNext,
            getMinChartMax: widget.getMinChartMax,
          ),
        ),

        const SizedBox(height: 16),

        ChartNavigation(
          allowPrevious: allowPrevious,
          series: currentSeries,
          allowNext: allowNext,
          goToPrevious: goToPrevious,
          goToNext: goToNext,
        ),
      ],
    );
  }
}

//TODO
// enum GraphDataState {
//   nonEmptyData,
//   emptyData,
//   loading,
//   error,
// }

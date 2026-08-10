import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/widgets/texts/error.dart';
import 'package:study_hall_management/core/widgets/texts/no_data_found.dart';
import 'package:study_hall_management/features/analytics/logic/analytics_repo.dart';
import 'package:study_hall_management/features/analytics/models/chart_point.dart';
import 'package:study_hall_management/features/analytics/widgets/builders/revenue_summary_builder.dart';
import 'package:study_hall_management/features/analytics/widgets/builders/visits_summary_builder.dart';
import 'package:study_hall_management/features/analytics/widgets/analytics_chart_section.dart';
import 'package:study_hall_management/features/analytics/widgets/analytics_chart_header.dart';
import 'package:study_hall_management/app/widgets/app_drawer.dart';

class AnalyticsScreen extends ConsumerStatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  ConsumerState<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends ConsumerState<AnalyticsScreen> {
  static const chartBodyConstraints = BoxConstraints(minHeight: 350);
  @override
  Widget build(BuildContext context) {
    final revenue = ref.watch(revenueProvider);
    final visits = ref.watch(visitsProvider);

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(title: Text(Screen.analytics.title)),

      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          if (revenue.value?.daySeries.isEmpty != false)
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              children: [
                AnalyticsChartHeader.titleText('Revenue'),
                AnalyticsChartHeader.refreshButton(
                  () => ref.invalidate(revenueProvider),
                ),
              ],
            ),
          ConstrainedBox(
            constraints: chartBodyConstraints,
            child: revenue.when(
              skipLoadingOnReload: true,
              loading: () => const Center(child: CircularProgressIndicator()),

              error: (error, stack) =>
                  CustomErrorWidget(error: error, st: stack),

              data: (graph) {
                if (graph.daySeries.isEmpty && graph.monthSeries.isEmpty) {
                  return const NoDataFoundText(text: 'No revenue data');
                }
                return AnalyticsChartSection(
                  graph: graph,
                  title: 'Revenue',
                  summaryBuilder: buildRevenueCards,
                  onRefresh: () => ref.invalidate(revenueProvider),
                  getMinChartMax: (grouping) => switch (grouping) {
                    TimeGrouping.day => 5000,
                    TimeGrouping.month => 100000,
                  },
                );
              },
            ),
          ),

          const Divider(height: 60),
          if (visits.value == null || visits.value?.daySeries.isEmpty == true)
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              children: [
                AnalyticsChartHeader.titleText('Visits'),
                AnalyticsChartHeader.refreshButton(
                  () => ref.invalidate(visitsProvider),
                ),
              ],
            ),

          ConstrainedBox(
            constraints: chartBodyConstraints,
            child: visits.when(
              skipLoadingOnReload: true,
              loading: () => const Center(child: CircularProgressIndicator()),

              error: (error, stack) => Center(child: Text(error.toString())),

              data: (graph) {
                if (graph.daySeries.isEmpty && graph.monthSeries.isEmpty) {
                  return const NoDataFoundText(text: 'No visits data');
                }
                return AnalyticsChartSection(
                  graph: graph,
                  title: 'Visits',
                  summaryBuilder: buildVisitCards,
                  onRefresh: () => ref.invalidate(visitsProvider),
                  getMinChartMax: (grouping) => switch (grouping) {
                    TimeGrouping.day => 100,
                    TimeGrouping.month => 3100,
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// enum ChartTopic { revenue, visits }

import 'package:fl_chart/fl_chart.dart';
import 'package:study_hall_management/features/analytics/models/chart_point.dart';
import 'package:study_hall_management/features/analytics/models/series_stats.dart';

class ChartSeries {
  /// e.g. "July 2026", "2026"
  final String label;

  /// The period represented by this series.
  /// For day series: first day of the month.
  /// For month series: first day of the year.
  final DateTime period;

  final List<ChartPoint> points;
  final List<FlSpot> spots;

  const ChartSeries({
    required this.label,
    required this.period,
    required this.points,
    required this.spots,
  });
}

class ChartData {
  /// One series per month, containing daily points.
  final List<ChartSeries> daySeries;

  /// One series per year, containing monthly points.
  final List<ChartSeries> monthSeries;

  const ChartData({required this.daySeries, required this.monthSeries});
}

extension ChartSeriesStatsX on ChartSeries {
  SeriesStats getStats(TimeGrouping grouping) {
    final total = points.fold<int>(0, (sum, point) => sum + point.value);

    final divisor = switch (grouping) {
      TimeGrouping.day => points.length,
      TimeGrouping.month => points.length,
    };

    final highest = points.reduce((a, b) => a.value >= b.value ? a : b);

    final nonZero = points.where((e) => e.value > 0).toList();

    final lowest = nonZero.isEmpty
        ? highest
        : nonZero.reduce((a, b) => a.value <= b.value ? a : b);

    return SeriesStats(
      total: total,
      average: total / divisor,
      highest: highest,
      lowest: lowest,
    );
  }
}

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/plan_purchases/data/plan_purchases_dao.dart';
import 'package:study_hall_management/features/visit_logs/data/visit_logs_dao.dart';
import 'package:study_hall_management/features/analytics/models/chart_point.dart';
import 'package:study_hall_management/features/analytics/models/chart_series.dart';

final revenueProvider = FutureProvider<ChartData>((ref) {
  return AnalyticsRepo(db: ref.read(db)).getRevenueGraph();
});

final visitsProvider = FutureProvider<ChartData>((ref) {
  return AnalyticsRepo(db: ref.read(db)).getVisitsGraph();
});

class AnalyticsRepo {
  const AnalyticsRepo({required this.db});

  final AppDatabase db;

  PlanPurchasesDao get planPurchasesDao => db.planPurchasesDao;
  VisitLogsDao get visitLogsDao => db.visitLogsDao;

  Future<ChartData> getRevenueGraph() async {
    final daily = await planPurchasesDao.getRevenue(TimeGrouping.day);
    final monthly = await planPurchasesDao.getRevenue(TimeGrouping.month);

    return ChartData(
      daySeries: ensureCurrentMonthSeries(buildMonthlyPeriods(daily)),
      monthSeries: ensureCurrentYearSeries(buildYearlyPeriods(monthly)),
    );
  }

  Future<ChartData> getVisitsGraph() async {
    final daily = await visitLogsDao.getVisitChartData(TimeGrouping.day);
    final monthly = await visitLogsDao.getVisitChartData(TimeGrouping.month);

    return ChartData(
      daySeries: ensureCurrentMonthSeries(buildMonthlyPeriods(daily)),
      monthSeries: ensureCurrentYearSeries(buildYearlyPeriods(monthly)),
    );
  }
}

List<ChartSeries> buildMonthlyPeriods(List<ChartPoint> points) {
  final grouped = <DateTime, List<ChartPoint>>{};

  for (final point in points) {
    final period = DateTime(point.date.year, point.date.month);

    grouped.putIfAbsent(period, () => []).add(point);
  }

  return grouped.entries.map((entry) {
    final filled = fillMissingDays(entry.value);

    return ChartSeries(
      label: DateFormat('MMMM yyyy').format(entry.key),
      period: entry.key,
      points: filled,
      spots: filled.indexed
          .map((e) => FlSpot(e.$1.toDouble(), e.$2.value.toDouble()))
          .toList(),
    );
  }).toList();
}

List<ChartSeries> buildYearlyPeriods(List<ChartPoint> points) {
  final grouped = <DateTime, List<ChartPoint>>{};

  for (final point in points) {
    final period = DateTime(point.date.year);

    grouped.putIfAbsent(period, () => []).add(point);
  }

  return grouped.entries.map((entry) {
    final filled = fillMissingMonths(entry.value);

    return ChartSeries(
      label: '${entry.key.year}',
      period: entry.key,
      points: filled,
      spots: filled.indexed
          .map((e) => FlSpot(e.$1.toDouble(), e.$2.value.toDouble()))
          .toList(),
    );
  }).toList();
}

List<ChartSeries> ensureCurrentMonthSeries(List<ChartSeries> series) {
  final now = DateTime.now();

  final exists = series.any(
    (e) => e.period.year == now.year && e.period.month == now.month,
  );

  if (exists) {
    return series;
  }

  final lastDay = DateTime(now.year, now.month + 1, 0).day;

  final points = List.generate(
    lastDay,
    (i) => ChartPoint(date: DateTime(now.year, now.month, i + 1), value: 0),
  );

  series.add(
    ChartSeries(
      label: DateFormat('MMMM yyyy').format(DateTime(now.year, now.month)),
      period: DateTime(now.year, now.month),
      points: points,
      spots: buildSpots(points),
    ),
  );

  series.sort((a, b) => a.period.compareTo(b.period));

  return series;
}

List<ChartSeries> ensureCurrentYearSeries(List<ChartSeries> series) {
  final now = DateTime.now();

  final exists = series.any((e) => e.period.year == now.year);

  if (exists) {
    return series;
  }

  final points = List.generate(
    12,
    (i) => ChartPoint(date: DateTime(now.year, i + 1), value: 0),
  );

  series.add(
    ChartSeries(
      label: '${now.year}',
      period: DateTime(now.year),
      points: points,
      spots: buildSpots(points),
    ),
  );

  series.sort((a, b) => a.period.compareTo(b.period));

  return series;
}

List<FlSpot> buildSpots(List<ChartPoint> points) {
  return points.indexed
      .map((e) => FlSpot(e.$1.toDouble(), e.$2.value.toDouble()))
      .toList();
}

List<ChartPoint> fillMissingDays(List<ChartPoint> existing) {
  if (existing.isEmpty) return [];

  final month = existing.first.date.month;
  final year = existing.first.date.year;

  final lastDay = DateTime(year, month + 1, 0).day;

  final map = {for (final e in existing) e.date.day: e};

  return List.generate(lastDay, (i) {
    final day = i + 1;

    return map[day] ?? ChartPoint(date: DateTime(year, month, day), value: 0);
  });
}

List<ChartPoint> fillMissingMonths(List<ChartPoint> existing) {
  if (existing.isEmpty) return [];

  final year = existing.first.date.year;

  final map = {for (final e in existing) e.date.month: e};

  return List.generate(12, (i) {
    final month = i + 1;

    return map[month] ?? ChartPoint(date: DateTime(year, month), value: 0);
  });
}

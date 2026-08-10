import 'package:study_hall_management/features/analytics/models/chart_point.dart';

class SeriesStats {
  const SeriesStats({
    required this.total,
    required this.average,
    required this.highest,
    required this.lowest,
  });

  final int total;
  final double average;

  final ChartPoint highest;
  final ChartPoint lowest;
}

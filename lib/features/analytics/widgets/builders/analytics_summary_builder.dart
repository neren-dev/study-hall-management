import 'package:study_hall_management/features/shared/summary_cards/summary_card_data.dart';
import 'package:study_hall_management/features/analytics/models/chart_point.dart';
import 'package:study_hall_management/features/analytics/models/series_stats.dart';

typedef AnalyticsSummaryBuilder =
    List<SummaryCardData> Function(SeriesStats stats, TimeGrouping grouping);

import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:study_hall_management/features/analytics/models/chart_point.dart';
import 'package:study_hall_management/features/analytics/models/chart_series.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';

class ChartBody extends StatelessWidget {
  const ChartBody({
    super.key,
    required this.grouping,
    required this.allowPrevious,
    required this.period,
    required this.allowNext,
    required this.goToPrevious,
    required this.goToNext,
    required this.getMinChartMax,
  });

  final TimeGrouping grouping;

  final double Function(TimeGrouping) getMinChartMax;
  final bool allowPrevious;
  final VoidCallback goToPrevious;
  final ChartSeries period;
  final bool allowNext;
  final VoidCallback goToNext;

  int get periodsLength => period.spots.length;

  int get maxYValue => period.points.fold(
    0,
    (previousValue, element) => max(previousValue, element.value),
  );

  @override
  Widget build(BuildContext context) {
    /// finds approx size for x-axis labels
    final xPainter = TextPainter(
      text: TextSpan(
        text: switch (grouping) {
          TimeGrouping.day => '77',
          TimeGrouping.month => 'Wmg',
        },
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 18),
      ),
      textScaler: MediaQuery.of(context).textScaler,
      textDirection: Directionality.of(context),
    )..layout();

    /// finds approx size for y-axis labels
    final yPainter = TextPainter(
      text: const TextSpan(text: '999K', style: TextStyle(fontSize: 20)),
      textScaler: MediaQuery.of(context).textScaler,
      textDirection: Directionality.of(context),
    )..layout();

    final screenWidth = MediaQuery.of(context).size.width;

    final double minChartMax = getMinChartMax(grouping);

    return LineChart(
      key: ValueKey(grouping),
      LineChartData(
        minX: -0.5,
        maxX: periodsLength - 0.5,
        minY: 0,
        maxY: max(minChartMax, niceYAxisMax(maxYValue)),
        lineTouchData: LineTouchData(
          handleBuiltInTouches: true,

          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (touchedSpots) {
              return touchedSpots.map((spot) {
                final point = period.points[spot.spotIndex];

                return LineTooltipItem(
                  '${point.value}\n'
                  '${switch (grouping) {
                    TimeGrouping.day => formatDateAsDDMMMYYYY(point.date),
                    TimeGrouping.month => DateFormat.MMMM().format(point.date),
                  }}',
                  const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                );
              }).toList();
            },
          ),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: yPainter.width,
              maxIncluded: false,
            ),
          ),

          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: (screenWidth < 700)
                  ? (screenWidth < 400)
                        ? 4
                        : 2
                  : 1,
              // because text can get rotated as vertical, so the height to be reserved should be width of text
              reservedSize: max(xPainter.width, xPainter.height),

              getTitlesWidget: (value, meta) {
                if (value != value.roundToDouble()) {
                  return const SizedBox();
                }

                final angle = -requiredRotation(
                  textWidth: xPainter.width,
                  textHeight: xPainter.height,
                  availableWidth: meta.parentAxisSize / periodsLength,
                );

                return SideTitleWidget(
                  meta: meta,
                  child: Transform.rotate(
                    angle: switch (grouping) {
                      TimeGrouping.day => 0,
                      TimeGrouping.month => angle,
                    },
                    alignment: Alignment.center,
                    child: Align(
                      alignment: Alignment.center,
                      child: SizedBox(
                        width: meta.parentAxisSize / periodsLength,
                        child: FittedBox(
                          fit: switch (grouping) {
                            TimeGrouping.day => BoxFit.none,
                            TimeGrouping.month => BoxFit.contain,
                          },
                          child: Text(
                            textAlign: TextAlign.center,
                            switch (grouping) {
                              TimeGrouping.day => DateFormat(
                                'd',
                              ).format(period.points[value.toInt()].date),

                              TimeGrouping.month => DateFormat(
                                'MMM',
                              ).format(period.points[value.toInt()].date),
                            },
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        gridData: FlGridData(
          drawVerticalLine: false,
          verticalInterval: 1,
          drawHorizontalLine: false,
        ),

        lineBarsData: [
          LineChartBarData(
            spots: period.spots,

            isCurved: true,

            preventCurveOverShooting: true,

            barWidth: 2,

            dotData: FlDotData(show: false),
          ),
        ],
      ),
    );
  }
}

double requiredRotation({
  required double textWidth,
  required double textHeight,
  required double availableWidth,
}) {
  if (textWidth <= availableWidth) return 0;

  for (double deg = 1; deg <= 90; deg++) {
    final rad = deg * pi / 180;

    final projected = textWidth * cos(rad) + textHeight * sin(rad);

    if (projected <= availableWidth) {
      return rad;
    }
  }

  return pi / 2;
}

double niceYAxisMax(int value) {
  if (value <= 0) return 100;

  final magnitude = pow(10, (log(value) / ln10).floor()).toDouble();
  final normalized = value / magnitude;

  double nice;

  if (normalized <= 1) {
    nice = 1;
  } else if (normalized <= 2) {
    nice = 2;
  } else if (normalized <= 5) {
    nice = 5;
  } else {
    nice = 10;
  }

  double headroom = magnitude / 10;
  return nice * magnitude + headroom;
}

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/theme_helpers.dart';
import 'package:study_hall_management/core/widgets/texts/no_data_found.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';
import 'package:study_hall_management/features/shared/paginated_logs/widget/time_header.dart';
import 'package:study_hall_management/features/visit_logs/model/visit_log_day_group.dart';
import 'package:study_hall_management/features/shared/helpers/measure_text_height.dart';
import 'package:study_hall_management/features/visit_logs/widgets/visit_log_card.dart';
import 'package:study_hall_management/features/visit_logs/widgets/visit_logs_grid.dart';

class VisitLogsListSliver extends StatelessWidget {
  const VisitLogsListSliver({
    super.key,
    required this.items,
    required this.loadingMore,
    required this.onRefresh,
    this.showAction = true,
  });

  final List<VisitLog> items;
  final bool loadingMore;
  final bool showAction;

  final Future<void> Function() onRefresh;

  TextStyle getTitleStyle(Color color) => TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: color,
  );

  TextStyle getTimeStyle(Color color) => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: color,
  );

  TextStyle getActionStyle(Color color) => TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: color,
  );

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty && !loadingMore) {
      return const SliverToBoxAdapter(
        child: NoDataFoundText(text: 'No records found'),
      );
    }

    final groups = groupLogs(items);

    return SliverLayoutBuilder(
      builder: (context, constraints) {
        const minWidth = 400.0;
        const spacing = 16.0;

        final width = constraints.crossAxisExtent;
        final columns = (width / minWidth).floor().clamp(1, 100);

        final fg = AppThemeHelpers.fgBlackOrWhite(context);
        final secondary = AppThemeHelpers.isDark(context)
            ? Colors.white60
            : Colors.black54;

        // Text
        final titleStyle = getTitleStyle(fg);
        final timeStyle = getTimeStyle(secondary);
        final actionStyle = getActionStyle(fg);

        double cardHeight = _getCardHeight(
          context: context,
          showAction: showAction,
          titleStyle: titleStyle,
          timeStyle: timeStyle,
          actionStyle: actionStyle,
        );

        return SliverMainAxisGroup(
          slivers: [
            for (final group in groups)
              SliverMainAxisGroup(
                slivers: [
                  SliverToBoxAdapter(child: TimeHeaderWidget(time: group.day)),

                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                    sliver: VisitLogsGrid(
                      items: group.items,
                      showAction: showAction,
                      cardHeight: cardHeight,
                      spacing: spacing,
                      columns: columns,
                      titleStyle: titleStyle,
                      timeStyle: timeStyle,
                      actionStyle: actionStyle,
                    ),
                  ),
                ],
              ),

            if (loadingMore)
              const SliverToBoxAdapter(
                child: SizedBox(
                  height: 72,
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
          ],
        );
      },
    );
  }
}

double _getCardHeight({
  required BuildContext context,
  required bool showAction,
  required TextStyle titleStyle,
  required TextStyle timeStyle,
  required TextStyle actionStyle,
}) {
  final titleHeight = measureTextHeight(
    context: context,
    text: 'Student Name\nStudent Name',
    style: titleStyle,
    maxLines: VisitLogCard.titleMaxLines,
  ).ceilToDouble();

  final timeHeight = measureTextHeight(
    context: context,
    text: formatTimeAsHHMMa(DateTime.now()),
    style: timeStyle,
    maxLines: 1,
  ).ceilToDouble();

  final actionHeight = measureTextHeight(
    context: context,
    text: 'Entered',
    style: actionStyle,
    maxLines: 1,
  ).ceilToDouble();

  final firstRowHeight = max(titleHeight, timeHeight);

  final secondRowHeight = max(actionHeight, VisitLogCard.actionIconSize);

  final cardHeight =
      8 +
      VisitLogCard.cardPadding.vertical +
      firstRowHeight +
      (showAction ? VisitLogCard.actionTopSpacing + secondRowHeight : 0)
          .ceilToDouble();
  return cardHeight;
}

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/theme_helpers.dart';
import 'package:study_hall_management/core/widgets/texts/no_data_found.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/plan_purchases/model/plan_purchase_day_group.dart';
import 'package:study_hall_management/features/plan_purchases/widgets/plan_purchase_card.dart';
import 'package:study_hall_management/features/plan_purchases/widgets/plan_purchases_grid.dart';
import 'package:study_hall_management/features/shared/helpers/measure_text_height.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';
import 'package:study_hall_management/features/shared/paginated_logs/widget/time_header.dart';

class PlanPurchasesListSliver extends StatelessWidget {
  const PlanPurchasesListSliver({
    super.key,
    required this.items,
    required this.loadingMore,
    required this.onRefresh,
  });

  final List<PlanPurchase> items;
  final bool loadingMore;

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

  TextStyle getInfoStyle(Color color) => TextStyle(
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

    final groups = groupPlanPurchases(items);

    final fg = AppThemeHelpers.fgBlackOrWhite(context);
    final secondary = AppThemeHelpers.isDark(context)
        ? Colors.white60
        : Colors.black54;

    // Text
    final titleStyle = getTitleStyle(fg);
    final timeStyle = getTimeStyle(secondary);
    final infoStyle = getInfoStyle(fg);

    final cardHeight = _getCardHeight(
      context: context,
      titleStyle: titleStyle,
      timeStyle: timeStyle,
      infoStyle: infoStyle,
    );

    return SliverMainAxisGroup(
      slivers: [
        for (final group in groups)
          SliverMainAxisGroup(
            slivers: [
              SliverToBoxAdapter(child: TimeHeaderWidget(time: group.day)),

              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                sliver: PlanPurchasesGrid(
                  items: group.items,
                  titleStyle: titleStyle,
                  timeStyle: timeStyle,
                  infoStyle: infoStyle,
                  cardHeight: cardHeight,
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
  }
}

double _getCardHeight({
  required BuildContext context,
  required TextStyle titleStyle,
  required TextStyle timeStyle,
  required TextStyle infoStyle,
}) {
  final titleHeight = measureTextHeight(
    context: context,
    text: 'Student Name\nStudent Name',
    style: titleStyle,
    maxLines: PlanPurchaseCard.titleMaxLines,
  ).ceilToDouble();

  final timeHeight = measureTextHeight(
    context: context,
    text: formatTimeAsHHMMa(DateTime.now()),
    style: timeStyle,
    maxLines: 1,
  ).ceilToDouble();

  final planHeight = measureTextHeight(
    context: context,
    text: 'Premium Monthly Plan',
    style: infoStyle,
    maxLines: 1,
  ).ceilToDouble();

  final firstRowHeight = max(titleHeight, timeHeight);

  final secondRowHeight = max(planHeight, PlanPurchaseCard.infoIconSize);

  final cardHeight =
      8 +
      PlanPurchaseCard.cardPadding.vertical +
      firstRowHeight +
      PlanPurchaseCard.infoTopSpacing +
      secondRowHeight;
  return cardHeight;
}

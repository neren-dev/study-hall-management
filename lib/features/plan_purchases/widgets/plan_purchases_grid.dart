import 'package:flutter/material.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/plan_purchases/widgets/plan_purchase_card.dart';

class PlanPurchasesGrid extends StatelessWidget {
  const PlanPurchasesGrid({
    super.key,
    required this.items,
    required this.titleStyle,
    required this.timeStyle,
    required this.infoStyle,
    required this.cardHeight,
  });

  final List<PlanPurchase> items;
  final TextStyle titleStyle;
  final TextStyle timeStyle;
  final TextStyle infoStyle;
  final double cardHeight;

  @override
  Widget build(BuildContext context) {
    return SliverLayoutBuilder(
      builder: (_, constraints) {
        const minWidth = 400.0;
        const spacing = 16.0;

        final width = constraints.crossAxisExtent;
        final columns = (width / minWidth).floor().clamp(1, 100);

        return SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (_, index) => PlanPurchaseCard(
              item: items[index],
              titleStyle: titleStyle,
              timeStyle: timeStyle,
              infoStyle: infoStyle,
            ),
            childCount: items.length,
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: spacing,
            mainAxisSpacing: spacing,
            mainAxisExtent: cardHeight,
          ),
        );
      },
    );
  }
}

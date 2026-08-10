import 'package:flutter/material.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/visit_logs/widgets/visit_log_card.dart';

class VisitLogsGrid extends StatelessWidget {
  const VisitLogsGrid({
    super.key,
    required this.items,
    required this.showAction,
    required this.cardHeight,
    required this.spacing,
    required this.columns,
    required this.titleStyle,
    required this.timeStyle,
    required this.actionStyle,
  });

  final List<VisitLog> items;
  final bool showAction;
  final double cardHeight;
  final double spacing;
  final int columns;
  final TextStyle titleStyle;
  final TextStyle timeStyle;
  final TextStyle actionStyle;

  @override
  Widget build(BuildContext context) {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        (_, index) => VisitLogCard(
          item: items[index],
          showAction: showAction,
          titleStyle: titleStyle,
          timeStyle: timeStyle,
          actionStyle: actionStyle,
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
  }
}

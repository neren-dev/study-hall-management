import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/visit_histories.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';

class VisitLogCard extends StatelessWidget {
  const VisitLogCard({
    super.key,
    required this.item,
    required this.showAction,
    required this.titleStyle,
    required this.timeStyle,
    required this.actionStyle,
  });

  final VisitLog item;
  final bool showAction;
  final TextStyle titleStyle;
  final TextStyle timeStyle;
  final TextStyle actionStyle;

  // Layout
  static const cardPadding = EdgeInsets.all(16);
  static const titleMaxLines = 2;
  static const actionTopSpacing = 12.0;
  static const actionIconSize = 18.0;

  bool get entered => item.actionType == StudentActionType.enter;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: .5,
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: cardPadding,
        child: Column(
          mainAxisAlignment: .spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Flexible(
                  child: Text(
                    item.studentName,
                    maxLines: titleMaxLines,
                    overflow: TextOverflow.ellipsis,
                    style: titleStyle,
                  ),
                ),

                Text(formatTimeAsHHMMa(item.time), style: timeStyle),
              ],
            ),

            if (showAction) ...[
              const SizedBox(height: actionTopSpacing),

              Row(
                spacing: 8,
                children: [
                  SizedBox.square(
                    dimension: actionIconSize,
                    child: Icon(
                      entered ? AppIcons.login : AppIcons.logout,
                      size: actionIconSize,
                      color: entered ? Colors.green : Colors.red,
                    ),
                  ),

                  Expanded(
                    child: Text(
                      entered ? 'Entered' : 'Exited',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: actionStyle,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

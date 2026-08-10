import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';
import 'package:study_hall_management/features/plan_purchases/widgets/plan_purchase_details_dialog.dart';

class PlanPurchaseCard extends StatelessWidget {
  const PlanPurchaseCard({
    super.key,
    required this.item,
    required this.titleStyle,
    required this.timeStyle,
    required this.infoStyle,
  });

  final PlanPurchase item;
  final TextStyle titleStyle;
  final TextStyle timeStyle;
  final TextStyle infoStyle;

  // Layout
  static const cardPadding = EdgeInsets.all(16);
  static const titleMaxLines = 2;
  static const infoTopSpacing = 12.0;
  static const infoIconSize = 18.0;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: .5,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          showDialog(
            context: context,
            builder: (_) => PlanPurchaseDetailsDialog(planPurchase: item),
          );
        },
        child: Padding(
          padding: cardPadding,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      item.snapshotStudentName,
                      maxLines: titleMaxLines,
                      overflow: TextOverflow.ellipsis,
                      style: titleStyle,
                    ),
                  ),

                  Text(formatTimeAsHHMMa(item.purchasedAt), style: timeStyle),
                ],
              ),

              const SizedBox(height: infoTopSpacing),

              Row(
                spacing: 8,
                children: [
                  const SizedBox.square(
                    dimension: infoIconSize,
                    child: Icon(
                      AppIcons.receiptLongRounded,
                      size: infoIconSize,
                      color: Colors.blue,
                    ),
                  ),

                  Expanded(
                    child: Text(
                      item.snapshotPlanName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: infoStyle,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

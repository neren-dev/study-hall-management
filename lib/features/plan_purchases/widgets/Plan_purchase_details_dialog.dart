import 'package:flutter/material.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/profile_item_card.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';

class PlanPurchaseDetailsDialog extends StatelessWidget {
  const PlanPurchaseDetailsDialog({super.key, required this.planPurchase});

  final PlanPurchase planPurchase;

  @override
  Widget build(BuildContext context) {
    return AppCommonDialog(
      children: [
        const AppDialogTitle(title: 'Details'),

        ProfileItemCard(
          headerText: 'Plan Name : ',
          text: planPurchase.snapshotPlanName,
        ),
        ProfileItemCard(
          headerText: 'Student Name : ',
          text: planPurchase.snapshotStudentName,
        ),
        ProfileItemCard(
          headerText: 'Purchased At : ',
          text: formatDateAsDDMMMYYYYHHMMa(planPurchase.purchasedAt),
        ),
        ProfileItemCard(
          headerText: 'Daily Time Limit : ',
          text: formatMinutes(planPurchase.dailyMinuteLimit),
        ),
        ProfileItemCard(
          headerText: 'Validity (in Days) : ',
          text: planPurchase.validityInDays.toString(),
        ),
        ProfileItemCard(
          headerText: 'Was Reactivated : ',
          text: planPurchase.isReactivated ? 'Yes' : 'No',
        ),
        ProfileItemCard(
          headerText: 'Student Id : ',
          text: planPurchase.studentId,
        ),
      ],
    );
  }
}

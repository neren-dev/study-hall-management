import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/app/providers/current_time_provider.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/features/shared/plans/plan_button.dart';
import 'package:study_hall_management/features/shared/plans/plan_display_data.dart';

class PlanInfoDialog extends ConsumerWidget {
  const PlanInfoDialog({
    super.key,
    this.btn,
    this.canClose = true,
    this.title,

    required this.planDisplayData,
  });

  final bool canClose;
  final String? title;

  /// a button (usually) to place at the end of plans info list to add some action on pressed
  final Widget? btn;

  final PlanDisplayData planDisplayData;

  @override
  Widget build(BuildContext context, ref) {
    final currentTime = ref.watch(currentTimeProvider).value ?? DateTime.now();

    return PopScope(
      canPop: canClose,
      child: AppCommonDialog(
        children: [
          AppDialogTitle(
            title: title ?? planDisplayData.name,
            canClose: canClose,
          ),

          Column(
            crossAxisAlignment: .start,

            spacing: 6,
            children: [
              Row(
                spacing: 8,
                children: [
                  PlanButton.currencyIcon(),
                  Expanded(
                    child: Text('Price (in INR) : ₹${planDisplayData.price}'),
                  ),
                ],
              ),

              PlanButton.dailyTimeRow(
                dailyInitialLimit: planDisplayData.dailyInitialLimit,
                dailyTimeLeft: planDisplayData.dailyTimeLeft,
              ),

              PlanButton.expiryRow(
                currentTime: currentTime,
                validityInDays: planDisplayData.validityInDays,
                expiresAt: planDisplayData.expiresAt,
              ),

              if (planDisplayData.lastDailyResetAt != null)
                PlanButton.lastDailyResetText(
                  lastDailyResetAt: planDisplayData.lastDailyResetAt!,
                ),

              PlanButton.planSectionsCard(
                context: context,
                floorsCoverage: planDisplayData.floorCoverage,
              ),
            ],
          ),

          if (btn != null) ...[const Divider(), btn!],
        ],
      ),
    );
  }
}

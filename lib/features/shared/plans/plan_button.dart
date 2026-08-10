import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/app/providers/current_time_provider.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/themes/buttons/elevated.dart';
import 'package:study_hall_management/core/themes/theme_helpers.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/shared/plans/plan_display_data.dart';
import 'package:study_hall_management/features/shared/plans/plan_sections_card.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';
import 'package:study_hall_management/features/students/models/student_plan.dart';

class PlanButtonActions {
  const PlanButtonActions({
    this.onPressed,
    this.onLongPress,
    this.isSelected = false,
  });

  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final bool isSelected;
}

class PlanButton extends ConsumerWidget {
  const PlanButton({
    super.key,
    this.maxWidth = 500,
    required this.planDisplayData,

    this.actions,
    this.extraWidgets,
  });

  final double maxWidth;
  final PlanDisplayData planDisplayData;

  final PlanButtonActions? actions;

  final List<Widget>? extraWidgets;

  static const nameTextStyle = TextStyle(
    fontSize: 16.5,
    fontWeight: FontWeight.w600,
  );

  @override
  Widget build(BuildContext context, ref) {
    final currentTime = ref.watch(currentTimeProvider).value ?? DateTime.now();

    final isDisabled =
        actions != null &&
        (actions?.onPressed == null && actions?.onLongPress == null);

    final body = Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        spacing: 4,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(planDisplayData.name, style: nameTextStyle, maxLines: 2),

          priceRow(price: planDisplayData.price, isDisabled: isDisabled),

          ...?extraWidgets,

          dailyTimeRow(
            dailyInitialLimit: planDisplayData.dailyInitialLimit,
            dailyTimeLeft: planDisplayData.dailyTimeLeft,
          ),

          expiryRow(
            currentTime: currentTime,
            validityInDays: planDisplayData.validityInDays,
            expiresAt: planDisplayData.expiresAt,
          ),

          if (planDisplayData.lastDailyResetAt != null)
            lastDailyResetText(
              lastDailyResetAt: planDisplayData.lastDailyResetAt!,
            ),

          planSectionsCard(
            context: context,
            isDisabled: isDisabled,
            floorsCoverage: planDisplayData.floorCoverage,
          ),
        ],
      ),
    );

    final child = ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: actions == null
            ? Card(shape: AppElevatedButton.commonBtnCardBorder, child: body)
            : ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: AppElevatedButton.commonBtnCardBorder,
                  backgroundColor: actions!.isSelected
                      ? Colors.blue.withAlpha(100)
                      : null,
                  foregroundColor: AppThemeHelpers.fgBlackOrWhite(context),
                ),
                onPressed: actions!.onPressed,
                onLongPress: actions!.onLongPress,
                child: body,
              ),
      ),
    );

    return child;
  }

  static Icon currencyIcon({bool isDisabled = false}) => Icon(
    AppIcons.currencyRupeeCircle,
    color: Colors.amber.shade800.withAlpha(isDisabled ? 200 : 255),
  );

  static Widget priceRow({required num price, bool isDisabled = false}) {
    return Row(
      spacing: 8,
      children: [
        currencyIcon(isDisabled: isDisabled),
        Expanded(child: Text('$price')),
      ],
    );
  }

  static Widget dailyTimeRow({
    required int dailyInitialLimit,
    int? dailyTimeLeft,
  }) {
    return Row(
      spacing: 8,
      children: [
        const Icon(AppIcons.clockArrowDown),
        Expanded(
          child: Text(
            dailyTimeLeft != null
                ? 'Remaining : ${formatMinutes(dailyTimeLeft)} (of ${formatMinutes(dailyInitialLimit)})'
                : 'Daily Limit : ${formatMinutes(dailyInitialLimit)}',
          ),
        ),
      ],
    );
  }

  static Widget expiryRow({
    required DateTime currentTime,
    required int validityInDays,
    DateTime? expiresAt,
  }) {
    final validTill =
        expiresAt ??
        StudentPlanWithFloors.calculatePlanExpiry(currentTime, validityInDays);

    final validTillFormatted = formatDateAsDDMMMYYYYHHMMa(validTill);

    final validityDaysLeft = StudentPlanWithFloors.calculatePlanValidDaysLeft(
      currentTime,
      validTill,
    );

    final daysLeftSuffix = validityDaysLeft == 1 ? 'day' : 'days';

    return Row(
      spacing: 8,
      children: [
        const Icon(AppIcons.calendarClock),
        Expanded(
          child: Text(
            'Expires : $validTillFormatted ($validityDaysLeft $daysLeftSuffix left)',
          ),
        ),
      ],
    );
  }

  static Widget lastDailyResetText({required DateTime lastDailyResetAt}) {
    return Text(
      'Last Daily Reset On : ${formatDateAsDDMMMYYYY(lastDailyResetAt)}',
    );
  }

  static Widget planSectionsCard({
    required BuildContext context,
    required List<FloorCoverage> floorsCoverage,
    bool isDisabled = false,
    double maxHeight = 200,
  }) {
    return PlanSectionsCard(
      maxHeight: maxHeight,
      isDisabled: isDisabled,
      floorsCoverage: floorsCoverage,
      parent: (child) => Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: AppThemeHelpers.isDark(context)
                ? Colors.grey
                : Colors.blueGrey,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(12)),
        ),
        child: child,
      ),
    );
  }
}

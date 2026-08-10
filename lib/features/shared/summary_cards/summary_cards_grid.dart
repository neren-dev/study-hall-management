import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/miscellaneous/common_grid_wrapper.dart';
import 'package:study_hall_management/core/themes/theme_helpers.dart';
import 'package:study_hall_management/features/shared/summary_cards/summary_card_data.dart';
import 'package:study_hall_management/features/shared/summary_cards/summary_card.dart';

class SummaryCardsGrid extends StatelessWidget {
  const SummaryCardsGrid({
    super.key,
    required this.title,
    required this.stats,
    this.showSubtitle = true,
  });

  final String title;
  final List<SummaryCardData> stats;
  final bool showSubtitle;

  @override
  Widget build(BuildContext context) {
    final cardTextPainter = TextPainter(
      text: TextSpan(
        text: 'Average / Month',
        children: [
          const TextSpan(
            text: '\n₹9999999',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          if (showSubtitle)
            TextSpan(text: '\nSept 29', style: TextStyle(fontSize: 12)),
        ],
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      maxLines: 6,
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.of(context).textScaler,
    )..layout();

    final typicalWidth = cardTextPainter.width + 8 * 2 + 18;
    final typicalHeight = cardTextPainter.height + 8 * 4;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Container(
        decoration: BoxDecoration(
          color: AppThemeHelpers.isDark(context)
              ? Color.fromARGB(255, 11, 37, 57)
              : Colors.grey.shade100,
          border: Border.all(
            color: AppThemeHelpers.isDark(context)
                ? Colors.grey.shade500
                : Colors.blueGrey.shade700,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: .min,

          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(4),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  const spacing = 8.0;

                  final canFit4 =
                      constraints.maxWidth >= 4 * typicalWidth + 3 * spacing;

                  final canFit2 =
                      constraints.maxWidth >= 2 * typicalWidth + spacing;

                  final crossAxisCount = canFit4
                      ? 4
                      : canFit2
                      ? 2
                      : 1;

                  return CommonNotScrollableGridWrapper(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisExtent: typicalHeight + 12,
                    ),
                    children: [
                      for (final stat in stats)
                        SummaryCard(data: stat, showSubtitle: showSubtitle),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

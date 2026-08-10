import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/themes/overlays/dialog.dart';
import 'package:study_hall_management/features/analytics/models/chart_point.dart';

mixin AnalyticsChartHeaderMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {}

class AnalyticsChartHeader extends StatelessWidget {
  const AnalyticsChartHeader({
    super.key,
    required this.switchGrouping,
    required this.title,
    required this.onPressed,
  });

  final void Function(TimeGrouping) switchGrouping;

  final VoidCallback onPressed;

  final String title;

  @override
  Widget build(BuildContext context) {
    /// put the largest title text of this screen for consistency in layout
    final titleTextPainter = TextPainter(
      text: TextSpan(text: 'Revenue', style: titleTextStyle),
      maxLines: 1,
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.of(context).textScaler,
    )..layout();

    final dropDownMenuTextPainter = TextPainter(
      text: TextSpan(text: 'Month'),
      maxLines: 1,
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.of(context).textScaler,
    )..layout();

    final dropDownMenuWidth = dropDownMenuTextPainter.width + 100;

    const double wrapSpacing = 20;
    const double rowSpacing = 10;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool canFit =
              titleTextPainter.width +
                  dropDownMenuWidth +
                  wrapSpacing +
                  rowSpacing +
                  48 <
              constraints.maxWidth;
          return Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: .end,

            spacing: wrapSpacing,
            runSpacing: 14,

            children: [
              titleText(title),
              SizedBox(
                width: canFit ? null : constraints.maxWidth,
                child: Wrap(
                  spacing: rowSpacing,

                  alignment: .spaceBetween,

                  crossAxisAlignment: .center,

                  children: [
                    SizedBox(
                      width: dropDownMenuWidth,
                      child: DropdownMenu<TimeGrouping>(
                        initialSelection: TimeGrouping.day,
                        selectOnly: true,
                        onSelected: (value) {
                          if (value != null) {
                            switchGrouping(value);
                          }
                        },
                        dropdownMenuEntries: TimeGrouping.values.map((
                          grouping,
                        ) {
                          return DropdownMenuEntry(
                            value: grouping,
                            label: grouping.getName,
                          );
                        }).toList(),
                      ),
                    ),

                    refreshButton(onPressed),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  static IconButton refreshButton(VoidCallback onPressed) {
    return IconButton(
      onPressed: onPressed,
      icon: const Icon(AppIcons.refresh),
      tooltip: 'Refresh',
    );
  }

  static Text titleText(String text) {
    return Text(text, style: titleTextStyle, overflow: TextOverflow.ellipsis);
  }
}

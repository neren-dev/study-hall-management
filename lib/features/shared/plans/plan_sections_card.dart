import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/theme_helpers.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';

class PlanSectionsCard extends StatelessWidget {
  const PlanSectionsCard({
    super.key,
    required this.floorsCoverage,
    required this.parent,
    this.noSectionsText,
    this.isDisabled = false,
    this.maxHeight = 200,
  });

  final List<FloorCoverage> floorsCoverage;
  final Widget Function(Widget) parent;
  final Widget? noSectionsText;
  final bool isDisabled;
  final double maxHeight;

  static const boldTextStyle = TextStyle(fontWeight: FontWeight.w600);

  @override
  Widget build(BuildContext context) {
    return parent(
      ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: SingleChildScrollView(
          child: Theme(
            data: Theme.of(context).copyWith(
              textTheme: TextTheme.of(context)
                ..bodyMedium?.copyWith(
                  color: AppThemeHelpers.fgBlackOrWhite(
                    context,
                  ).withAlpha(isDisabled ? 210 : 255),
                ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: floorsCoverage.isEmpty
                  ? noSectionsText ??
                        const Text('No sections added for this plan.')
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: listText(floorsCoverage),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  static List<Widget> listText(List<FloorCoverage> fws) {
    return [
      const Text(
        'Available for : ',
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      const Divider(height: 8),
      for (final f in fws) ...[
        Text('Floor : ${f.floor.name}', style: boldTextStyle),
        Text(
          f.sections.map((elem) => elem.name).join(', '),
          maxLines: null,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ];
  }
}

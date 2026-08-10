import 'package:flutter/material.dart';
import 'package:study_hall_management/features/shared/summary_cards/summary_card_data.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key,
    required this.data,
    required this.showSubtitle,
  });

  final SummaryCardData data;
  final bool showSubtitle;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 300),
      child: Card(
        surfaceTintColor: data.borderColor,
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: (data.borderColor ?? Colors.transparent).withAlpha(215),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: .min,
            children: [
              Row(
                spacing: 4,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (data.icon != null) ...[
                    Icon(
                      data.icon,
                      size: 18,
                      fill: data.iconFill,
                      color: data.borderColor,
                    ),
                  ],
                  Flexible(
                    child: FittedBox(
                      fit: .scaleDown,
                      child: Text(
                        data.title,
                        maxLines: 1,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),

              FittedBox(
                fit: .scaleDown,
                child: Text(
                  data.value,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: data.valueColor ?? data.borderColor,
                  ),
                ),
              ),

              Builder(
                builder: (context) {
                  if (!showSubtitle) {
                    return SizedBox.shrink();
                  }
                  if (data.subtitle != null) {
                    return FittedBox(
                      fit: .scaleDown,
                      child: Text(
                        data.subtitle!,
                        maxLines: 1,
                        style: const TextStyle(fontSize: 12),
                        textAlign: TextAlign.center,
                      ),
                    );
                  } else {
                    return SizedBox(
                      height: (TextPainter(
                        text: const TextSpan(
                          text: 'Ag',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        textDirection: Directionality.of(context),
                        textScaler: MediaQuery.of(context).textScaler,
                      )..layout()).height,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

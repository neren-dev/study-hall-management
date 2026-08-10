import 'package:flutter/material.dart';

/// Parent should provide a [SingleChildScrollView] with child as [Center] widget and then its child as [ConstrainedColumnCard]
///
/// Theme of text of any text in children, directly or indirectly, will be of color as [onPrimary]
class ConstrainedColumnCard extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  const ConstrainedColumnCard({
    super.key,
    required this.children,
    this.spacing = 30,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 500),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              spacing: spacing,
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

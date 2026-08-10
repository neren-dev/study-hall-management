import 'package:flutter/material.dart';

class CommonNotScrollableGridWrapper extends StatelessWidget {
  const CommonNotScrollableGridWrapper({
    super.key,
    required this.gridDelegate,
    required this.children,
  });

  final SliverGridDelegate gridDelegate;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return GridView(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      primary: false,
      gridDelegate: gridDelegate,
      children: children,
    );
  }
}

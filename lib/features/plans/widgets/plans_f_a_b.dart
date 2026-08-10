import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/features/plans/widgets/plan_enter_dialog.dart';

class PlansFAB extends StatelessWidget {
  const PlansFAB({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const PlanEnterDialog(),
        );
      },
      tooltip: 'Add Plan',
      heroTag: 'Plans FAB',
      child: const Icon(AppIcons.add),
    );
  }
}

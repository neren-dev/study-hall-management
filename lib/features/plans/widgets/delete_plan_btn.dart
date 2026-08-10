import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/plans/logic/plans_repo.dart';
import 'package:study_hall_management/core/widgets/dialogs/confirm_dialog.dart';

class DeletePlanBtn extends ConsumerWidget {
  const DeletePlanBtn({super.key, required this.plan});

  final Plan plan;

  @override
  Widget build(BuildContext context, ref) {
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: Colors.red,
        overlayColor: Colors.white.withValues(alpha: 0.17),
      ),
      onPressed: () async {
        final bool? result = await ConfirmDialog.showDeleteConfirmationDialog(
          context,
        );

        if (result == true && context.mounted) {
          PlansRepo(db: ref.read(db)).deletePlan(plan: plan);
          Navigator.maybeOf(context)?.pop();
        }
      },
      child: const Text('Delete', style: TextStyle(color: Colors.white)),
    );
  }
}

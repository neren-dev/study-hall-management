import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/plans/models/plan.dart';
import 'package:study_hall_management/features/plans/logic/plans_with_floors_provider.dart';
import 'package:study_hall_management/features/plans/widgets/delete_plan_btn.dart';
import 'package:study_hall_management/features/plans/widgets/plan_enter_dialog.dart';
import 'package:study_hall_management/features/shared/plans/plan_display_data.dart';
import 'package:study_hall_management/features/shared/plans/plan_info_dialog.dart';
import 'package:study_hall_management/core/widgets/texts/error.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading.dart';
import 'package:study_hall_management/core/widgets/texts/no_data_found.dart';
import 'package:study_hall_management/features/plans/widgets/plans_f_a_b.dart';
import 'package:study_hall_management/app/widgets/app_drawer.dart';
import 'package:study_hall_management/features/shared/plans/plan_button.dart';

class PlansScreen extends ConsumerWidget {
  const PlansScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plansWithFloorsStream = ref.watch(plansWithFloorsProvider);
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(title: Text(Screen.plans.title)),
      floatingActionButton: const PlansFAB(),
      body: plansWithFloorsStream.when(
        data: (plansWithFloors) {
          if (plansWithFloors.isEmpty) {
            return const NoDataFoundText(
              text: 'Plans have not been added yet.',
            );
          }
          return SingleChildScrollView(
            child: LayoutBuilder(
              builder: (context, constraints) {
                const spacing = 0.0;

                const breakpoint1 = 600.0;
                const breakpoint2 = 900.0;
                const breakpoint3 = 1500.0;
                const targetWidth = 400.0;

                final width = constraints.maxWidth;

                final columns = switch (width) {
                  <= breakpoint1 => 1,
                  <= breakpoint2 => 2,
                  <= breakpoint3 => 3,
                  _ => (width / targetWidth).floor(),
                };

                final itemWidth = width / columns;

                return Wrap(
                  spacing: spacing,
                  runSpacing: 20,
                  children: plansWithFloors
                      .map(
                        (planWithFloors) => PlansListButton(
                          planWithFloors: planWithFloors,
                          maxWidth: itemWidth,
                        ),
                      )
                      .toList(),
                );
              },
            ),
          );
        },
        error: (error, st) {
          return CustomErrorWidget(error: error, st: st);
        },
        loading: () {
          return const CustomLoadingWidget();
        },
      ),
    );
  }
}

class PlansListButton extends StatelessWidget {
  const PlansListButton({
    super.key,
    required this.planWithFloors,
    this.maxWidth = 500,
  });

  final PlanWithFloors planWithFloors;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return PlanButton(
      maxWidth: maxWidth,
      planDisplayData: PlanDisplayData.fromPlanWithFloors(planWithFloors),
      actions: PlanButtonActions(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => PlanEnterDialog(editPlan: planWithFloors),
          );
        },
        onLongPress: () {
          showDialog(
            context: context,
            builder: (context) {
              return PlanInfoDialog(
                planDisplayData: PlanDisplayData.fromPlanWithFloors(
                  planWithFloors,
                ),
                btn: DeletePlanBtn(plan: planWithFloors.toPlan),
              );
            },
          );
        },
      ),
    );
  }
}

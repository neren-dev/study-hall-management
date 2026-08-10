import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/core/widgets/texts/custom_text_field.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/core/widgets/texts/no_data_found.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/plans/models/plan.dart';
import 'package:study_hall_management/features/plans/logic/plans_with_floors_provider.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';
import 'package:study_hall_management/core/widgets/dialogs/confirm_dialog.dart';
import 'package:study_hall_management/core/widgets/texts/error.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading.dart';
import 'package:study_hall_management/features/shared/plans/plan_display_data.dart';
import 'package:study_hall_management/features/students/logic/student_repo.dart';
import 'package:study_hall_management/features/shared/plans/plan_button.dart';

class AddStudentPlanDialog extends ConsumerStatefulWidget {
  const AddStudentPlanDialog({super.key, required this.student});
  final Student student;
  @override
  ConsumerState<AddStudentPlanDialog> createState() =>
      _AddStudentPlanDialogState();
}

class _AddStudentPlanDialogState extends ConsumerState<AddStudentPlanDialog> {
  final TextEditingController searchController = TextEditingController();

  final searchFieldKey = GlobalKey();

  String query = '';
  SearchPlanBy searchBy = SearchPlanBy.planName;
  PlanWithFloors? selectedPlan;
  bool isSaving = false;

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final plansWithFloorsStream = ref.watch(plansWithFloorsProvider);

    final repo = StudentRepo(db: ref.read(db));

    List<Widget> body() {
      return plansWithFloorsStream.when(
        data: (plansWithFloors) {
          if (plansWithFloors.isEmpty) {
            return const [NoDataFoundText(text: 'No plan added')];
          }

          final filteredPlansWithFloors = plansWithFloors
              .where(matchQuery)
              .toList();

          if (filteredPlansWithFloors.isEmpty) {
            return const [NoDataFoundText(text: 'No result found')];
          }

          return bodyOnProperData(context, filteredPlansWithFloors, repo);
        },
        error: (e, st) => [CustomErrorWidget(error: e, st: st)],
        loading: () => const [CustomLoadingWidget()],
      );
    }

    return PopScope(
      canPop: !isSaving,
      child: AppCommonDialog(
        children: [
          AppDialogTitle(
            title: 'Select a plan to purchase',
            canClose: !isSaving,
          ),
          ...body(),
        ],
      ),
    );
  }

  List<Widget> bodyOnProperData(
    BuildContext context,
    List<PlanWithFloors> filteredPlansWithFloors,
    StudentRepo repo,
  ) {
    return [
      AsyncScaleButton.elevated(
        isDisabled: isSaving || (selectedPlan == null),
        isActive: isSaving,
        onPressed: () async {
          if (selectedPlan == null) return;
          try {
            final bool? result = await showDialog<bool>(
              context: context,
              builder: (context) => const ConfirmDialog(),
            );
            if (result != true) {
              return;
            }
            isSaving = true;
            await repo.insertStudentPlan(
              student: widget.student,
              plan: selectedPlan!.getStudentPlanWithFloors(
                studentId: widget.student.id,
              ),
            );

            if (!context.mounted) {
              return;
            }
            showInfoSnackbar(
              message: 'Plan ${selectedPlan!.name} successfuly added.',
            );
            Navigator.of(context).pop();
          } catch (e, st) {
            const Logger(name: 'AddStudentPlanDialog').log('$e\n$st');
            if (!context.mounted) {
              return;
            }
            showErrorSnackbar();
          } finally {
            if (context.mounted) isSaving = false;
          }
        },
        label: 'Confirm',
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
      ),

      Padding(
        padding: const EdgeInsets.all(16),
        child: CustomTextField(
          key: searchFieldKey,
          onTap: () {
            final currentCtx = searchFieldKey.currentContext;
            if (currentCtx != null) {
              Scrollable.ensureVisible(currentCtx, duration: Durations.long4);
            }
          },
          textController: searchController,
          prefixIcon: const Icon(AppIcons.search),
          suffixIcon: MenuAnchor(
            menuChildren: [
              for (final value in SearchPlanBy.values)
                MenuItemButton(
                  onPressed: searchBy == value
                      ? null
                      : () {
                          setState(() {
                            searchBy = value;
                          });
                        },
                  style: MenuItemButton.styleFrom(
                    backgroundColor: searchBy != value
                        ? null
                        : Colors.blue.withAlpha(130),
                  ),
                  child: Text(value.title),
                ),
            ],
            builder: (context, controller, _) {
              return IconButton(
                onPressed: () {
                  if (controller.isOpen) {
                    controller.close();
                  } else {
                    controller.open();
                  }
                },
                icon: const Icon(AppIcons.expandAll, fill: 0),
              );
            },
          ),
          labelText: 'Search plan',

          onChanged: (value) {
            setState(() {
              query = value;
            });
          },
        ),
      ),

      ...[
        for (final p in filteredPlansWithFloors)
          PlanButton(
            planDisplayData: PlanDisplayData.fromPlanWithFloors(p),
            actions: PlanButtonActions(
              isSelected: p.id == selectedPlan?.id,
              onPressed: isSaving
                  ? null
                  : () {
                      setState(() {
                        selectedPlan = p;
                      });
                    },
            ),
          ),
      ],
    ];
  }

  bool matchQuery(PlanWithFloors p) {
    final String queryInLowerCase = query.toLowerCase();

    switch (searchBy) {
      case SearchPlanBy.planName:
        return p.name.toLowerCase().contains(queryInLowerCase);

      case SearchPlanBy.floorName:
        for (final f in p.floorCoverage) {
          if (f.floor.name.toLowerCase().contains(queryInLowerCase)) {
            return true;
          }
        }
        return false;

      case SearchPlanBy.sectionName:
        for (final f in p.floorCoverage) {
          for (final sec in f.sections) {
            if (sec.name.toLowerCase().contains(queryInLowerCase)) {
              return true;
            }
          }
        }
        return false;
    }
  }
}

enum SearchPlanBy { planName, floorName, sectionName }
// priceLowerThan,
// priceHigherThan,
// daily
// these won't work for filter, as there will be a lot of combos, unless I make it like a submenu

extension SearchPlanByX on SearchPlanBy {
  String get title => switch (this) {
    SearchPlanBy.planName => 'Plan Name',
    SearchPlanBy.floorName => 'Floor Name',
    SearchPlanBy.sectionName => 'Section Name',
  };
}

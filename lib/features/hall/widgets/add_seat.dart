import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/themes/buttons/elevated.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/core/widgets/texts/custom_text_field.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/features/hall/logic/edit_hall_repo.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/hall/widgets/hall_item_name_dialog.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';
import 'package:study_hall_management/features/students/widgets/plans/increase_plan_validity_days.dart';

class AddSeat extends StatelessWidget {
  const AddSeat({super.key, required this.repo, required this.sectionLayout});

  final EditHallRepo repo;
  final SectionLayout sectionLayout;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Add Seat',
      icon: const Icon(AppIcons.add),
      onPressed: () async {
        showDialog(
          context: context,
          builder: (context) {
            return HallItemNameDialog(
              nameType: HallItemType.seat,
              prefilled: null,
              onConfirmPressed: (name) async {
                await repo.addSeat(
                  seatName: name,
                  sectionLayout: sectionLayout,
                );
              },
            );
          },
        );
      },
    );
  }
}

class AddManySeats extends StatefulWidget {
  const AddManySeats({
    super.key,
    required this.repo,
    required this.sectionLayout,
  });

  final EditHallRepo repo;
  final SectionLayout sectionLayout;

  @override
  State<AddManySeats> createState() => _AddManySeatsState();
}

class _AddManySeatsState extends State<AddManySeats> {
  bool isSaving = false;

  bool get isBtnDisabled =>
      isSaving ||
      formKey.currentState?.validate() != true ||
      prefixController.text.trim().isEmpty ||
      countController.text.trim().isEmpty ||
      int.tryParse(countController.text.trim()) == null;

  late final TextEditingController prefixController;
  late final TextEditingController countController;

  final formKey = GlobalKey<FormState>();

  Future<void> addSeats() async {
    if (isBtnDisabled) {
      return;
    }
    try {
      setState(() {
        isSaving = true;
      });
      await widget.repo.addManySeats(
        prefix: prefixController.text.trim(),
        sectionLayout: widget.sectionLayout,

        count: int.parse(countController.text.trim()),
      );
      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e, st) {
      const Logger(name: 'AddManyStudents').log('$e\n$st');
      if (mounted) {
        showErrorSnackbar();
      }
    } finally {
      setState(() {
        isSaving = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    prefixController = TextEditingController();
    countController = TextEditingController(text: '1');
  }

  @override
  void dispose() {
    prefixController.dispose();
    countController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !isSaving,
      child: AppCommonDialog(
        children: [
          AppDialogTitle(title: 'Add Many Seats', canClose: !isSaving),

          Form(
            key: formKey,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                Expanded(
                  child: CustomTextField(
                    textController: prefixController,
                    autofocus: true,
                    labelText: 'Prefix',
                    maxLength: 10,
                    onChanged: (_) => setState(() {}),
                    validator: (p0) {
                      if (p0?.trim().isNotEmpty == false) {
                        return 'Prefix cannot be empty.';
                      }
                      return null;
                    },
                    textInputAction: TextInputAction.next,
                  ),
                ),
                Expanded(
                  child: CustomTextField(
                    textController: countController,
                    labelText: 'Count',
                    keyboardType: TextInputType.numberWithOptions(),
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      RangeInputFormatter(1, 100),
                    ],
                    onChanged: (_) => setState(() {}),
                    validator: (p0) {
                      final count = int.tryParse(p0?.trim() ?? '');
                      if (count == null || 1 > count || count > 100) {
                        return 'Count cannot be empty, and must be in range [1, 100].';
                      }
                      return null;
                    },
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) {
                      addSeats();
                    },
                  ),
                ),
              ],
            ),
          ),
          AsyncScaleButton.filled(
            isDisabled: isBtnDisabled,
            isActive: isSaving,
            onPressed: addSeats,
            label: 'Add Seats',
            style: AppElevatedButton.confirmTheme(),
          ),
        ],
      ),
    );
  }
}

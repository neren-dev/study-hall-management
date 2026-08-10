import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/themes/buttons/elevated.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/core/widgets/texts/custom_text_field.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

class HallItemNameDialog extends StatefulWidget {
  const HallItemNameDialog({
    super.key,
    required this.nameType,
    this.prefilled,
    required this.onConfirmPressed,
  });

  final HallItemType nameType;

  final Future<void> Function(String) onConfirmPressed;

  final String? prefilled;

  @override
  State<HallItemNameDialog> createState() => _HallItemNameDialogState();
}

class _HallItemNameDialogState extends State<HallItemNameDialog> {
  late final TextEditingController _controller;
  final formKey = GlobalKey<FormState>();
  final nameFieldKey = GlobalKey();
  bool isActive = false;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.prefilled?.trim());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> onPressed() async {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      showInfoSnackbar(message: 'Name cannot be null');
      return;
    }
    try {
      setState(() {
        isActive = true;
      });
      await widget.onConfirmPressed(text);
      if (mounted) {
        Navigator.of(context).pop();
      }
    } on Exception catch (e, st) {
      const Logger(name: 'HallItemsHallItemNameDialog').log('$e\n$st');
      if (mounted) {
        showErrorSnackbar();
      }
    } finally {
      if (mounted) {
        setState(() {
          isActive = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !isActive,
      child: AppCommonDialog(
        children: [
          AppDialogTitle(
            title:
                '${widget.prefilled?.trim().isNotEmpty == true ? 'Update ' : ''}${widget.nameType.getTitle} Name',
            canClose: !isActive,
          ),

          Form(
            key: formKey,
            child: CustomTextField(
              key: nameFieldKey,
              onTap: () {
                final currentCtx = nameFieldKey.currentContext;
                if (currentCtx != null) {
                  Scrollable.ensureVisible(
                    currentCtx,
                    duration: Durations.long4,
                  );
                }
              },
              autofocus: true,
              textController: _controller,
              maxLength: 200,
              labelText: 'Name',
              onChanged: (p0) {
                setState(() {
                  formKey.currentState?.validate();
                });
              },
              onFieldSubmitted: (_) {
                onPressed();
              },
              validator: (p0) {
                if (_controller.text.trim().isEmpty) {
                  return 'Name cannot be null';
                }
                return null;
              },
            ),
          ),

          AsyncScaleButton.filled(
            style: AppElevatedButton.confirmTheme(),

            label: 'Confirm',
            isDisabled: isActive || formKey.currentState?.validate() != true,
            isActive: isActive,
            onPressed: onPressed,
          ),
        ],
      ),
    );
  }
}

enum HallItemType { floor, section, seat }

extension HallItemTypeX on HallItemType {
  String get getTitle => switch (this) {
    HallItemType.floor => 'Floor',
    HallItemType.section => 'Section',
    HallItemType.seat => 'Seat',
  };
}

class HallItemNameMenuButton extends StatelessWidget {
  const HallItemNameMenuButton({
    super.key,
    required this.nameType,
    this.prefilled,
    required this.onConfirmPressed,
    required this.parentContext,
  });

  final HallItemType nameType;

  final Future<void> Function(String) onConfirmPressed;

  final String? prefilled;

  final BuildContext parentContext;

  @override
  Widget build(BuildContext context) {
    const color = Colors.blue;
    return MenuItemButton(
      onPressed: () async {
        showDialog(
          context: parentContext,
          builder: (context) {
            return HallItemNameDialog(
              nameType: nameType,
              prefilled: prefilled,
              onConfirmPressed: onConfirmPressed,
            );
          },
        );
      },

      style: MenuItemButton.styleFrom(foregroundColor: color),

      leadingIcon: const Icon(AppIcons.driveFileRenameOutline, color: color),

      child: const Text('Change Name'),
    );
  }
}

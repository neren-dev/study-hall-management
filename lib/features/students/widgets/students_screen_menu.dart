import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';
import 'package:study_hall_management/features/students/logic/student_repo.dart';
import 'package:study_hall_management/features/students/widgets/plans/increase_plan_validity_days.dart';

class StudentsScreenMenu extends ConsumerWidget {
  const StudentsScreenMenu({super.key, required this.studentRepo});

  final StudentRepo studentRepo;

  @override
  Widget build(BuildContext context, ref) {
    return MenuAnchor(
      menuChildren: [
        MenuItemButton(
          style: MenuItemButton.styleFrom(foregroundColor: Colors.red),
          leadingIcon: const Icon(AppIcons.deleteAll, color: Colors.red),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return ClearNoPlanStudents(studentRepo: studentRepo);
              },
            );
          },
          child: const Text.rich(
            TextSpan(
              text: 'Delete\n',
              children: [
                TextSpan(
                  text: 'Remove all no plan students.',
                  style: TextStyle(fontSize: 8),
                ),
              ],
            ),
          ),
        ),
        MenuItemButton(
          style: MenuItemButton.styleFrom(foregroundColor: Colors.blue),
          leadingIcon: const Icon(AppIcons.upgrade, color: Colors.blue),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return const IncreasePlanValidityDaysDialog();
              },
            );
          },
          child: const Text.rich(
            TextSpan(
              text: 'Increase\n',
              children: [
                TextSpan(
                  text: 'Increase plan validity days.',
                  style: TextStyle(fontSize: 8),
                ),
              ],
            ),
          ),
        ),
      ],
      builder: (_, controller, _) {
        return IconButton(
          icon: const Icon(AppIcons.moreVert),
          onPressed: () {
            if (controller.isOpen) {
              controller.close();
            } else {
              controller.open();
            }
          },
        );
      },
    );
  }
}

class ClearNoPlanStudents extends ConsumerStatefulWidget {
  const ClearNoPlanStudents({super.key, required this.studentRepo});

  final StudentRepo studentRepo;

  @override
  ConsumerState<ClearNoPlanStudents> createState() =>
      _ClearNoPlanStudentsState();
}

class _ClearNoPlanStudentsState extends ConsumerState<ClearNoPlanStudents> {
  bool _isActive = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_isActive,
      child: AppCommonDialog(
        children: [
          AppDialogTitle(title: 'Clear No Plan Students', canClose: !_isActive),
          const AppDialogWarning(
            warning:
                'All the students without any valid plan will be removed from database.\nThis action cannot be reversed.',
          ),
          Row(
            mainAxisAlignment: .spaceBetween,
            crossAxisAlignment: .center,
            spacing: 18,
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _isActive
                      ? null
                      : () {
                          Navigator.pop(context);
                        },
                  child: Text('Cancel'),
                ),
              ),
              Expanded(
                child: AsyncScaleButton.outlined(
                  style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                  isDisabled: _isActive,
                  isActive: _isActive,
                  onPressed: () async {
                    _isActive = true;
                    setState(() {});
                    try {
                      await widget.studentRepo.clearNoPlanStudents(ref: ref);
                      if (context.mounted) {
                        showSuccessSnackbar(
                          message:
                              'Successfully deleted students without any valid plan from database.',
                        );
                        Navigator.pop(context);
                      }
                    } catch (e, st) {
                      logger.log('$e\n$st');
                      showErrorSnackbar();
                      if (context.mounted) {
                        _isActive = false;
                        setState(() {});
                      }
                    }
                  },
                  label: 'Delete',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

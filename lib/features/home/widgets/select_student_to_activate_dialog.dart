import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/core/widgets/texts/error.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading.dart';
import 'package:study_hall_management/features/home/models/inactive_student_profile.dart';
import 'package:study_hall_management/features/home/logic/inactive_students_profiles_provider.dart';

class SelectStudentToActivateDialog extends ConsumerStatefulWidget {
  const SelectStudentToActivateDialog({super.key});
  @override
  ConsumerState<SelectStudentToActivateDialog> createState() =>
      _SelectStudentToActivateDialogState();
}

class _SelectStudentToActivateDialogState
    extends ConsumerState<SelectStudentToActivateDialog> {
  late final TextEditingController searchController;

  String query = '';

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final inactiveStudentsProfilesStream = ref.watch(
      inactiveStudentsProfilesProvider,
    );

    return inactiveStudentsProfilesStream.when(
      data: (inactiveStudentsProfiles) {
        final filtered = getQueryFilteredStudents(
          query,
          inactiveStudentsProfiles,
        );

        return AppCommonDialog(
          children: [
            const AppDialogTitle(title: 'Select a Student'),
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: searchController,
                decoration: const InputDecoration(
                  prefixIcon: Icon(AppIcons.search),
                  hintText: 'Search student',
                ),
                onChanged: (value) {
                  setState(() {
                    query = value;
                  });
                },
              ),
            ),

            ListView.builder(
              shrinkWrap: true,
              primary: false,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filtered.length,
              itemBuilder: (_, index) {
                final inactiveStudentProfile = filtered[index];

                return ListTile(
                  title: Text(inactiveStudentProfile.student.name),
                  subtitle: inactiveStudentProfile.student.phoneNum == null
                      ? null
                      : Text(inactiveStudentProfile.student.phoneNum!),
                  onTap: () {
                    Navigator.pop(context, inactiveStudentProfile);
                  },
                );
              },
            ),
          ],
        );
      },
      error: (e, st) => CustomErrorWidget(error: e, st: st),
      loading: () => const CustomLoadingWidget(),
    );
  }
}

List<InactiveStudentProfile> getQueryFilteredStudents(
  String query,
  List<InactiveStudentProfile> inactiveStudentsProfiles,
) {
  return inactiveStudentsProfiles.where((s) {
    return s.student.name.toLowerCase().contains(query.toLowerCase());
  }).toList();
}

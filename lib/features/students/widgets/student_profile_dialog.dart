import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/core/widgets/texts/text_rich_bold_normal.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/students/logic/students_profiles_provider.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';
import 'package:study_hall_management/core/widgets/texts/error.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/profile_item_card.dart';
import 'package:study_hall_management/features/students/widgets/profile_field_edit_dialog.dart';

class StudentProfileDialog extends ConsumerWidget {
  const StudentProfileDialog({super.key, required this.studentId});
  final String studentId;

  @override
  Widget build(BuildContext context, ref) {
    final studentsProfilesStream = ref.watch(studentsProfilesProvider);

    void showProfileFieldEditDialog({
      required Student student,
      required StudentField field,
    }) {
      showDialog(
        context: context,
        builder: (context) {
          return ProfileFieldEditDialog(
            field: field,
            student: student,
            prefilledText: field.studentStringData(student),
            onSubmit: (student) {
              return ref.read(db).studentsDao.updateStudent(student);
            },
          );
        },
      );
    }

    return studentsProfilesStream.when(
      data: (studentsProfiles) {
        final student = studentsProfiles
            .where((studentProfile) {
              return studentProfile.student.id == studentId;
            })
            .firstOrNull
            ?.student;

        if (student == null) {
          return const AppCommonDialog(
            children: [
              AppDialogTitle(title: 'Student Profile'),

              TextRichBoldNormal(
                textColor: Colors.red,
                boldText: 'Student not found.',
              ),
            ],
          );
        }

        return AppCommonDialog(
          children: [
            AppDialogTitle(title: 'Student Profile'),

            ...[
              for (final value in StudentField.values)
                ProfileItemCard(
                  headerText: value.title,
                  text: value.studentStringData(student),
                  onEdit: () {
                    showProfileFieldEditDialog(student: student, field: value);
                  },
                ),
            ],

            ProfileItemCard(
              headerText: 'Last updated at',
              text: formatDateAsDDMMMYYYYHHMMa(student.lastUpdatedAt),
            ),
            ProfileItemCard(
              headerText: 'Created at',
              text: formatDateAsDDMMMYYYYHHMMa(student.createdAt),
            ),
          ],
        );
      },
      error: (error, st) {
        return CustomErrorWidget(error: error, st: st);
      },
      loading: () {
        return const CustomLoadingWidget();
      },
    );
  }
}

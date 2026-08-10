import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/texts/custom_text_field.dart';
import 'package:study_hall_management/core/widgets/texts/no_data_found.dart';
import 'package:study_hall_management/core/widgets/texts/error.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/students/logic/student_repo.dart';
import 'package:study_hall_management/features/students/logic/students_profiles_provider.dart';
import 'package:study_hall_management/features/students/widgets/student_grid_item.dart';
import 'package:study_hall_management/features/students/widgets/students_f_a_b.dart';
import 'package:study_hall_management/app/widgets/app_drawer.dart';
import 'package:study_hall_management/features/students/widgets/students_screen_menu.dart';

class StudentsScreen extends ConsumerStatefulWidget {
  const StudentsScreen({super.key});

  @override
  ConsumerState<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends ConsumerState<StudentsScreen> {
  late final ScrollController _scrollController;

  late final TextEditingController _searchController;

  String query = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    super.dispose();
    _searchController.dispose();
    _scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final studentsProfilesStream = ref.watch(studentsProfilesProvider);

    TextPainter getTextPainter(String text) {
      return TextPainter(
        text: TextSpan(
          text: text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.of(context).textScaler,
      )..layout();
    }

    const cardHorizontalPadding =
        24 * 2 +
        8 * 2; // Default of [ElevatedButton] + 8 padding at all sides on the button added manually
    const cardVerticalPadding = 12 * 2 + 8 * 2;

    final normalCardTextPainter = getTextPainter('Student Name');
    final smallCardTextPainter = getTextPainter('Student');
    final normalCardWidth =
        normalCardTextPainter.width + cardHorizontalPadding; // padding
    final smallCardWidth =
        smallCardTextPainter.width + cardHorizontalPadding; // padding
    final cardHeight =
        normalCardTextPainter.height * 4 + cardVerticalPadding; // padding

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: Text(Screen.students.title),
        actions: studentsProfilesStream.value?.isNotEmpty == true
            ? [StudentsScreenMenu(studentRepo: StudentRepo(db: ref.read(db)))]
            : null,
      ),
      floatingActionButton: const StudentsFAB(),
      body: studentsProfilesStream.when(
        data: (studentsProfiles) {
          if (studentsProfiles.isEmpty) {
            return const NoDataFoundText(
              text:
                  'Students have not been added yet.\nTap + to add a student.',
            );
          }

          final filteredStudents = studentsProfiles
              .where(
                (inactiveStudent) =>
                    inactiveStudent.student.name.toLowerCase().contains(query),
              )
              .toList();

          filteredStudents.sort(
            (a, b) => a.student.name.toLowerCase().compareTo(
              b.student.name.toLowerCase(),
            ),
          );

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomTextField(
                  textController: _searchController,
                  prefixIcon: const Icon(AppIcons.search),
                  labelText: 'Search Student',
                  textInputAction: TextInputAction.search,
                  maxLength: 200,
                  onChanged: (value) {
                    setState(() {
                      query = value;
                    });
                  },
                ),
              ),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    const spacing = 10.0;

                    final normalColumns =
                        (constraints.maxWidth / (normalCardWidth + spacing))
                            .floor();

                    final smallColumns =
                        (constraints.maxWidth / (smallCardWidth + spacing))
                            .floor();
                    late final int crossAxisCount;
                    if (normalColumns >= 2) {
                      crossAxisCount = normalColumns;
                    } else if (smallColumns >= 2) {
                      crossAxisCount = 2;
                    } else {
                      crossAxisCount = 1;
                    }

                    return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        mainAxisSpacing: spacing,
                        mainAxisExtent: cardHeight,
                      ),
                      itemCount: filteredStudents.length,
                      itemBuilder: (context, index) {
                        return StudentGridItem(
                          inactiveStudent: filteredStudents[index],
                        );
                      },
                    );
                  },
                ),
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
      ),
    );
  }
}

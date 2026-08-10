import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/miscellaneous/common_expn_tiles.dart';
import 'package:study_hall_management/core/themes/miscellaneous/common_grid_wrapper.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/hover_scale_wrapper.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';
import 'package:study_hall_management/features/home/widgets/add_student_on_seat_grid_item.dart';
import 'package:study_hall_management/features/home/widgets/edit_student_on_seat_grid_item.dart';
import 'package:study_hall_management/features/home/widgets/seat_card/seat_grid_card.dart';
import 'package:study_hall_management/features/home/widgets/seat_card/student_name_label.dart';

class SectionExpansionTile extends StatelessWidget {
  const SectionExpansionTile({super.key, required this.sectionOccupancy});

  final SectionOccupancy sectionOccupancy;

  int get totalSeats => sectionOccupancy.seatsOccupancy.length;
  int get totalEmptySeats =>
      sectionOccupancy.seatsOccupancy.fold(0, (previousValue, element) {
        if (element.student != null) {
          return previousValue + 1;
        } else {
          return previousValue;
        }
      });

  @override
  Widget build(BuildContext context) {
    TextPainter getTextPainter(String text) {
      return TextPainter(
        text: TextSpan(
          text: text,
          style: StudentNameLabel.studentLabelextStyle,
        ),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.of(context).textScaler,
      )..layout();
    }

    /// Default 24 horizontal padding of [ElevatedButton] + 8 padding at all sides on the button added manually
    /// + 8 spacing of row of student name & icon + 24 for icon size
    const cardHorizontalPadding =
        24 * 2 + SeatGridCard.allSidesPadding * 2 + 8 + 24;

    /// Default 12 vertical padding of [ElevatedButton] + 8 padding at all sides on the button added manually +
    /// child of button being a column with spacing of 8,
    /// and that column can have at max 3 children (seat name, student name, seat status), so total max in between spcing becomes 8*2
    const cardVerticalPadding =
        12 * 2 +
        SeatGridCard.allSidesPadding * 2 +
        SeatGridCard.columnSpacing * 2;

    final normalCardTextPainter = getTextPainter('Student Name 1');
    final smallCardTextPainter = getTextPainter('Student : ');
    final normalCardWidth = normalCardTextPainter.width + cardHorizontalPadding;
    final smallCardWidth = smallCardTextPainter.width + cardHorizontalPadding;
    final cardHeight = normalCardTextPainter.height * 4 + cardVerticalPadding;

    return ExpansionTileTheme(
      data: AppExpansionTileThemeData.sectionThemeData(context),
      child: ExpansionTile(
        tilePadding: EdgeInsets.symmetric(vertical: 6, horizontal: 14),
        title: Wrap(
          spacing: 20,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.end,
          children: [
            Text(
              '${sectionOccupancy.section.name} Section',
              style: AppExpansionTileThemeData.sectionNameTextStyle,
            ),
            Text(
              'Occupied : $totalEmptySeats/$totalSeats',
              style: AppExpansionTileThemeData.tileExtraDataTextStyle,
            ),
          ],
        ),
        initiallyExpanded: true,
        expandedAlignment: Alignment.center,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final normalColumns = (constraints.maxWidth / (normalCardWidth))
                  .floor();

              final smallColumns = (constraints.maxWidth / (smallCardWidth))
                  .floor();

              late final int crossAxisCount;
              if (normalColumns >= 2) {
                crossAxisCount = normalColumns;
              } else if (smallColumns >= 2) {
                crossAxisCount = 2;
              } else {
                crossAxisCount = 1;
              }

              return CommonNotScrollableGridWrapper(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: 16,
                  mainAxisExtent: cardHeight,
                ),
                children: List.generate(
                  sectionOccupancy.seatsOccupancy.length,
                  (index) {
                    final seatAndStudent =
                        sectionOccupancy.seatsOccupancy[index];
                    final seat = seatAndStudent.seat;
                    final student = seatAndStudent.student;

                    return HoverScale(
                      scale: 1.02,
                      child: student == null
                          ? AddStudentOnSeatGridItem(
                              seat: seat,
                              sectionId: sectionOccupancy.section.id,
                            )
                          : EditStudentOnSeatGridItem(
                              sectionId: sectionOccupancy.section.id,
                              seat: seat,
                              student: student,
                            ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

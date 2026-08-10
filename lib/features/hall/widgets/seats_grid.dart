import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/miscellaneous/common_grid_wrapper.dart';
import 'package:study_hall_management/core/widgets/dialogs/confirm_dialog.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/hall/logic/edit_hall_repo.dart';
import 'package:study_hall_management/features/hall/widgets/delete_item_menu_button.dart';
import 'package:study_hall_management/features/hall/widgets/hall_item_name_dialog.dart';
import 'package:study_hall_management/features/home/widgets/seat_card/seat_card_style.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

class SeatsGrid extends StatelessWidget {
  const SeatsGrid({super.key, required this.seats, required this.repo});

  final EditHallRepo repo;
  final List<Seat> seats;

  @override
  Widget build(BuildContext context) {
    final painter = TextPainter(
      text: const TextSpan(
        text: 'Seat Name Seat Name',
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      ),

      maxLines: 2,
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.of(context).textScaler,
    )..layout();

    final typicalWidth = painter.width + 24 * 2 + 8 * 2; // padding
    final typicalHeight = painter.height * 2 + 12 * 2 + 8 * 2; // padding
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: CommonNotScrollableGridWrapper(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: typicalWidth,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          mainAxisExtent: typicalHeight,
        ),
        children: seats.map((seat) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: MenuAnchor(
              menuChildren: [
                HallItemNameMenuButton(
                  parentContext: context,
                  nameType: HallItemType.seat,
                  prefilled: seat.name,
                  onConfirmPressed: (name) async {
                    await repo.updateSeat(seat.copyWith(name: name));
                  },
                ),

                DeleteItemMenuBtn(
                  nameType: HallItemType.seat,
                  onDelete: () async {
                    final bool? result =
                        await ConfirmDialog.showDeleteConfirmationDialog(
                          context,
                        );
                    if (result != true) {
                      return;
                    }
                    try {
                      await repo.deleteSeat(seat);
                    } catch (e, st) {
                      logger.log('$e\n$st');
                      showErrorSnackbar(
                        error:
                            'Could not delete ${seat.name} seat.\nIt may be in use of a student present in hall.',
                      );
                    }
                  },
                ),
              ],
              builder: (context, controller, _) {
                return ElevatedButton(
                  style: SeatCardStyle.button(borderColor: Colors.green),
                  onPressed: () {
                    if (controller.isOpen) {
                      controller.close();
                    } else {
                      controller.open();
                    }
                  },
                  child: Text(
                    seat.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.green),
                  ),
                );
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}

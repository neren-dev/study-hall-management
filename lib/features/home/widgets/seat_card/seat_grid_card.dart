import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';

import 'seat_card_style.dart';

class SeatGridCard extends StatelessWidget {
  const SeatGridCard({
    super.key,
    required this.controller,
    required this.seatName,
    required this.borderColor,
    required this.children,
  });

  final MenuController controller;
  final String seatName;
  final Color borderColor;
  final List<Widget> children;

  static const allSidesPadding = 8.0;
  static const columnSpacing = 8.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(allSidesPadding),
      child: ElevatedButton(
        style: SeatCardStyle.button(borderColor: borderColor),
        onPressed: () {
          controller.isOpen ? controller.close() : controller.open();
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 8,
          children: [
            _SeatLabel(seatName: seatName),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _SeatLabel extends StatelessWidget {
  const _SeatLabel({required this.seatName});

  final String seatName;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      mainAxisSize: .min,
      mainAxisAlignment: .center,

      children: [
        const Icon(AppIcons.eventSeat, fill: 0),

        FittedBox(
          fit: .scaleDown,
          child: Text(
            seatName,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}

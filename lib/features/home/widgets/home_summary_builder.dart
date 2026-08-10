import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/themes/theme_helpers.dart';
import 'package:study_hall_management/features/shared/summary_cards/summary_card_data.dart';
import 'package:study_hall_management/features/home/models/seats_state_count.dart';

List<SummaryCardData> buildHomeSummaryCards(
  SeatsStateCount data,
  BuildContext context,
) {
  return [
    SummaryCardData(
      title: 'Empty Seats',
      value: '${data.emptySeats}',
      icon: AppIcons.eventSeat,
      iconFill: 1,
      borderColor: Colors.green,
    ),

    SummaryCardData(
      title: 'Occupied Seats',
      value: '${data.totalOccupiedSeats}',
      icon: AppIcons.person,
      iconFill: 1,
      borderColor: AppThemeHelpers.fgBlackOrWhite(context),
    ),

    SummaryCardData(
      title: 'Valid Plans',
      value: '${data.validOccupiedSeats}',
      icon: AppIcons.verified,
      borderColor: Colors.blue,
    ),

    SummaryCardData(
      title: 'Expired Plans',
      value: '${data.expiredOccupiedSeats}',
      icon: AppIcons.warningAmberRounded,
      iconFill: 1,
      borderColor: Colors.orange,
    ),
  ];
}

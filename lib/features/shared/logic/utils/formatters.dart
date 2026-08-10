import 'package:intl/intl.dart';

String formatDateAsDDMMMYYYY(DateTime date) {
  return DateFormat('dd MMM yyyy').format(date.toLocal());
}

String formatTimeAsHHMMa(DateTime date) {
  return DateFormat('hh:mm a').format(date.toLocal());
}

String formatDateAsDDMMMYYYYHHMMa(DateTime date) {
  return DateFormat('dd MMM yyyy, hh:mm a').format(date.toLocal());
}

DateTime subtractTimeToDay(DateTime time) {
  return DateTime(time.year, time.month, time.day);
}

String formatMinutes(int mins) {
  final hrs = mins ~/ 60;
  final remMins = mins % 60;

  if (hrs > 0 && remMins > 0) {
    return '$hrs ${hrs == 1 ? 'Hr' : 'Hrs'} $remMins ${remMins == 1 ? 'Min' : 'Mins'}';
  }

  if (hrs > 0) {
    return '$hrs ${hrs == 1 ? 'Hr' : 'Hrs'}';
  }

  return '$remMins ${remMins == 1 ? 'Min' : 'Mins'}';
}

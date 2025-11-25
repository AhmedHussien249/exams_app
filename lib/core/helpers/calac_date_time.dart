import 'package:intl/intl.dart';

DateTime getFromTime() {
  DateTime now = DateTime.now();
  return now;
}

DateTime getToTime(num duration) {
  return getFromTime().add(Duration(minutes: duration.toInt()));
}

String formatTimeOnly(DateTime dateTime) {
  return DateFormat('HH:mm').format(dateTime);
}

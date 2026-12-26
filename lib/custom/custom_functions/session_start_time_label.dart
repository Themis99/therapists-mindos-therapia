
import 'package:intl/intl.dart';

String sessionStartTimeLabel(String? startsAt) {
  final start = DateTime.tryParse(startsAt ?? '');
  if (start == null) return '';

  final utc = start.toUtc();
  final march = DateTime.utc(utc.year, 4, 0);
  final october = DateTime.utc(utc.year, 11, 0);

  final summerStart = DateTime.utc(
    utc.year,
    3,
    march.day - march.weekday % 7,
    1,
  );
  final summerEnd = DateTime.utc(
    utc.year,
    10,
    october.day - october.weekday % 7,
    1,
  );

  final summer = !utc.isBefore(summerStart) && utc.isBefore(summerEnd);
  final greekTime = utc.add(Duration(hours: summer ? 3 : 2));

  return DateFormat('HH:mm').format(greekTime);
}

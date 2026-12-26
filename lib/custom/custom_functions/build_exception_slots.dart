

List<dynamic> buildExceptionSlots(
  String date,
  List<int>? hours,
  bool allDay,
) {
  final selectedDate = DateTime.tryParse(date);
  if (selectedDate == null) return [];

  final selectedHours =
      allDay ? List<int>.generate(9, (i) => i + 12) : (hours ?? []);

  final now = DateTime.now().toUtc();

  return selectedHours
      .where((hour) {
        if (!allDay) return true;

        // Whole-day mode includes the current and remaining Athens hours.
        final year = selectedDate.year;
        final march = DateTime.utc(year, 4, 0);
        final october = DateTime.utc(year, 11, 0);

        final summerStart =
            DateTime.utc(year, 3, march.day - march.weekday % 7, 1);
        final summerEnd =
            DateTime.utc(year, 10, october.day - october.weekday % 7, 1);

        var start =
            DateTime.utc(year, selectedDate.month, selectedDate.day, hour - 2);

        if (!start.isBefore(summerStart) && start.isBefore(summerEnd)) {
          start = start.subtract(const Duration(hours: 1));
        }

        return now.isBefore(start.add(const Duration(hours: 1)));
      })
      .map((hour) => {
            'date': date,
            'hour': hour,
          })
      .toList();
}

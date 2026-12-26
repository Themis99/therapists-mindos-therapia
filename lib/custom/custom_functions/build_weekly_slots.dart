

List<dynamic> buildWeeklySlots(
  List<int>? monday,
  List<int>? tuesday,
  List<int>? wednesday,
  List<int>? thursday,
  List<int>? friday,
  List<int>? saturday,
  List<int>? sunday,
) {
  final days = [
    monday,
    tuesday,
    wednesday,
    thursday,
    friday,
    saturday,
    sunday,
  ];

  final slots = <dynamic>[];

  for (var day = 0; day < days.length; day++) {
    final hours = (days[day] ?? <int>[]).toSet().toList()..sort();

    for (final hour in hours) {
      slots.add({
        'weekday': day + 1,
        'hour': hour,
      });
    }
  }

  return slots;
}

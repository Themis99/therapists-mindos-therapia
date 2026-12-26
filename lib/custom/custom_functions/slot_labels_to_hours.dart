

List<int> slotLabelsToHours(List<String>? labels) {
  final hours = <int>{};

  for (final label in labels ?? <String>[]) {
    final match = RegExp(r'^\s*(\d{1,2})').firstMatch(label);

    if (match == null) {
      throw FormatException('Invalid hour label');
    }

    var hour = int.parse(match.group(1)!);

    if (hour >= 1 && hour <= 8) {
      hour += 12;
    }

    if (hour < 12 || hour > 20) {
      throw FormatException('Invalid session hour');
    }

    hours.add(hour);
  }

  return hours.toList()..sort();
}

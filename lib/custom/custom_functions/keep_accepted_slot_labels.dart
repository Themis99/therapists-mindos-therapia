

List<String> keepAcceptedSlotLabels(
  List<String>? selectedLabels,
  List<int>? acceptedHours,
) {
  final accepted = (acceptedHours ?? <int>[]).toSet();

  return (selectedLabels ?? <String>[]).where((label) {
    final match = RegExp(r'^\s*(\d{1,2})').firstMatch(label);
    if (match == null) return false;

    var hour = int.parse(match.group(1)!);
    if (hour >= 1 && hour <= 8) hour += 12;

    return accepted.contains(hour);
  }).toList();
}

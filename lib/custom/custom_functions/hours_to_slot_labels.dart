

List<String> hoursToSlotLabels(List<int>? hours) {
  final sorted = (hours ?? <int>[]).toSet().toList()..sort();

  return sorted.where((h) => h >= 12 && h <= 20).map((h) {
    final start = h == 12 ? 12 : h - 12;
    final end = h + 1 - 12;
    return '$start μ.μ. - $end μ.μ.';
  }).toList();
}

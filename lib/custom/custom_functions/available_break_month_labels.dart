

List<String> availableBreakMonthLabels(
  DateTime today,
  String? selectedYear,
) {
  const labels = [
    'Ιανουάριος',
    'Φεβρουάριος',
    'Μάρτιος',
    'Απρίλιος',
    'Μάιος',
    'Ιούνιος',
    'Ιούλιος',
    'Αύγουστος',
    'Σεπτέμβριος',
    'Οκτώβριος',
    'Νοέμβριος',
    'Δεκέμβριος',
  ];

  final year = int.tryParse(selectedYear ?? '');
  if (year == null || year < today.year || year > today.year + 1) {
    return <String>[];
  }

  final first = year == today.year ? today.month : 1;
  final last = year == today.year ? 12 : today.month;

  return List.generate(
    last - first + 1,
    (index) => labels[first + index - 1],
  );
}

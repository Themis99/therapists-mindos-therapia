

List<dynamic> prepareTherapistHistoryRows(List<dynamic>? rows) {
  // Keep server order, remove duplicate event keys and mark month boundaries.
  final result = <dynamic>[];
  final seen = <String>{};
  String? previousMonth;

  for (final raw in rows ?? <dynamic>[]) {
    if (raw is! Map) continue;

    final row = Map<String, dynamic>.from(raw);
    final key = '${row['type']}|${row['id']}';
    if (!seen.add(key)) continue;

    final date = row['date']?.toString() ?? '';
    final monthKey = date.length >= 7 ? date.substring(0, 7) : '';
    row['_show_month_header'] = result.isEmpty || monthKey != previousMonth;
    previousMonth = monthKey;
    result.add(row);
  }

  return result;
}

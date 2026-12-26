

bool isFirstSessionOfDay(
  List<dynamic>? sessions,
  int index,
) {
  if (sessions == null || index < 0 || index >= sessions.length) {
    return false;
  }

  final current = sessions[index];
  if (current is! Map || current['scheduled_date'] == null) {
    return false;
  }

  if (index == 0) return true;

  final previous = sessions[index - 1];
  return previous is Map &&
      current['scheduled_date'] != previous['scheduled_date'];
}

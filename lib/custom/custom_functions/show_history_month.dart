

bool? showHistoryMonth(
  List<dynamic>? items,
  int index,
) {
  if (items == null || index < 0 || index >= items.length) {
    return false;
  }

  String? monthKey(dynamic item) {
    if (item is! Map) return null;

    final date = item['date']?.toString();
    if (date == null || date.length < 7) return null;

    return date.substring(0, 7);
  }

  final current = monthKey(items[index]);
  if (current == null) return false;
  if (index == 0) return true;

  return current != monthKey(items[index - 1]);
}

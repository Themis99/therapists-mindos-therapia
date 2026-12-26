

DateTime therapistHistoryDate(String? value) {
  // Construct a local date from the server's Athens date without timezone conversion.
  final parts = (value ?? '').split('-');
  if (parts.length == 3) {
    final year = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final day = int.tryParse(parts[2]);
    if (year != null && month != null && day != null) {
      return DateTime(year, month, day);
    }
  }
  return DateTime(1970, 1, 1);
}

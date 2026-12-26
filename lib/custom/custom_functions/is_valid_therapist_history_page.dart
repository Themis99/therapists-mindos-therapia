

bool isValidTherapistHistoryPage(dynamic responseBody) {
  // Validate the paginated envelope before it is copied into page state.
  if (responseBody is! Map) return false;

  final data = responseBody['data'];
  final meta = responseBody['meta'];
  if (data is! List || meta is! Map) return false;

  final nextOffset = meta['next_offset'];
  if (nextOffset != null && nextOffset is! int) return false;

  final datePattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');
  final timePattern = RegExp(r'^\d{2}:\d{2}$');

  for (final raw in data) {
    if (raw is! Map) return false;

    final id = raw['id'];
    final type = raw['type'];
    final date = raw['date'];
    final time = raw['time'];
    final patient = raw['patient'];

    if (id is! String || id.trim().isEmpty) return false;
    if (type is! String || type.trim().isEmpty) return false;
    if (date is! String || !datePattern.hasMatch(date)) return false;
    if (time is! String || !timePattern.hasMatch(time)) return false;
    if (patient is! Map) return false;
    if (patient['first_name'] is! String || patient['last_name'] is! String) {
      return false;
    }
    if (type == 'session' && raw['status'] is! String) return false;
  }

  return true;
}

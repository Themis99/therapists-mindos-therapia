

String therapistHistoryPatientName(
  String? firstName,
  String? lastName,
) {
  final name = [firstName, lastName]
      .whereType<String>()
      .map((part) => part.trim())
      .where((part) => part.isNotEmpty)
      .join(' ');
  return name.isEmpty ? '—' : name;
}

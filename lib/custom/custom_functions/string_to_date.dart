

DateTime? stringToDate(String? dateString) {
  // convert string to DateTime
  if (dateString == null || dateString.isEmpty) {
    return null;
  }

  try {
    return DateTime.parse(dateString);
  } catch (e) {
    // If parsing fails, return null
    return null;
  }
}

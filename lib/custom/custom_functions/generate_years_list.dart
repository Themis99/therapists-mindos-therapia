

List<String> generateYearsList() {
  /// Returns a list of years from the current year down to 1950
  List<String> years = [];
  int currentYear = DateTime.now().year;

  // Loop backwards from current year down to 1950
  for (int year = currentYear; year >= 1950; year--) {
    years.add(year.toString());
  }

  return years;
}

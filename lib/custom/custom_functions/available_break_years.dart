

List<String> availableBreakYears(DateTime today) {
  return [
    today.year.toString(),
    (today.year + 1).toString(),
  ];
}

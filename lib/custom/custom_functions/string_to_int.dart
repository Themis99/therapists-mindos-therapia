

int? stringToInt(String? inputString) {
  /// Converts a String to an Integer safely
  if (inputString == null || inputString.isEmpty) {
    return null;
  }
  return int.tryParse(inputString);
}

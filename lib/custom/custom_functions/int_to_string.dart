

String? intToString(int? inputInt) {
  /// Converts an Integer back to a String safely
  if (inputInt == null) {
    return null;
  }
  return inputInt.toString();
}

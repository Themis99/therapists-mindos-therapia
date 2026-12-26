

DateTime? unixMsToDateTime(int? unixMs) {
  // If the API failed to return the time, default to 15 mins from now to be safe
  if (unixMs == null) {
    return DateTime.now().add(const Duration(minutes: 15));
  }

  // Convert the milliseconds from the API into a Flutter DateTime object
  return DateTime.fromMillisecondsSinceEpoch(unixMs);
}

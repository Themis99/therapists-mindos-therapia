

bool areListsEqual(
  List<String>? list1,
  List<String>? list2,
) {
// If both are null or empty, they are equal
  if ((list1 == null || list1.isEmpty) && (list2 == null || list2.isEmpty))
    return true;

  // If one is null and the other isn't, they are not equal
  if (list1 == null || list2 == null) return false;

  // If lengths differ, they are not equal
  if (list1.length != list2.length) return false;
  // Sort both lists so the order the user clicked the chips doesn't matter
  var sorted1 = List<String>.from(list1)..sort();
  var sorted2 = List<String>.from(list2)..sort();
  // Compare items manually
  for (int i = 0; i < sorted1.length; i++) {
    if (sorted1[i] != sorted2[i]) {
      return false;
    }
  }
  return true;
}

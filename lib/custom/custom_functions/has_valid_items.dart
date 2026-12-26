

bool? hasValidItems(List<String>? jsonList) {
  if (jsonList == null || jsonList.isEmpty) {
    return false;
  }
  // Loop through every string in the list
  for (String item in jsonList) {
    // If we find at least one item that isn't just blank spaces, show the box!
    if (item.trim().isNotEmpty) {
      return true;
    }
  }

  // If it finishes the loop and everything was empty, hide the box
  return false;
}

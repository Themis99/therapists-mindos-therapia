

bool? isJsonCallEmpty(dynamic data) {
  // If null, there is no data
  if (data == null) return false;
  // If passed a List directly (e.g., $.notes or $.sessions)
  if (data is List) {
    return data.isNotEmpty;
  }
  // If passed the entire JSON object (e.g., {"notes": []} or {"sessions": []})
  if (data is Map) {
    if (data.isEmpty) return false;
    // Check if any list inside the map contains items
    for (var value in data.values) {
      if (value is List) {
        return value.isNotEmpty;
      }
    }
  }
  // If passed a string, check if not empty
  if (data is String) {
    return data.trim().isNotEmpty;
  }
  return true;
}

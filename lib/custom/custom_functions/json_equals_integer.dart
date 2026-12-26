

bool jsonEqualsInteger(
  dynamic value,
  int expected,
) {
  if (value is num) {
    return value == expected;
  }

  if (value is String) {
    return int.tryParse(value.trim()) == expected;
  }

  return false;
}

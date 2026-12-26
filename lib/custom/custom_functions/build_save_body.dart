

dynamic buildSaveBody(
  List<dynamic>? slots,
  int revision,
) {
  return {
    'slots': slots ?? <dynamic>[],
    'expected_revision': revision,
  };
}

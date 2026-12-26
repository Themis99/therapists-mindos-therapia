
import '/flutter_flow/custom_functions.dart';

List<dynamic> mergeTherapistHistoryRows(
  List<dynamic>? existingRows,
  List<dynamic>? incomingRows,
) {
  // Rebuild the complete flat presentation list after every appended page.
  final combined = <dynamic>[
    ...?existingRows,
    ...?incomingRows,
  ];
  return prepareTherapistHistoryRows(combined);
}

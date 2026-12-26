import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'therapy_style_widget.dart' show TherapyStyleWidget;
import 'package:flutter/material.dart';

class TherapyStyleModel extends FlutterFlowModel<TherapyStyleWidget> {
  ///  Local state fields for this page.

  String? selectedStyle = 'Δεν έχω συγκεκριμένο στυλ';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in therapyStyle widget.
  ApiCallResponse? apiResultqm8;
  // Stores action output result for [Backend Call - API (getTherapyStyle)] action in therapyStyle widget.
  ApiCallResponse? apiResult1qw;
  // Stores action output result for [Backend Call - API (changeTherapyStyle)] action in Button widget.
  ApiCallResponse? apiResult0ph;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

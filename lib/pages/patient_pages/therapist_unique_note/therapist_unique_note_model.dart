import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'therapist_unique_note_widget.dart' show TherapistUniqueNoteWidget;
import 'package:flutter/material.dart';

class TherapistUniqueNoteModel
    extends FlutterFlowModel<TherapistUniqueNoteWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // Stores action output result for [Backend Call - API (getMatchedPatientData)] action in Button widget.
  ApiCallResponse? apiResultp5d;
  // Stores action output result for [Backend Call - API (updateTherapistOneNote)] action in Button widget.
  ApiCallResponse? apiResult4ds;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }
}

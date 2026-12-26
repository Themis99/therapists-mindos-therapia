import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'bio_note_widget.dart' show BioNoteWidget;
import 'package:flutter/material.dart';

class BioNoteModel extends FlutterFlowModel<BioNoteWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (getProfile)] action in bioNote widget.
  ApiCallResponse? apiResultqm8;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  String? _textControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '27uwiqbm' /* "Παρακαλούμε γράψτε μια σύντομ... */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (changeShortNote)] action in Button widget.
  ApiCallResponse? apiResultcsf;

  @override
  void initState(BuildContext context) {
    textControllerValidator = _textControllerValidator;
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}

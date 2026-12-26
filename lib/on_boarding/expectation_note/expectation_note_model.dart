import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'expectation_note_widget.dart' show ExpectationNoteWidget;
import 'package:flutter/material.dart';

class ExpectationNoteModel extends FlutterFlowModel<ExpectationNoteWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (getProfile)] action in expectationNote widget.
  ApiCallResponse? apiResultqm8;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  String? _textControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '01mpoquq' /* Παρακαλώ, συμπληρώστε τι να πε... */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (changeExpectationsNote)] action in Button widget.
  ApiCallResponse? apiResultgme;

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

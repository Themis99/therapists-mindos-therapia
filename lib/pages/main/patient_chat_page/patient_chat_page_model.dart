import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'patient_chat_page_widget.dart' show PatientChatPageWidget;
import 'package:flutter/material.dart';

class PatientChatPageModel extends FlutterFlowModel<PatientChatPageWidget> {
  ///  Local state fields for this page.

  bool chatUnavailable = false;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  Completer<ApiCallResponse>? apiRequestCompleter;
  // State field(s) for ListView widget.
  ScrollController? listViewController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  String? _textControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'sns3xaj7' /* Πληκτρολογήστε πρώτα ένα μύνημ... */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (getMatchedPatientData)] action in Button widget.
  ApiCallResponse? apiResultp5d;
  // Stores action output result for [Backend Call - API (SendTherapistChatMessage)] action in Button widget.
  ApiCallResponse? apiResult6vy;

  @override
  void initState(BuildContext context) {
    listViewController = ScrollController();
    textControllerValidator = _textControllerValidator;
  }

  @override
  void dispose() {
    listViewController?.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}

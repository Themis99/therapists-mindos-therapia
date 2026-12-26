import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'transcription_a_i_analysis_widget.dart'
    show TranscriptionAIAnalysisWidget;
import 'package:flutter/material.dart';

class TranscriptionAIAnalysisModel
    extends FlutterFlowModel<TranscriptionAIAnalysisWidget> {
  ///  Local state fields for this page.

  dynamic currentAnalysis;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getPastAnalysis)] action in transcriptionAIAnalysis widget.
  ApiCallResponse? apiResultfqp;
  // State field(s) for Switch widget.
  bool? switchValue;
  // Stores action output result for [Backend Call - API (getMatchedPatientData)] action in Button widget.
  ApiCallResponse? apiResultp5d;
  // Stores action output result for [Backend Call - API (runAIAnalysis)] action in Button widget.
  ApiCallResponse? getNewAnalysisExisted;
  Completer<ApiCallResponse>? apiRequestCompleter;
  // Stores action output result for [Backend Call - API (getMatchedPatientData)] action in Button widget.
  ApiCallResponse? apiResultp5dOnInit;
  // Stores action output result for [Backend Call - API (runAIAnalysis)] action in Button widget.
  ApiCallResponse? getNewAnalysisNotExisted;
  // State field(s) for analysisInstructions widget.
  FocusNode? analysisInstructionsFocusNode;
  TextEditingController? analysisInstructionsTextController;
  String? Function(BuildContext, String?)?
      analysisInstructionsTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    analysisInstructionsFocusNode?.dispose();
    analysisInstructionsTextController?.dispose();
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

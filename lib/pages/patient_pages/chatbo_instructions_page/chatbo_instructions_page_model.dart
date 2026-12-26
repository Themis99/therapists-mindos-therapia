import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'chatbo_instructions_page_widget.dart' show ChatboInstructionsPageWidget;
import 'package:flutter/material.dart';

class ChatboInstructionsPageModel
    extends FlutterFlowModel<ChatboInstructionsPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getMatchedPatientData)] action in Button widget.
  ApiCallResponse? apiResultp5d;
  // Stores action output result for [Backend Call - API (DraftPatientBotDirective)] action in Button widget.
  ApiCallResponse? apiResult8ly;
  // State field(s) for chatbotDirectives widget.
  FocusNode? chatbotDirectivesFocusNode;
  TextEditingController? chatbotDirectivesTextController;
  String? Function(BuildContext, String?)?
      chatbotDirectivesTextControllerValidator;
  // Stores action output result for [Backend Call - API (getMatchedPatientData)] action in Button widget.
  ApiCallResponse? apiResultp5dOnApprove;
  // Stores action output result for [Backend Call - API (approveBotDirective)] action in Button widget.
  ApiCallResponse? approveDirective;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    chatbotDirectivesFocusNode?.dispose();
    chatbotDirectivesTextController?.dispose();
  }
}

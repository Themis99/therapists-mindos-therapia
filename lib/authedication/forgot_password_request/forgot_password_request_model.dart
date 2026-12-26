import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'forgot_password_request_widget.dart' show ForgotPasswordRequestWidget;
import 'package:flutter/material.dart';

class ForgotPasswordRequestModel
    extends FlutterFlowModel<ForgotPasswordRequestWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  String? _textControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '4r40mj54' /* Το Email είναι απαραίτητο */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'kptp8jgi' /* Μη έγγυρη διέυθυνση Email */,
      );
    }
    return null;
  }

  // Stores action output result for [Backend Call - API (forgotPasswordRequest)] action in Button widget.
  ApiCallResponse? apiResultumc;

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

import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'forgot_password_verify_o_t_p_widget.dart'
    show ForgotPasswordVerifyOTPWidget;
import 'package:flutter/material.dart';

class ForgotPasswordVerifyOTPModel
    extends FlutterFlowModel<ForgotPasswordVerifyOTPWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  String? _pinCodeControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'wgvipvg0' /* Ο κωδικός OTP είναι απαραίτητο... */,
      );
    }
    if (val.length < 6) {
      return 'Requires 6 characters.';
    }
    return null;
  }

  // Stores action output result for [Backend Call - API (forgotPasswordVerifyotp)] action in Button widget.
  ApiCallResponse? apiResultbtd;
  // Stores action output result for [Backend Call - API (forgotPasswordResendOTP)] action in Text widget.
  ApiCallResponse? apiResultic1;

  @override
  void initState(BuildContext context) {
    pinCodeController = TextEditingController();
    pinCodeControllerValidator = _pinCodeControllerValidator;
  }

  @override
  void dispose() {
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();
  }
}

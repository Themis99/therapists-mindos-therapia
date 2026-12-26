import '/backend/api_requests/api_calls.dart';
import '/components/top_bar_widget.dart';
import '/drawer/therapists_drawer/therapists_drawer_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'account_settings_page_widget.dart' show AccountSettingsPageWidget;
import 'package:flutter/material.dart';

class AccountSettingsPageModel
    extends FlutterFlowModel<AccountSettingsPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  final formKey4 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (getProfile)] action in accountSettingsPage widget.
  ApiCallResponse? apiResultqm8;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel1;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel2;
  // Model for topBar component.
  late TopBarModel topBarModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '9t0v00b9' /* Το νέο email είναι απαραίτητο */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (changeEmail)] action in Button widget.
  ApiCallResponse? apiResultie3;
  // State field(s) for TextField widget.
  late FocusNode textFieldPasswordVisibilityFocusNode2;
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  late bool passwordVisibility1;
  String? Function(BuildContext, String?)? textController2Validator;
  String? _textController2Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'dze4hplb' /* Ο παλιός κωδικός πρόσβασης είν... */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  late FocusNode textFieldPasswordVisibilityFocusNode3;
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3;
  late bool passwordVisibility2;
  String? Function(BuildContext, String?)? textController3Validator;
  String? _textController3Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'u65dj9rh' /* Ο νέος κωδικός πρόσβασης είναι... */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  late FocusNode textFieldPasswordVisibilityFocusNode4;
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController4;
  late bool passwordVisibility3;
  String? Function(BuildContext, String?)? textController4Validator;
  String? _textController4Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'vvp8qb0r' /* Ο νέος κωδικός πρόσβασης είναι... */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (changePassword)] action in Button widget.
  ApiCallResponse? apiResultkwf;

  @override
  void initState(BuildContext context) {
    therapistsDrawerModel1 =
        createModel(context, () => TherapistsDrawerModel());
    therapistsDrawerModel2 =
        createModel(context, () => TherapistsDrawerModel());
    topBarModel = createModel(context, () => TopBarModel());
    textController1Validator = _textController1Validator;
    textFieldPasswordVisibilityFocusNode2 = FocusNode();
    passwordVisibility1 = false;
    textController2Validator = _textController2Validator;
    textFieldPasswordVisibilityFocusNode3 = FocusNode();
    passwordVisibility2 = false;
    textController3Validator = _textController3Validator;
    textFieldPasswordVisibilityFocusNode4 = FocusNode();
    passwordVisibility3 = false;
    textController4Validator = _textController4Validator;
  }

  @override
  void dispose() {
    therapistsDrawerModel1.dispose();
    therapistsDrawerModel2.dispose();
    topBarModel.dispose();
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
    textFieldPasswordVisibilityFocusNode2.dispose();
    textFieldFocusNode3?.dispose();
    textController3?.dispose();
    textFieldPasswordVisibilityFocusNode3.dispose();
    textFieldFocusNode4?.dispose();
    textController4?.dispose();
    textFieldPasswordVisibilityFocusNode4.dispose();
  }
}

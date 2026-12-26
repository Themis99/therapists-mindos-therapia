import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'licence_number_widget.dart' show LicenceNumberWidget;
import 'package:flutter/material.dart';

class LicenceNumberModel extends FlutterFlowModel<LicenceNumberWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (getProfile)] action in licenceNumber widget.
  ApiCallResponse? apiResultqm8;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  String? _textControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'duix4are' /* Ο αιθμος αδειας είναι απαραίτη... */,
      );
    }

    return null;
  }

  // State field(s) for countryChips widget.
  FormFieldController<List<String>>? countryChipsValueController;
  String? get countryChipsValue =>
      countryChipsValueController?.value?.firstOrNull;
  set countryChipsValue(String? val) =>
      countryChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // Stores action output result for [Backend Call - API (changeLicence)] action in Button widget.
  ApiCallResponse? apiResultrli;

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

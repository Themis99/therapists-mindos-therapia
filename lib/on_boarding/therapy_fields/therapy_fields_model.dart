import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'therapy_fields_widget.dart' show TherapyFieldsWidget;
import 'package:flutter/material.dart';

class TherapyFieldsModel extends FlutterFlowModel<TherapyFieldsWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in therapyFields widget.
  ApiCallResponse? apiResultqm8;
  // State field(s) for countryChips widget.
  FormFieldController<List<String>>? countryChipsValueController;
  List<String>? get countryChipsValues => countryChipsValueController?.value;
  set countryChipsValues(List<String>? val) =>
      countryChipsValueController?.value = val;
  // Stores action output result for [Backend Call - API (changeTherapeuticFields)] action in Button widget.
  ApiCallResponse? apiResultjm2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

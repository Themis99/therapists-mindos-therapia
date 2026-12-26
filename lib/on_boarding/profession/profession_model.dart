import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'profession_widget.dart' show ProfessionWidget;
import 'package:flutter/material.dart';

class ProfessionModel extends FlutterFlowModel<ProfessionWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in Profession widget.
  ApiCallResponse? apiResultqm8;
  // State field(s) for countryChips widget.
  FormFieldController<List<String>>? countryChipsValueController;
  String? get countryChipsValue =>
      countryChipsValueController?.value?.firstOrNull;
  set countryChipsValue(String? val) =>
      countryChipsValueController?.value = val != null ? [val] : [];
  // Stores action output result for [Backend Call - API (changeProfession)] action in Button widget.
  ApiCallResponse? apiResultapl;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'teams_widget.dart' show TeamsWidget;
import 'package:flutter/material.dart';

class TeamsModel extends FlutterFlowModel<TeamsWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in teams widget.
  ApiCallResponse? apiResultqm8;
  // State field(s) for countryChips widget.
  FormFieldController<List<String>>? countryChipsValueController1;
  List<String>? get countryChipsValues1 => countryChipsValueController1?.value;
  set countryChipsValues1(List<String>? val) =>
      countryChipsValueController1?.value = val;
  // State field(s) for countryChips widget.
  FormFieldController<List<String>>? countryChipsValueController2;
  List<String>? get countryChipsValues2 => countryChipsValueController2?.value;
  set countryChipsValues2(List<String>? val) =>
      countryChipsValueController2?.value = val;
  // Stores action output result for [Backend Call - API (changeTeams)] action in Button widget.
  ApiCallResponse? apiResult6k0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

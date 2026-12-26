import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'therapeutic_approach_widget.dart' show TherapeuticApproachWidget;
import 'package:flutter/material.dart';

class TherapeuticApproachModel
    extends FlutterFlowModel<TherapeuticApproachWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in therapeuticApproach widget.
  ApiCallResponse? apiResultqm8;
  // State field(s) for countryChips widget.
  FormFieldController<List<String>>? countryChipsValueController;
  List<String>? get countryChipsValues => countryChipsValueController?.value;
  set countryChipsValues(List<String>? val) =>
      countryChipsValueController?.value = val;
  // Stores action output result for [Backend Call - API (changeTherapeuticApproach)] action in Button widget.
  ApiCallResponse? apiResultes8;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

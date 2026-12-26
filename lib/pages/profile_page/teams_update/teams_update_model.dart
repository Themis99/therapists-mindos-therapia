import '/backend/api_requests/api_calls.dart';
import '/components/top_bar_widget.dart';
import '/drawer/therapists_drawer/therapists_drawer_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'teams_update_widget.dart' show TeamsUpdateWidget;
import 'package:flutter/material.dart';

class TeamsUpdateModel extends FlutterFlowModel<TeamsUpdateWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in teamsUpdate widget.
  ApiCallResponse? apiResultqm8;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel1;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel2;
  // Model for topBar component.
  late TopBarModel topBarModel;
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
  void initState(BuildContext context) {
    therapistsDrawerModel1 =
        createModel(context, () => TherapistsDrawerModel());
    therapistsDrawerModel2 =
        createModel(context, () => TherapistsDrawerModel());
    topBarModel = createModel(context, () => TopBarModel());
  }

  @override
  void dispose() {
    therapistsDrawerModel1.dispose();
    therapistsDrawerModel2.dispose();
    topBarModel.dispose();
  }
}

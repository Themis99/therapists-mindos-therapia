import '/backend/api_requests/api_calls.dart';
import '/components/top_bar_widget.dart';
import '/drawer/therapists_drawer/therapists_drawer_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'therapeutic_approach_update_widget.dart'
    show TherapeuticApproachUpdateWidget;
import 'package:flutter/material.dart';

class TherapeuticApproachUpdateModel
    extends FlutterFlowModel<TherapeuticApproachUpdateWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in therapeuticApproachUpdate widget.
  ApiCallResponse? apiResultqm8;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel1;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel2;
  // Model for topBar component.
  late TopBarModel topBarModel;
  // State field(s) for methodsChips widget.
  FormFieldController<List<String>>? methodsChipsValueController;
  List<String>? get methodsChipsValues => methodsChipsValueController?.value;
  set methodsChipsValues(List<String>? val) =>
      methodsChipsValueController?.value = val;
  // Stores action output result for [Backend Call - API (changeTherapeuticApproach)] action in Button widget.
  ApiCallResponse? apiResultes8;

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

import '/backend/api_requests/api_calls.dart';
import '/components/top_bar_widget.dart';
import '/drawer/therapists_drawer/therapists_drawer_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'therapy_fields_update_widget.dart' show TherapyFieldsUpdateWidget;
import 'package:flutter/material.dart';

class TherapyFieldsUpdateModel
    extends FlutterFlowModel<TherapyFieldsUpdateWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in therapyFieldsUpdate widget.
  ApiCallResponse? apiResultqm8;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel1;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel2;
  // Model for topBar component.
  late TopBarModel topBarModel;
  // State field(s) for therapeuticFieldsChips widget.
  FormFieldController<List<String>>? therapeuticFieldsChipsValueController;
  List<String>? get therapeuticFieldsChipsValues =>
      therapeuticFieldsChipsValueController?.value;
  set therapeuticFieldsChipsValues(List<String>? val) =>
      therapeuticFieldsChipsValueController?.value = val;
  // Stores action output result for [Backend Call - API (changeTherapeuticFields)] action in Button widget.
  ApiCallResponse? apiResultjm2;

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

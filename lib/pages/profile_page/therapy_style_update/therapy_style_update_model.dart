import '/backend/api_requests/api_calls.dart';
import '/components/top_bar_widget.dart';
import '/drawer/therapists_drawer/therapists_drawer_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'therapy_style_update_widget.dart' show TherapyStyleUpdateWidget;
import 'package:flutter/material.dart';

class TherapyStyleUpdateModel
    extends FlutterFlowModel<TherapyStyleUpdateWidget> {
  ///  Local state fields for this page.

  String? selectedStyle = '';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in therapyStyleUpdate widget.
  ApiCallResponse? apiResultqm8;
  // Stores action output result for [Backend Call - API (getTherapyStyle)] action in therapyStyleUpdate widget.
  ApiCallResponse? apiResultv0u;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel1;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel2;
  // Model for topBar component.
  late TopBarModel topBarModel;
  // Stores action output result for [Backend Call - API (changeTherapyStyle)] action in Button widget.
  ApiCallResponse? apiResult9od;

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

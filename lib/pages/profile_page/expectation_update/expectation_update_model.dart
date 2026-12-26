import '/backend/api_requests/api_calls.dart';
import '/components/top_bar_widget.dart';
import '/drawer/therapists_drawer/therapists_drawer_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'expectation_update_widget.dart' show ExpectationUpdateWidget;
import 'package:flutter/material.dart';

class ExpectationUpdateModel extends FlutterFlowModel<ExpectationUpdateWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in expectationUpdate widget.
  ApiCallResponse? apiResultqm8;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel1;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel2;
  // Model for topBar component.
  late TopBarModel topBarModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (changeExpectationsNote)] action in Button widget.
  ApiCallResponse? apiResultgme;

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
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}

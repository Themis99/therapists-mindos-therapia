import '/backend/api_requests/api_calls.dart';
import '/components/top_bar_widget.dart';
import '/drawer/therapists_drawer/therapists_drawer_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'upload_image_update_widget.dart' show UploadImageUpdateWidget;
import 'package:flutter/material.dart';

class UploadImageUpdateModel extends FlutterFlowModel<UploadImageUpdateWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in uploadImageUpdate widget.
  ApiCallResponse? apiResultqm8;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel1;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel2;
  // Model for topBar component.
  late TopBarModel topBarModel;
  bool isDataUploading_uploadData97nUpdate = false;
  FFUploadedFile uploadedLocalFile_uploadData97nUpdate =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (changeImage)] action in Container widget.
  ApiCallResponse? apiResultoa4update;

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

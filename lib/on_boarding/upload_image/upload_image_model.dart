import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'upload_image_widget.dart' show UploadImageWidget;
import 'package:flutter/material.dart';

class UploadImageModel extends FlutterFlowModel<UploadImageWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in uploadImage widget.
  ApiCallResponse? apiResultqm8;
  bool isDataUploading_uploadData97n = false;
  FFUploadedFile uploadedLocalFile_uploadData97n =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (changeImage)] action in Container widget.
  ApiCallResponse? apiResultoa4;
  // Stores action output result for [Backend Call - API (changeImage)] action in Button widget.
  ApiCallResponse? apiResultx6e;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

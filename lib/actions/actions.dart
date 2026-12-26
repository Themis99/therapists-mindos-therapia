import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';

Future<bool?> checkPatientAccess(
  BuildContext context, {
  int? patientId,
  String? jwt,
}) async {
  ApiCallResponse? apiResulthry;

  apiResulthry = await PatientsGroup.getMatchedPatientDataCall.call(
    userId: patientId,
    jwt: jwt,
  );

  if ((apiResulthry.succeeded ?? true)) {
    return true;
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        getJsonField(
          (apiResulthry.jsonBody ?? ''),
          r'''$.error''',
        ).toString(),
        style: TextStyle(
          color: FlutterFlowTheme.of(context).secondaryBackground,
        ),
      ),
      duration: Duration(milliseconds: 4000),
      backgroundColor: FlutterFlowTheme.of(context).error,
    ),
  );
  return false;
}

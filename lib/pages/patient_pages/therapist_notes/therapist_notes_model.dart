import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'package:ff_commons/api_requests/api_paging_params.dart';
import 'therapist_notes_widget.dart' show TherapistNotesWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class TherapistNotesModel extends FlutterFlowModel<TherapistNotesWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'q6zol8zt' /* Ο τίτλος ειναι απαραίτητος */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  String? _textController2Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'l6cgaoor' /* Αυτό το πεδίο ειναι απαραίτητο */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (getMatchedPatientData)] action in Button widget.
  ApiCallResponse? apiResultp5d;
  // Stores action output result for [Backend Call - API (createNewNote)] action in Button widget.
  ApiCallResponse? apiResultzjq;
  // Stores action output result for [Backend Call - API (getMatchedPatientData)] action in Button widget.
  ApiCallResponse? apiResultp5donDelete;
  // State field(s) for therapistNotesView widget.

  PagingController<ApiPagingParams, dynamic>?
      therapistNotesViewPagingController;
  Function(ApiPagingParams nextPageMarker)? therapistNotesViewApiCall;

  // Stores action output result for [Backend Call - API (getMatchedPatientData)] action in IconButton widget.
  ApiCallResponse? apiResultp5dOnIndtividualDelete;
  // Stores action output result for [Backend Call - API (deleteTherapistNotes)] action in IconButton widget.
  ApiCallResponse? apiResultadh;

  @override
  void initState(BuildContext context) {
    textController1Validator = _textController1Validator;
    textController2Validator = _textController2Validator;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    therapistNotesViewPagingController?.dispose();
  }

  /// Additional helper methods.
  Future waitForOnePageForTherapistNotesView({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete =
          (therapistNotesViewPagingController?.nextPageKey?.nextPageNumber ??
                  0) >
              0;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  PagingController<ApiPagingParams, dynamic> setTherapistNotesViewController(
    Function(ApiPagingParams) apiCall,
  ) {
    therapistNotesViewApiCall = apiCall;
    return therapistNotesViewPagingController ??=
        _createTherapistNotesViewController(apiCall);
  }

  PagingController<ApiPagingParams, dynamic>
      _createTherapistNotesViewController(
    Function(ApiPagingParams) query,
  ) {
    final controller = PagingController<ApiPagingParams, dynamic>(
      firstPageKey: ApiPagingParams(
        nextPageNumber: 0,
        numItems: 0,
        lastResponse: null,
      ),
    );
    return controller
      ..addPageRequestListener(therapistNotesViewGetAllTherapistNotesPage);
  }

  void therapistNotesViewGetAllTherapistNotesPage(
          ApiPagingParams nextPageMarker) =>
      therapistNotesViewApiCall!(nextPageMarker)
          .then((therapistNotesViewGetAllTherapistNotesResponse) {
        final pageItems = (getJsonField(
                  therapistNotesViewGetAllTherapistNotesResponse.jsonBody,
                  r'''$.data''',
                ) ??
                [])
            .toList() as List;
        final newNumItems = nextPageMarker.numItems + pageItems.length;
        therapistNotesViewPagingController?.appendPage(
          pageItems,
          (pageItems.length > 0)
              ? ApiPagingParams(
                  nextPageNumber: nextPageMarker.nextPageNumber + 1,
                  numItems: newNumItems,
                  lastResponse: therapistNotesViewGetAllTherapistNotesResponse,
                )
              : null,
        );
      });
}

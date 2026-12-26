import '/backend/api_requests/api_calls.dart';
import '/components/top_bar_widget.dart';
import '/drawer/therapists_drawer/therapists_drawer_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'main_page_widget.dart' show MainPageWidget;
import 'package:ff_commons/api_requests/api_paging_params.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class MainPageModel extends FlutterFlowModel<MainPageWidget> {
  ///  Local state fields for this page.

  bool isCallDialogOpen = false;

  String? activeCallSessionId;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in mainPage widget.
  ApiCallResponse? apiResultqm8;
  // Stores action output result for [Backend Call - API (GetTherapistSessionDetail)] action in mainPage widget.
  ApiCallResponse? apiResultuof;
  Completer<ApiCallResponse>? apiRequestCompleter1;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel1;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel2;
  // Model for topBar component.
  late TopBarModel topBarModel;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched3;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched4;
  // Stores action output result for [Backend Call - API (MarkPatientChatRead)] action in Button widget.
  ApiCallResponse? markMessageCall;
  // Stores action output result for [Backend Call - API (GetTherapistCallToken)] action in Button widget.
  ApiCallResponse? apiResultsnh;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched5;
  // Stores action output result for [Backend Call - API (CancelTherapistSession)] action in Button widget.
  ApiCallResponse? cancelTherapistSessionResponseMainMostRecend;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched6;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched7;
  // Stores action output result for [Backend Call - API (WithdrawTherapistRescheduleProposal)] action in Button widget.
  ApiCallResponse? apiResultwaqMainUpocoming;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched8;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched9;
  // Stores action output result for [Backend Call - API (MarkPatientChatRead)] action in Button widget.
  ApiCallResponse? markChatMessageCallMainList;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched10;
  // Stores action output result for [Backend Call - API (CancelTherapistSession)] action in Button widget.
  ApiCallResponse? cancelTherapistSessionResponseMainList;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched11;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched12;
  // Stores action output result for [Backend Call - API (WithdrawTherapistRescheduleProposal)] action in Button widget.
  ApiCallResponse? apiResultwaq;
  // Stores action output result for [Backend Call - API (GetTherapistVideoTestRoom)] action in Button widget.
  ApiCallResponse? testPatientCall;
  // State field(s) for newMatchedPatientsListView widget.

  PagingController<ApiPagingParams, dynamic>?
      newMatchedPatientsListViewPagingController;
  Function(ApiPagingParams nextPageMarker)? newMatchedPatientsListViewApiCall;

  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched2;
  // Stores action output result for [Backend Call - API (MarkPatientChatRead)] action in Button widget.
  ApiCallResponse? markChatsNewMatched;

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
    newMatchedPatientsListViewPagingController?.dispose();
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted1({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleter1?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  PagingController<ApiPagingParams, dynamic>
      setNewMatchedPatientsListViewController(
    Function(ApiPagingParams) apiCall,
  ) {
    newMatchedPatientsListViewApiCall = apiCall;
    return newMatchedPatientsListViewPagingController ??=
        _createNewMatchedPatientsListViewController(apiCall);
  }

  PagingController<ApiPagingParams, dynamic>
      _createNewMatchedPatientsListViewController(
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
      ..addPageRequestListener(
          newMatchedPatientsListViewGetTherapistNewMatchesPage);
  }

  void newMatchedPatientsListViewGetTherapistNewMatchesPage(
          ApiPagingParams nextPageMarker) =>
      newMatchedPatientsListViewApiCall!(nextPageMarker)
          .then((newMatchedPatientsListViewGetTherapistNewMatchesResponse) {
        final pageItems = (getJsonField(
                  newMatchedPatientsListViewGetTherapistNewMatchesResponse
                      .jsonBody,
                  r'''$.data''',
                ) ??
                [])
            .toList() as List;
        final newNumItems = nextPageMarker.numItems + pageItems.length;
        newMatchedPatientsListViewPagingController?.appendPage(
          pageItems,
          (pageItems.length > 0)
              ? ApiPagingParams(
                  nextPageNumber: nextPageMarker.nextPageNumber + 1,
                  numItems: newNumItems,
                  lastResponse:
                      newMatchedPatientsListViewGetTherapistNewMatchesResponse,
                )
              : null,
        );
      });

  Future waitForOnePageForNewMatchedPatientsListView({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = (newMatchedPatientsListViewPagingController
                  ?.nextPageKey?.nextPageNumber ??
              0) >
          0;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}

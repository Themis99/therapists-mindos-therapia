import '/backend/api_requests/api_calls.dart';
import '/components/top_bar_widget.dart';
import '/drawer/therapists_drawer/therapists_drawer_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'package:ff_commons/api_requests/api_paging_params.dart';
import 'schedule_page_widget.dart' show SchedulePageWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SchedulePageModel extends FlutterFlowModel<SchedulePageWidget> {
  ///  Local state fields for this page.

  bool isByphone = false;

  bool isByEmail = true;

  DateTime? selectedSessionDate;

  String? contactFilterMode;

  String? contactSearch;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in schedulePage widget.
  ApiCallResponse? apiResultqm8;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel1;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel2;
  // Model for topBar component.
  late TopBarModel topBarModel;
  // State field(s) for filterField widget.
  FocusNode? filterFieldFocusNode;
  TextEditingController? filterFieldTextController;
  String? Function(BuildContext, String?)? filterFieldTextControllerValidator;
  // State field(s) for programmeSessionsList widget.

  PagingController<ApiPagingParams, dynamic>?
      programmeSessionsListPagingController;
  Function(ApiPagingParams nextPageMarker)? programmeSessionsListApiCall;

  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched13;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched14;
  // Stores action output result for [Backend Call - API (MarkPatientChatRead)] action in Button widget.
  ApiCallResponse? scheduleChatCall;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched15;
  // Stores action output result for [Backend Call - API (CancelTherapistSession)] action in Button widget.
  ApiCallResponse? cancelTherapistSessionResponse;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched16;
  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched17;
  // Stores action output result for [Backend Call - API (WithdrawTherapistRescheduleProposal)] action in Button widget.
  ApiCallResponse? apiResultwaq;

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
    filterFieldFocusNode?.dispose();
    filterFieldTextController?.dispose();

    programmeSessionsListPagingController?.dispose();
  }

  /// Additional helper methods.
  Future waitForOnePageForProgrammeSessionsList({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete =
          (programmeSessionsListPagingController?.nextPageKey?.nextPageNumber ??
                  0) >
              0;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  PagingController<ApiPagingParams, dynamic> setProgrammeSessionsListController(
    Function(ApiPagingParams) apiCall,
  ) {
    programmeSessionsListApiCall = apiCall;
    return programmeSessionsListPagingController ??=
        _createProgrammeSessionsListController(apiCall);
  }

  PagingController<ApiPagingParams, dynamic>
      _createProgrammeSessionsListController(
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
      ..addPageRequestListener(programmeSessionsListGetTherapistSessionsPage);
  }

  void programmeSessionsListGetTherapistSessionsPage(
          ApiPagingParams nextPageMarker) =>
      programmeSessionsListApiCall!(nextPageMarker)
          .then((programmeSessionsListGetTherapistSessionsResponse) {
        final pageItems = (ScheduleGroup.getTherapistSessionsCall.sessions(
                  programmeSessionsListGetTherapistSessionsResponse.jsonBody,
                ) ??
                [])
            .toList() as List;
        final newNumItems = nextPageMarker.numItems + pageItems.length;
        programmeSessionsListPagingController?.appendPage(
          pageItems,
          (pageItems.length > 0)
              ? ApiPagingParams(
                  nextPageNumber: nextPageMarker.nextPageNumber + 1,
                  numItems: newNumItems,
                  lastResponse:
                      programmeSessionsListGetTherapistSessionsResponse,
                )
              : null,
        );
      });
}

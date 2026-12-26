import '/backend/api_requests/api_calls.dart';
import '/components/top_bar_widget.dart';
import '/drawer/therapists_drawer/therapists_drawer_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'history_page_widget.dart' show HistoryPageWidget;
import 'package:ff_commons/api_requests/api_paging_params.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class HistoryPageModel extends FlutterFlowModel<HistoryPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProfile)] action in historyPage widget.
  ApiCallResponse? apiResultqm8;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel1;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel2;
  // Model for topBar component.
  late TopBarModel topBarModel;
  // State field(s) for ListView widget.

  PagingController<ApiPagingParams, dynamic>? listViewPagingController;
  Function(ApiPagingParams nextPageMarker)? listViewApiCall;

  // Stores action output result for [Action Block - checkPatientAccess] action in Button widget.
  bool? isPatientMatched1;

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
    listViewPagingController?.dispose();
  }

  /// Additional helper methods.
  PagingController<ApiPagingParams, dynamic> setListViewController(
    Function(ApiPagingParams) apiCall,
  ) {
    listViewApiCall = apiCall;
    return listViewPagingController ??= _createListViewController(apiCall);
  }

  PagingController<ApiPagingParams, dynamic> _createListViewController(
    Function(ApiPagingParams) query,
  ) {
    final controller = PagingController<ApiPagingParams, dynamic>(
      firstPageKey: ApiPagingParams(
        nextPageNumber: 0,
        numItems: 0,
        lastResponse: null,
      ),
    );
    return controller..addPageRequestListener(listViewGetTherapistHistoryPage);
  }

  void listViewGetTherapistHistoryPage(ApiPagingParams nextPageMarker) =>
      listViewApiCall!(nextPageMarker)
          .then((listViewGetTherapistHistoryResponse) {
        final pageItems =
            (HistoryAndStatisticsGroup.getTherapistHistoryCall.historyItems(
                      listViewGetTherapistHistoryResponse.jsonBody,
                    )! ??
                    [])
                .toList();
        final newNumItems = nextPageMarker.numItems + pageItems.length;
        listViewPagingController?.appendPage(
          pageItems,
          (pageItems.length > 0)
              ? ApiPagingParams(
                  nextPageNumber: nextPageMarker.nextPageNumber + 1,
                  numItems: newNumItems,
                  lastResponse: listViewGetTherapistHistoryResponse,
                )
              : null,
        );
      });
}

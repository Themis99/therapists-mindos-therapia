import '/backend/api_requests/api_calls.dart';
import '/components/top_bar_widget.dart';
import '/drawer/therapists_drawer/therapists_drawer_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'edit_schedule_widget.dart' show EditScheduleWidget;
import 'package:flutter/material.dart';

class EditScheduleModel extends FlutterFlowModel<EditScheduleWidget> {
  ///  Local state fields for this page.

  List<int> mondayHours = [];
  void addToMondayHours(int item) => mondayHours.add(item);
  void removeFromMondayHours(int item) => mondayHours.remove(item);
  void removeAtIndexFromMondayHours(int index) => mondayHours.removeAt(index);
  void insertAtIndexInMondayHours(int index, int item) =>
      mondayHours.insert(index, item);
  void updateMondayHoursAtIndex(int index, Function(int) updateFn) =>
      mondayHours[index] = updateFn(mondayHours[index]);

  List<int> tuesdayHours = [];
  void addToTuesdayHours(int item) => tuesdayHours.add(item);
  void removeFromTuesdayHours(int item) => tuesdayHours.remove(item);
  void removeAtIndexFromTuesdayHours(int index) => tuesdayHours.removeAt(index);
  void insertAtIndexInTuesdayHours(int index, int item) =>
      tuesdayHours.insert(index, item);
  void updateTuesdayHoursAtIndex(int index, Function(int) updateFn) =>
      tuesdayHours[index] = updateFn(tuesdayHours[index]);

  List<int> wednesdayHours = [];
  void addToWednesdayHours(int item) => wednesdayHours.add(item);
  void removeFromWednesdayHours(int item) => wednesdayHours.remove(item);
  void removeAtIndexFromWednesdayHours(int index) =>
      wednesdayHours.removeAt(index);
  void insertAtIndexInWednesdayHours(int index, int item) =>
      wednesdayHours.insert(index, item);
  void updateWednesdayHoursAtIndex(int index, Function(int) updateFn) =>
      wednesdayHours[index] = updateFn(wednesdayHours[index]);

  List<int> thursdayHours = [];
  void addToThursdayHours(int item) => thursdayHours.add(item);
  void removeFromThursdayHours(int item) => thursdayHours.remove(item);
  void removeAtIndexFromThursdayHours(int index) =>
      thursdayHours.removeAt(index);
  void insertAtIndexInThursdayHours(int index, int item) =>
      thursdayHours.insert(index, item);
  void updateThursdayHoursAtIndex(int index, Function(int) updateFn) =>
      thursdayHours[index] = updateFn(thursdayHours[index]);

  List<int> fridayHours = [];
  void addToFridayHours(int item) => fridayHours.add(item);
  void removeFromFridayHours(int item) => fridayHours.remove(item);
  void removeAtIndexFromFridayHours(int index) => fridayHours.removeAt(index);
  void insertAtIndexInFridayHours(int index, int item) =>
      fridayHours.insert(index, item);
  void updateFridayHoursAtIndex(int index, Function(int) updateFn) =>
      fridayHours[index] = updateFn(fridayHours[index]);

  List<int> saturdayHours = [];
  void addToSaturdayHours(int item) => saturdayHours.add(item);
  void removeFromSaturdayHours(int item) => saturdayHours.remove(item);
  void removeAtIndexFromSaturdayHours(int index) =>
      saturdayHours.removeAt(index);
  void insertAtIndexInSaturdayHours(int index, int item) =>
      saturdayHours.insert(index, item);
  void updateSaturdayHoursAtIndex(int index, Function(int) updateFn) =>
      saturdayHours[index] = updateFn(saturdayHours[index]);

  List<int> sundayHours = [];
  void addToSundayHours(int item) => sundayHours.add(item);
  void removeFromSundayHours(int item) => sundayHours.remove(item);
  void removeAtIndexFromSundayHours(int index) => sundayHours.removeAt(index);
  void insertAtIndexInSundayHours(int index, int item) =>
      sundayHours.insert(index, item);
  void updateSundayHoursAtIndex(int index, Function(int) updateFn) =>
      sundayHours[index] = updateFn(sundayHours[index]);

  dynamic config;

  dynamic availability;

  bool scheduleLoaded = false;

  bool isLoading = false;

  bool isSaving = false;

  bool weeklyDirty = false;

  String? pageError;

  List<dynamic> closures = [];
  void addToClosures(dynamic item) => closures.add(item);
  void removeFromClosures(dynamic item) => closures.remove(item);
  void removeAtIndexFromClosures(int index) => closures.removeAt(index);
  void insertAtIndexInClosures(int index, dynamic item) =>
      closures.insert(index, item);
  void updateClosuresAtIndex(int index, Function(dynamic) updateFn) =>
      closures[index] = updateFn(closures[index]);

  int closuresOffset = 0;

  bool closuresLoaded = false;

  String? exceptionDate;

  List<int> exceptionHours = [];
  void addToExceptionHours(int item) => exceptionHours.add(item);
  void removeFromExceptionHours(int item) => exceptionHours.remove(item);
  void removeAtIndexFromExceptionHours(int index) =>
      exceptionHours.removeAt(index);
  void insertAtIndexInExceptionHours(int index, int item) =>
      exceptionHours.insert(index, item);
  void updateExceptionHoursAtIndex(int index, Function(int) updateFn) =>
      exceptionHours[index] = updateFn(exceptionHours[index]);

  dynamic closurePreview;

  List<dynamic> previewSlots = [];
  void addToPreviewSlots(dynamic item) => previewSlots.add(item);
  void removeFromPreviewSlots(dynamic item) => previewSlots.remove(item);
  void removeAtIndexFromPreviewSlots(int index) => previewSlots.removeAt(index);
  void insertAtIndexInPreviewSlots(int index, dynamic item) =>
      previewSlots.insert(index, item);
  void updatePreviewSlotsAtIndex(int index, Function(dynamic) updateFn) =>
      previewSlots[index] = updateFn(previewSlots[index]);

  List<dynamic> requestSlots = [];
  void addToRequestSlots(dynamic item) => requestSlots.add(item);
  void removeFromRequestSlots(dynamic item) => requestSlots.remove(item);
  void removeAtIndexFromRequestSlots(int index) => requestSlots.removeAt(index);
  void insertAtIndexInRequestSlots(int index, dynamic item) =>
      requestSlots.insert(index, item);
  void updateRequestSlotsAtIndex(int index, Function(dynamic) updateFn) =>
      requestSlots[index] = updateFn(requestSlots[index]);

  String? pendingKey;

  String? pendingAction;

  dynamic pendingBody;

  bool exeptionVisible = false;

  List<dynamic> monthlyBreaks = [];
  void addToMonthlyBreaks(dynamic item) => monthlyBreaks.add(item);
  void removeFromMonthlyBreaks(dynamic item) => monthlyBreaks.remove(item);
  void removeAtIndexFromMonthlyBreaks(int index) =>
      monthlyBreaks.removeAt(index);
  void insertAtIndexInMonthlyBreaks(int index, dynamic item) =>
      monthlyBreaks.insert(index, item);
  void updateMonthlyBreaksAtIndex(int index, Function(dynamic) updateFn) =>
      monthlyBreaks[index] = updateFn(monthlyBreaks[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GetSchedulingConfig)] action in editSchedule widget.
  ApiCallResponse? apiResultlhm;
  // Stores action output result for [Backend Call - API (GetTherapistAvailability)] action in editSchedule widget.
  ApiCallResponse? apiResultdw1;
  // Stores action output result for [Backend Call - API (GetTherapistClosures)] action in editSchedule widget.
  ApiCallResponse? loadClosuresResponse;
  // Stores action output result for [Backend Call - API (GetTherapistMonthlyBreaks)] action in editSchedule widget.
  ApiCallResponse? loadMonthlyBreaksResponse;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel1;
  // Model for therapistsDrawer component.
  late TherapistsDrawerModel therapistsDrawerModel2;
  // Model for topBar component.
  late TopBarModel topBarModel;
  // Stores action output result for [Backend Call - API (SaveTherapistAvailability)] action in Button widget.
  ApiCallResponse? saveAvailabilityResponse;
  // Stores action output result for [Backend Call - API (GetTherapistAvailability)] action in Button widget.
  ApiCallResponse? refreshedAvailability;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController1;
  List<String>? get choiceChipsValues1 => choiceChipsValueController1?.value;
  set choiceChipsValues1(List<String>? val) =>
      choiceChipsValueController1?.value = val;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController2;
  List<String>? get choiceChipsValues2 => choiceChipsValueController2?.value;
  set choiceChipsValues2(List<String>? val) =>
      choiceChipsValueController2?.value = val;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController3;
  List<String>? get choiceChipsValues3 => choiceChipsValueController3?.value;
  set choiceChipsValues3(List<String>? val) =>
      choiceChipsValueController3?.value = val;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController4;
  List<String>? get choiceChipsValues4 => choiceChipsValueController4?.value;
  set choiceChipsValues4(List<String>? val) =>
      choiceChipsValueController4?.value = val;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController5;
  List<String>? get choiceChipsValues5 => choiceChipsValueController5?.value;
  set choiceChipsValues5(List<String>? val) =>
      choiceChipsValueController5?.value = val;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController6;
  List<String>? get choiceChipsValues6 => choiceChipsValueController6?.value;
  set choiceChipsValues6(List<String>? val) =>
      choiceChipsValueController6?.value = val;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController7;
  List<String>? get choiceChipsValues7 => choiceChipsValueController7?.value;
  set choiceChipsValues7(List<String>? val) =>
      choiceChipsValueController7?.value = val;
  DateTime? datePicked;
  // State field(s) for exceptionTab widget.
  TabController? exceptionTabController;
  int get exceptionTabCurrentIndex =>
      exceptionTabController != null ? exceptionTabController!.index : 0;
  int get exceptionTabPreviousIndex => exceptionTabController != null
      ? exceptionTabController!.previousIndex
      : 0;

  // State field(s) for exceptionChoiceChips widget.
  FormFieldController<List<String>>? exceptionChoiceChipsValueController;
  List<String>? get exceptionChoiceChipsValues =>
      exceptionChoiceChipsValueController?.value;
  set exceptionChoiceChipsValues(List<String>? val) =>
      exceptionChoiceChipsValueController?.value = val;
  // Stores action output result for [Backend Call - API (PreviewTherapistClosureImpact)] action in Button widget.
  ApiCallResponse? closureImpactResponse;
  // Stores action output result for [Backend Call - API (SaveTherapistClosures)] action in Button widget.
  ApiCallResponse? saveClosureResponse;
  // Stores action output result for [Backend Call - API (GetTherapistClosures)] action in Button widget.
  ApiCallResponse? closuresResponse;
  // Stores action output result for [Backend Call - API (RevokeTherapistClosure)] action in IconButton widget.
  ApiCallResponse? revokeClosureResponse;
  // State field(s) for breakYear widget.
  String? breakYearValue;
  FormFieldController<String>? breakYearValueController;
  // State field(s) for breakMonth widget.
  String? breakMonthValue;
  FormFieldController<String>? breakMonthValueController;
  // Stores action output result for [Backend Call - API (SaveTherapistMonthlyBreak)] action in addMonthlyBreak widget.
  ApiCallResponse? apiResult7oh;
  // Stores action output result for [Backend Call - API (GetTherapistMonthlyBreaks)] action in addMonthlyBreak widget.
  ApiCallResponse? refreshMonthlyBreaksResponse;
  // Stores action output result for [Backend Call - API (RevokeTherapistMonthlyBreak)] action in IconButton widget.
  ApiCallResponse? revokeTherapistMonthlyBreak;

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
    exceptionTabController?.dispose();
  }
}

import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:simple_calendar_i0a8ud/components/calendar_comp_widget.dart'
    as simple_calendar_i0a8ud;
import 'package:simple_calendar_i0a8ud/flutter_flow/flutter_flow_util.dart'
    as simple_calendar_i0a8ud_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'propose_reschedule_dialogue_widget.dart'
    show ProposeRescheduleDialogueWidget;
import 'package:flutter/material.dart';

class ProposeRescheduleDialogueModel
    extends FlutterFlowModel<ProposeRescheduleDialogueWidget> {
  ///  Local state fields for this component.

  List<String> availableDates = [];
  void addToAvailableDates(String item) => availableDates.add(item);
  void removeFromAvailableDates(String item) => availableDates.remove(item);
  void removeAtIndexFromAvailableDates(int index) =>
      availableDates.removeAt(index);
  void insertAtIndexInAvailableDates(int index, String item) =>
      availableDates.insert(index, item);
  void updateAvailableDatesAtIndex(int index, Function(String) updateFn) =>
      availableDates[index] = updateFn(availableDates[index]);

  bool loadingDates = true;

  String? selectedDate;

  List<dynamic> availableSlots = [];
  void addToAvailableSlots(dynamic item) => availableSlots.add(item);
  void removeFromAvailableSlots(dynamic item) => availableSlots.remove(item);
  void removeAtIndexFromAvailableSlots(int index) =>
      availableSlots.removeAt(index);
  void insertAtIndexInAvailableSlots(int index, dynamic item) =>
      availableSlots.insert(index, item);
  void updateAvailableSlotsAtIndex(int index, Function(dynamic) updateFn) =>
      availableSlots[index] = updateFn(availableSlots[index]);

  bool loadingSlots = false;

  String? selectedSlotRef;

  bool isSaving = false;

  String? idempotencyKey;

  String? submittedSlotRef;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (GetTherapistRescheduleDates)] action in proposeRescheduleDialogue widget.
  ApiCallResponse? apiResult6ic;
  // Model for CalendarComp component.
  late simple_calendar_i0a8ud.CalendarCompModel calendarCompModel;
  // Stores action output result for [Backend Call - API (GetTherapistRescheduleSlots)] action in CalendarComp widget.
  ApiCallResponse? apiResultqim;
  // Stores action output result for [Backend Call - API (CreateTherapistRescheduleProposal)] action in Button widget.
  ApiCallResponse? apiResultz9o;

  @override
  void initState(BuildContext context) {
    calendarCompModel = simple_calendar_i0a8ud_util.createModel(
        context, () => simple_calendar_i0a8ud.CalendarCompModel());
  }

  @override
  void dispose() {
    calendarCompModel.dispose();
  }
}

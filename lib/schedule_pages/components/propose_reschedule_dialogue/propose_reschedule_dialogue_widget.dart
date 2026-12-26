import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:simple_calendar_i0a8ud/app_state.dart'
    as simple_calendar_i0a8ud_app_state;
import 'package:simple_calendar_i0a8ud/components/calendar_comp_widget.dart'
    as simple_calendar_i0a8ud;
import 'package:simple_calendar_i0a8ud/flutter_flow/flutter_flow_util.dart'
    as simple_calendar_i0a8ud_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'propose_reschedule_dialogue_model.dart';
export 'propose_reschedule_dialogue_model.dart';

class ProposeRescheduleDialogueWidget extends StatefulWidget {
  const ProposeRescheduleDialogueWidget({
    super.key,
    required this.sessionId,
    required this.sessionRevision,
    required this.originalSessionStart,
  });

  final String? sessionId;
  final int? sessionRevision;
  final DateTime? originalSessionStart;

  @override
  State<ProposeRescheduleDialogueWidget> createState() =>
      _ProposeRescheduleDialogueWidgetState();
}

class _ProposeRescheduleDialogueWidgetState
    extends State<ProposeRescheduleDialogueWidget> {
  late ProposeRescheduleDialogueModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProposeRescheduleDialogueModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.apiResult6ic =
          await ScheduleGroup.getTherapistRescheduleDatesCall.call(
        sessionId: widget.sessionId,
        jwt: FFAppState().accessToken,
      );

      if ((_model.apiResult6ic?.succeeded ?? true)) {
        _model.availableDates = (getJsonField(
          (_model.apiResult6ic?.jsonBody ?? ''),
          r'''$.data''',
          true,
        ) as List?)!
            .map<String>((e) => e.toString())
            .toList()
            .cast<String>()
            .toList()
            .cast<String>();
        safeSetState(() {});
        _model.loadingDates = false;
        safeSetState(() {});
      } else {
        _model.loadingDates = false;
        safeSetState(() {});
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ScheduleGroup.getTherapistRescheduleDatesCall
                  .errorMessage(
                    (_model.apiResult6ic?.jsonBody ?? ''),
                  )
                  .toString(),
              style: TextStyle(
                color: FlutterFlowTheme.of(context).info,
              ),
            ),
            duration: Duration(milliseconds: 4000),
            backgroundColor: FlutterFlowTheme.of(context).error,
          ),
        );
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    context.watch<simple_calendar_i0a8ud_app_state.FFAppState>();

    return Container(
      width: 500.0,
      height: 650.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                FFButtonWidget(
                  onPressed: () async {
                    Navigator.pop(context);
                  },
                  text: FFLocalizations.of(context).getText(
                    'oghn59ot' /* Ακυρωσή */,
                  ),
                  icon: Icon(
                    Icons.arrow_back,
                    size: 15.0,
                  ),
                  options: FFButtonOptions(
                    height: 40.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Color(0xFFF1F4F8),
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryText,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: Color(0xFFDCE5E3),
                    ),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ]
                  .addToStart(SizedBox(width: 20.0))
                  .addToEnd(SizedBox(width: 20.0)),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Text(
                    FFLocalizations.of(context).getText(
                      'kksjwa6s' /* Προτείνετε ημερομηνία και ώρα ... */,
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          fontSize: 18.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ),
              ]
                  .addToStart(SizedBox(width: 20.0))
                  .addToEnd(SizedBox(width: 20.0)),
            ),
            Expanded(
              child: Container(
                height: 350.0,
                decoration: BoxDecoration(),
                child: simple_calendar_i0a8ud_util.wrapWithModel(
                  model: _model.calendarCompModel,
                  updateCallback: () => safeSetState(() {}),
                  child: simple_calendar_i0a8ud.CalendarCompWidget(
                    inputDate: widget.originalSessionStart!,
                    availableDates: _model.availableDates,
                    onSelectDateAction: (selectedDate) async {
                      _model.selectedDate = dateTimeFormat(
                        "yyyy-MM-dd",
                        selectedDate,
                        locale: FFLocalizations.of(context).languageCode,
                      );
                      _model.availableSlots = [];
                      _model.selectedSlotRef = '';
                      _model.loadingSlots = true;
                      safeSetState(() {});
                      _model.apiResultqim = await ScheduleGroup
                          .getTherapistRescheduleSlotsCall
                          .call(
                        sessionId: widget.sessionId,
                        date: _model.selectedDate,
                        jwt: FFAppState().accessToken,
                      );

                      if ((_model.apiResultqim?.succeeded ?? true)) {
                        _model.availableSlots = getJsonField(
                          (_model.apiResultqim?.jsonBody ?? ''),
                          r'''$.data''',
                          true,
                        )!
                            .toList()
                            .cast<dynamic>();
                        _model.loadingSlots = false;
                        safeSetState(() {});
                      } else {
                        _model.loadingSlots = false;
                        safeSetState(() {});
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              ScheduleGroup.getTherapistRescheduleSlotsCall
                                  .errorMessage(
                                    (_model.apiResultqim?.jsonBody ?? ''),
                                  )
                                  .toString(),
                              style: TextStyle(
                                color: FlutterFlowTheme.of(context).info,
                              ),
                            ),
                            duration: Duration(milliseconds: 4000),
                            backgroundColor: FlutterFlowTheme.of(context).error,
                          ),
                        );
                      }

                      safeSetState(() {});
                    },
                    onClearDateAction: () async {
                      _model.selectedDate = '';
                      _model.availableSlots = [];
                      _model.selectedSlotRef = '';
                      _model.loadingSlots = false;
                      safeSetState(() {});
                    },
                  ),
                ),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(
                  FFLocalizations.of(context).getText(
                    'lta5veqa' /* Επιλέξτε ώρα */,
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ]
                  .addToStart(SizedBox(width: 20.0))
                  .addToEnd(SizedBox(width: 20.0)),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Builder(
                    builder: (context) {
                      final slotItem = _model.availableSlots.toList();

                      return Wrap(
                        spacing: 20.0,
                        runSpacing: 20.0,
                        alignment: WrapAlignment.start,
                        crossAxisAlignment: WrapCrossAlignment.start,
                        direction: Axis.horizontal,
                        runAlignment: WrapAlignment.start,
                        verticalDirection: VerticalDirection.down,
                        clipBehavior: Clip.none,
                        children:
                            List.generate(slotItem.length, (slotItemIndex) {
                          final slotItemItem = slotItem[slotItemIndex];
                          return InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              _model.selectedSlotRef = getJsonField(
                                slotItemItem,
                                r'''$.slot_ref''',
                              ).toString();
                              safeSetState(() {});
                            },
                            child: Container(
                              width: 90.0,
                              height: 35.0,
                              decoration: BoxDecoration(
                                color: _model.selectedSlotRef ==
                                        getJsonField(
                                          slotItemItem,
                                          r'''$.slot_ref''',
                                        ).toString()
                                    ? Color(0xFF2FA39C)
                                    : FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                borderRadius: BorderRadius.circular(12.0),
                                border: Border.all(
                                  color: _model.selectedSlotRef ==
                                          getJsonField(
                                            slotItemItem,
                                            r'''$.slot_ref''',
                                          ).toString()
                                      ? FlutterFlowTheme.of(context)
                                          .secondaryBackground
                                      : Color(0xFFDCE7E6),
                                  width: 1.5,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.center).flutterValue,
                                children: [
                                  Text(
                                    '${getJsonField(
                                      slotItemItem,
                                      r'''$.hour''',
                                    ).toString()}:00',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: _model.selectedSlotRef ==
                                                  getJsonField(
                                                    slotItemItem,
                                                    r'''$.slot_ref''',
                                                  ).toString()
                                              ? FlutterFlowTheme.of(context)
                                                  .secondaryBackground
                                              : FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      );
                    },
                  ),
                ),
              ]
                  .addToStart(SizedBox(width: 20.0))
                  .addToEnd(SizedBox(width: 20.0)),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(
                  FFLocalizations.of(context).getText(
                    'ct7tu3lj' /* Παρακαλώ επιλέξτε ώρα */,
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).error,
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ]
                  .addToStart(SizedBox(width: 20.0))
                  .addToEnd(SizedBox(width: 20.0)),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: (FFMainAxisAlignment.center).flutterValue,
              children: [
                FFButtonWidget(
                  onPressed: ((_model.selectedSlotRef == null ||
                              _model.selectedSlotRef == '') ||
                          _model.loadingDates ||
                          _model.loadingSlots ||
                          _model.isSaving)
                      ? null
                      : () async {
                          if (!_model.isSaving) {
                            _model.isSaving = true;
                            safeSetState(() {});
                            if (_model.idempotencyKey == null ||
                                _model.idempotencyKey == '') {
                              _model.submittedSlotRef = _model.selectedSlotRef;
                              _model.idempotencyKey = functions.newSaveKey();
                              safeSetState(() {});
                            }
                            _model.apiResultz9o = await ScheduleGroup
                                .createTherapistRescheduleProposalCall
                                .call(
                              sessionId: widget.sessionId,
                              expectedRevision: widget.sessionRevision,
                              slotRef: _model.submittedSlotRef,
                              idempotencyKey: functions.newSaveKey(),
                              jwt: FFAppState().accessToken,
                              languageCode: FFAppState().languageSelected,
                            );

                            if ((_model.apiResultz9o?.succeeded ?? true)) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Η αρχική συνεδρία παραμένει σε ισχύ. Η αλλαγή θα εφαρμοστεί μόνο αν την αποδεχτεί ο ασθενής.',
                                    style: TextStyle(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                    ),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).success,
                                ),
                              );
                              Navigator.pop(context);
                            } else {
                              _model.isSaving = false;
                              safeSetState(() {});
                              if (((_model.apiResultz9o?.statusCode ?? 200) >=
                                      400) &&
                                  ((_model.apiResultz9o?.statusCode ?? 200) <
                                      500)) {
                                _model.idempotencyKey = null;
                                _model.submittedSlotRef = null;
                                safeSetState(() {});
                              }
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Δεν ήταν δυνατή η επιβεβαίωση της υποβολής. Δοκιμάστε ξανά.',
                                    style: TextStyle(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                    ),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).error,
                                ),
                              );
                              Navigator.pop(context);
                            }
                          }

                          safeSetState(() {});
                        },
                  text: FFLocalizations.of(context).getText(
                    'azv6mauc' /* Αποστολή πρότασης */,
                  ),
                  options: FFButtonOptions(
                    width: 300.0,
                    height: 40.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Color(0xFF2FA39C),
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: Colors.white,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                    elevation: 0.0,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ]
                  .addToStart(SizedBox(width: 20.0))
                  .addToEnd(SizedBox(width: 20.0)),
            ),
          ]
              .divide(SizedBox(height: 20.0))
              .addToStart(SizedBox(height: 20.0))
              .addToEnd(SizedBox(height: 20.0)),
        ),
      ),
    );
  }
}

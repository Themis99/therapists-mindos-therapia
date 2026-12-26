import '/backend/schema/structs/index.dart';
import '/components/day_text_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'dart:math' as math;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'calendar_comp_model.dart';
export 'calendar_comp_model.dart';

class CalendarCompWidget extends StatefulWidget {
  const CalendarCompWidget({
    super.key,
    required this.inputDate,
    this.onSelectDateAction,
    this.initialSelectedDate,
    this.availableDates,
    required this.onClearDateAction,
  });

  final DateTime? inputDate;
  final Future Function(DateTime? selectedDate)? onSelectDateAction;
  final DateTime? initialSelectedDate;
  final List<String>? availableDates;
  final Future Function()? onClearDateAction;

  @override
  State<CalendarCompWidget> createState() => _CalendarCompWidgetState();
}

class _CalendarCompWidgetState extends State<CalendarCompWidget> {
  late CalendarCompModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CalendarCompModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.inputDate = widget!.inputDate;
      safeSetState(() {});
      if (widget!.initialSelectedDate != null) {
        _model.selectedDate = widget!.initialSelectedDate;
        safeSetState(() {});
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
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(15.0),
        border: Border.all(
          color: Color(0xFFDCE7E6),
          width: 1.5,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Transform.rotate(
                  angle: 180.0 * (math.pi / 180),
                  child: FlutterFlowIconButton(
                    borderColor: Colors.transparent,
                    borderRadius: 30.0,
                    buttonSize: 45.0,
                    icon: Icon(
                      FFIcons.karrowForwardIos80dp000000FILL0Wght600GRAD0Opsz48,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 24.0,
                    ),
                    onPressed: () async {
                      _model.inputDate =
                          functions.getLastMonthDateTime(_model.inputDate!);
                      safeSetState(() {});
                    },
                  ),
                ),
                Text(
                  '${dateTimeFormat(
                    "MMMM",
                    dateTimeFromSecondsSinceEpoch(valueOrDefault<int>(
                      _model.inputDate?.secondsSinceEpoch,
                      0,
                    )),
                    locale: FFLocalizations.of(context).languageCode,
                  )} ${valueOrDefault<String>(
                    dateTimeFormat(
                      "y",
                      _model.inputDate,
                      locale: FFLocalizations.of(context).languageCode,
                    ),
                    '0',
                  )}',
                  style: FlutterFlowTheme.of(context).labelLarge.override(
                        font: GoogleFonts.golosText(
                          fontWeight: FlutterFlowTheme.of(context)
                              .labelLarge
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                        ),
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).labelLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelLarge.fontStyle,
                      ),
                ),
                FlutterFlowIconButton(
                  borderColor: Colors.transparent,
                  borderRadius: 30.0,
                  buttonSize: 45.0,
                  icon: Icon(
                    FFIcons.karrowForwardIos80dp000000FILL0Wght600GRAD0Opsz48,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 24.0,
                  ),
                  onPressed: () async {
                    _model.inputDate =
                        functions.getNextMonthDateTime(_model.inputDate!);
                    safeSetState(() {});
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20.0, 10.0, 20.0, 10.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: wrapWithModel(
                    model: _model.dayLabelModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: DayTextWidget(
                      day: FFLocalizations.of(context).getText(
                        'e2jnwud0' /* Δευ */,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: wrapWithModel(
                    model: _model.dayLabelModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: DayTextWidget(
                      day: FFLocalizations.of(context).getText(
                        'bmqimpdy' /* Τρί */,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: wrapWithModel(
                    model: _model.dayLabelModel3,
                    updateCallback: () => safeSetState(() {}),
                    child: DayTextWidget(
                      day: FFLocalizations.of(context).getText(
                        'vqdk8pkd' /* Τετ */,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: wrapWithModel(
                    model: _model.dayLabelModel4,
                    updateCallback: () => safeSetState(() {}),
                    child: DayTextWidget(
                      day: FFLocalizations.of(context).getText(
                        '1b6m7sqh' /* Πέμ */,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: wrapWithModel(
                    model: _model.dayLabelModel5,
                    updateCallback: () => safeSetState(() {}),
                    child: DayTextWidget(
                      day: FFLocalizations.of(context).getText(
                        'ry14834c' /* Παρ */,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: wrapWithModel(
                    model: _model.dayLabelModel6,
                    updateCallback: () => safeSetState(() {}),
                    child: DayTextWidget(
                      day: FFLocalizations.of(context).getText(
                        'kamd33uw' /* Σάβ */,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: wrapWithModel(
                    model: _model.dayLabelModel7,
                    updateCallback: () => safeSetState(() {}),
                    child: DayTextWidget(
                      day: FFLocalizations.of(context).getText(
                        '0wund4lc' /* Κυρ */,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
              child: Builder(
                builder: (context) {
                  final calendar =
                      functions.getCalendarForMonth(_model.inputDate!).toList();

                  return GridView.builder(
                    padding: EdgeInsets.zero,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      crossAxisSpacing: 4.0,
                      mainAxisSpacing: 0.0,
                      childAspectRatio: 1.2,
                    ),
                    primary: false,
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: calendar.length,
                    itemBuilder: (context, calendarIndex) {
                      final calendarItem = calendar[calendarIndex];
                      return Builder(
                        builder: (context) {
                          if (functions.isPastCalendarDay(
                              calendarItem.calendarDate, getCurrentTimestamp)) {
                            return Container(
                              width: 40.0,
                              height: 35.0,
                              decoration: BoxDecoration(),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.center).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      if (valueOrDefault<bool>(
                                              widget!.availableDates
                                                  ?.contains(dateTimeFormat(
                                                "yyyy-MM-dd",
                                                calendarItem.calendarDate,
                                                locale:
                                                    FFLocalizations.of(context)
                                                        .languageCode,
                                              )),
                                              false) &&
                                          (functions.isPastCalendarDay(
                                                  calendarItem.calendarDate,
                                                  getCurrentTimestamp) ==
                                              false)) {
                                        _model.selectedDate =
                                            calendarItem.calendarDate;
                                        safeSetState(() {});
                                        await widget.onSelectDateAction?.call(
                                          _model.selectedDate,
                                        );
                                      } else {
                                        _model.selectedDate = null;
                                        safeSetState(() {});
                                        await widget.onClearDateAction?.call();
                                      }
                                    },
                                    child: Container(
                                      width: 30.0,
                                      height: 30.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                        border: Border.all(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          width: 0.0,
                                        ),
                                      ),
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 1.0),
                                        child: Text(
                                          dateTimeFormat(
                                            "d",
                                            dateTimeFromSecondsSinceEpoch(
                                                valueOrDefault<int>(
                                              calendarItem.calendarDate
                                                  ?.secondsSinceEpoch,
                                              0,
                                            )),
                                            locale: FFLocalizations.of(context)
                                                .languageCode,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .labelLarge
                                              .override(
                                                font: GoogleFonts.golosText(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .grayLight,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .fontStyle,
                                                lineHeight: 1.1,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 4.0)),
                              ),
                            );
                          } else {
                            return Container(
                              width: 50.0,
                              height: 35.0,
                              decoration: BoxDecoration(),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      if (valueOrDefault<bool>(
                                              widget!.availableDates
                                                  ?.contains(dateTimeFormat(
                                                "yyyy-MM-dd",
                                                calendarItem.calendarDate,
                                                locale:
                                                    FFLocalizations.of(context)
                                                        .languageCode,
                                              )),
                                              false) &&
                                          (functions.isPastCalendarDay(
                                                  calendarItem.calendarDate,
                                                  getCurrentTimestamp) ==
                                              false)) {
                                        _model.selectedDate =
                                            calendarItem.calendarDate;
                                        safeSetState(() {});
                                        await widget.onSelectDateAction?.call(
                                          _model.selectedDate,
                                        );
                                      } else {
                                        _model.selectedDate = null;
                                        safeSetState(() {});
                                        await widget.onClearDateAction?.call();
                                      }
                                    },
                                    child: Container(
                                      width: 30.0,
                                      height: 30.0,
                                      decoration: BoxDecoration(
                                        color: dateTimeFormat(
                                                  "yyyy-MM-dd",
                                                  calendarItem.calendarDate,
                                                  locale: FFLocalizations.of(
                                                          context)
                                                      .languageCode,
                                                ) ==
                                                dateTimeFormat(
                                                  "yyyy-MM-dd",
                                                  _model.selectedDate,
                                                  locale: FFLocalizations.of(
                                                          context)
                                                      .languageCode,
                                                )
                                            ? Color(0xFF2E7D32)
                                            : Color(0xFFF8FBFB),
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                        border: Border.all(
                                          color: valueOrDefault<bool>(
                                                  widget!.availableDates
                                                      ?.contains(dateTimeFormat(
                                                    "yyyy-MM-dd",
                                                    calendarItem.calendarDate,
                                                    locale: FFLocalizations.of(
                                                            context)
                                                        .languageCode,
                                                  )),
                                                  false)
                                              ? Color(0xFFDCE5E3)
                                              : Color(0xFFDCE5E3),
                                          width: 0.0,
                                        ),
                                      ),
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Text(
                                        dateTimeFormat(
                                          "d",
                                          dateTimeFromSecondsSinceEpoch(
                                              valueOrDefault<int>(
                                            calendarItem.calendarDate
                                                ?.secondsSinceEpoch,
                                            0,
                                          )),
                                          locale: FFLocalizations.of(context)
                                              .languageCode,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .override(
                                              font: GoogleFonts.golosText(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .fontStyle,
                                              ),
                                              color: dateTimeFormat(
                                                        "yyyy-MM-dd",
                                                        calendarItem
                                                            .calendarDate,
                                                        locale:
                                                            FFLocalizations.of(
                                                                    context)
                                                                .languageCode,
                                                      ) ==
                                                      dateTimeFormat(
                                                        "yyyy-MM-dd",
                                                        _model.selectedDate,
                                                        locale:
                                                            FFLocalizations.of(
                                                                    context)
                                                                .languageCode,
                                                      )
                                                  ? FlutterFlowTheme.of(context)
                                                      .secondaryBackground
                                                  : Color(0xFF111827),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .fontStyle,
                                              lineHeight: 1.1,
                                            ),
                                      ),
                                    ),
                                  ),
                                  if (widget!.availableDates
                                          ?.contains(dateTimeFormat(
                                        "yyyy-MM-dd",
                                        calendarItem.calendarDate,
                                        locale: FFLocalizations.of(context)
                                            .languageCode,
                                      )) ??
                                      true)
                                    Container(
                                      width: 8.0,
                                      height: 8.0,
                                      decoration: BoxDecoration(
                                        color: Color(0xFF2E7D32),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                ].divide(SizedBox(height: 4.0)),
                              ),
                            );
                          }
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ),
          Container(
            height: 40.0,
            decoration: BoxDecoration(),
          ),
        ].addToStart(SizedBox(height: 16.0)),
      ),
    );
  }
}

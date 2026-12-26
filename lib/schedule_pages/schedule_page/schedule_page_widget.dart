import '/auth/custom_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/components/top_bar_widget.dart';
import '/drawer/therapists_drawer/therapists_drawer_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/schedule_pages/components/calendar_filter/calendar_filter_widget.dart';
import '/schedule_pages/components/cancel_therapist_session_dialogue/cancel_therapist_session_dialogue_widget.dart';
import '/schedule_pages/components/no_booked_sessions/no_booked_sessions_widget.dart';
import '/schedule_pages/components/propose_reschedule_dialogue/propose_reschedule_dialogue_widget.dart';
import '/schedule_pages/components/withdraw_reschedule_dialogue/withdraw_reschedule_dialogue_widget.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:badges/badges.dart' as badges;
import 'package:ff_commons/api_requests/api_paging_params.dart';
import 'package:simple_calendar_i0a8ud/app_state.dart'
    as simple_calendar_i0a8ud_app_state;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:provider/provider.dart';
import 'schedule_page_model.dart';
export 'schedule_page_model.dart';

class SchedulePageWidget extends StatefulWidget {
  const SchedulePageWidget({super.key});

  static String routeName = 'schedulePage';
  static String routePath = '/schedulePage';

  @override
  State<SchedulePageWidget> createState() => _SchedulePageWidgetState();
}

class _SchedulePageWidgetState extends State<SchedulePageWidget> {
  late SchedulePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SchedulePageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      Function() _navigate = () {};
      _model.apiResultqm8 =
          await TherapistProfileAndBioGroup.getProfileCall.call(
        jwt: FFAppState().accessToken,
        languageCode: FFAppState().languageSelected,
      );

      if (!(_model.apiResultqm8?.succeeded ?? true)) {
        GoRouter.of(context).prepareAuthEvent();
        await authManager.signOut();
        GoRouter.of(context).clearRedirectLocation();

        _navigate =
            () => context.goNamedAuth(LoginWidget.routeName, context.mounted);
      }

      _navigate();
    });

    _model.filterFieldTextController ??= TextEditingController();
    _model.filterFieldFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    context.watch<simple_calendar_i0a8ud_app_state.FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        resizeToAvoidBottomInset: false,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        drawer: Container(
          width: 300.0,
          child: Drawer(
            elevation: 16.0,
            child: wrapWithModel(
              model: _model.therapistsDrawerModel1,
              updateCallback: () => safeSetState(() {}),
              child: TherapistsDrawerWidget(
                activeIndex: 4,
              ),
            ),
          ),
        ),
        body: Stack(
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                if (responsiveVisibility(
                  context: context,
                  phone: false,
                  tablet: false,
                  tabletLandscape: false,
                ))
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: Container(
                          width: 320.0,
                          height: 100.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                          ),
                          child: wrapWithModel(
                            model: _model.therapistsDrawerModel2,
                            updateCallback: () => safeSetState(() {}),
                            child: TherapistsDrawerWidget(
                              activeIndex: 4,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Container(
                            width: double.infinity,
                            constraints: BoxConstraints(
                              maxWidth: 850.0,
                            ),
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.stretch).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                if (responsiveVisibility(
                                  context: context,
                                  desktop: false,
                                ))
                                  Expanded(
                                    child: wrapWithModel(
                                      model: _model.topBarModel,
                                      updateCallback: () => safeSetState(() {}),
                                      child: TopBarWidget(
                                        onMenuTap: () async {
                                          scaffoldKey.currentState!
                                              .openDrawer();
                                        },
                                      ),
                                    ),
                                  ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Text(
                                      FFLocalizations.of(context).getText(
                                        'yncrlg6q' /* Πρόγραμμα */,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            fontSize: 28.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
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
                                          'ykplxzg8' /* Όλα τα προσεχή ραντεβού σας. */,
                                        ),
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
                                              color: Color(0xFF67777E),
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ]
                                      .addToStart(SizedBox(width: 20.0))
                                      .addToEnd(SizedBox(width: 20.0)),
                                ),
                                FutureBuilder<ApiCallResponse>(
                                  future: TherapistProfileAndBioGroup
                                      .therapistProfileDataCall
                                      .call(
                                    jwt: FFAppState().accessToken,
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 100.0,
                                          height: 100.0,
                                          child: SpinKitPulse(
                                            color: Color(0xFF2FA39C),
                                            size: 100.0,
                                          ),
                                        ),
                                      );
                                    }
                                    final rowTherapistProfileDataResponse =
                                        snapshot.data!;

                                    return Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      children: [
                                        if (((String? reasons) {
                                              return !(reasons ?? '').contains(
                                                  'DELETION_REQUESTED');
                                            }(getJsonField(
                                              rowTherapistProfileDataResponse
                                                  .jsonBody,
                                              r'''$.eligibility.reasons''',
                                            ).toString())) &&
                                            !FFAppState().isPendingDeletion)
                                          Flexible(
                                            child: FFButtonWidget(
                                              onPressed: () async {
                                                context.pushNamed(
                                                    EditScheduleWidget
                                                        .routeName);
                                              },
                                              text: FFLocalizations.of(context)
                                                  .getText(
                                                'q7896jjv' /* Διαμόρφωση προγράμματος */,
                                              ),
                                              icon: Icon(
                                                Icons.tune,
                                                size: 20.0,
                                              ),
                                              options: FFButtonOptions(
                                                width: 500.0,
                                                height: 40.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                textStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .override(
                                                          font: GoogleFonts
                                                              .interTight(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFFDCE5E3),
                                                  width: 2.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(12.0),
                                              ),
                                            ),
                                          ),
                                      ]
                                          .addToStart(SizedBox(width: 20.0))
                                          .addToEnd(SizedBox(width: 20.0)),
                                    );
                                  },
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 0.0, 20.0, 0.0),
                                  child: Wrap(
                                    spacing: 10.0,
                                    runSpacing: 10.0,
                                    alignment: WrapAlignment.start,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.start,
                                    direction: Axis.horizontal,
                                    runAlignment: WrapAlignment.start,
                                    verticalDirection: VerticalDirection.down,
                                    clipBehavior: Clip.none,
                                    children: [
                                      Builder(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            await showDialog(
                                              context: context,
                                              builder: (dialogContext) {
                                                return Dialog(
                                                  elevation: 0,
                                                  insetPadding: EdgeInsets.zero,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  alignment:
                                                      AlignmentDirectional(
                                                              0.0, 0.0)
                                                          .resolve(
                                                              Directionality.of(
                                                                  context)),
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      FocusScope.of(
                                                              dialogContext)
                                                          .unfocus();
                                                      FocusManager
                                                          .instance.primaryFocus
                                                          ?.unfocus();
                                                    },
                                                    child: CalendarFilterWidget(
                                                      calendarInitialDate:
                                                          getCurrentTimestamp,
                                                      onSelectFilterDate:
                                                          (date) async {
                                                        _model.selectedSessionDate =
                                                            date;
                                                        safeSetState(() {});
                                                      },
                                                    ),
                                                  ),
                                                );
                                              },
                                            );

                                            safeSetState(() => _model
                                                .programmeSessionsListPagingController
                                                ?.refresh());
                                            await _model
                                                .waitForOnePageForProgrammeSessionsList();
                                          },
                                          text: FFLocalizations.of(context)
                                              .getText(
                                            'w3wc8inv' /* Φίλτρο ημερομηνίας */,
                                          ),
                                          icon: Icon(
                                            Icons.calendar_today,
                                            size: 20.0,
                                          ),
                                          options: FFButtonOptions(
                                            width: 500.0,
                                            height: 40.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: FlutterFlowTheme.of(context)
                                                .primaryBackground,
                                            textStyle: FlutterFlowTheme.of(
                                                    context)
                                                .titleSmall
                                                .override(
                                                  font: GoogleFonts.interTight(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontStyle,
                                                ),
                                            elevation: 0.0,
                                            borderSide: BorderSide(
                                              color: Color(0xFFDCE5E3),
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                          ),
                                          showLoadingIndicator: false,
                                        ),
                                      ),
                                      if (_model.selectedSessionDate != null)
                                        FFButtonWidget(
                                          onPressed: () async {
                                            _model.selectedSessionDate = null;
                                            safeSetState(() {});
                                            safeSetState(() => _model
                                                .programmeSessionsListPagingController
                                                ?.refresh());
                                          },
                                          text: _model.selectedSessionDate !=
                                                  null
                                              ? dateTimeFormat(
                                                  "MMMMEEEEd",
                                                  _model.selectedSessionDate,
                                                  locale: FFLocalizations.of(
                                                          context)
                                                      .languageCode,
                                                )
                                              : '',
                                          icon: Icon(
                                            Icons.close,
                                            size: 15.0,
                                          ),
                                          options: FFButtonOptions(
                                            height: 40.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconAlignment: IconAlignment.end,
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: Color(0xFFF1F4F8),
                                            textStyle: FlutterFlowTheme.of(
                                                    context)
                                                .titleSmall
                                                .override(
                                                  font: GoogleFonts.interTight(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontStyle,
                                                ),
                                            elevation: 0.0,
                                            borderSide: BorderSide(
                                              color: Color(0xFFDCE5E3),
                                              width: 1.5,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                          border: Border.all(
                                            color: Color(0xFFDCE5E3),
                                            width: 2.0,
                                          ),
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              (FFCrossAxisAlignment.start)
                                                  .flutterValue,
                                          textBaseline: TextBaseline.alphabetic,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      't6m6fx0g' /* Φίλτρο email / τηλέφωνο: */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          fontSize: 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                              ]
                                                  .addToStart(
                                                      SizedBox(width: 20.0))
                                                  .addToEnd(
                                                      SizedBox(width: 20.0)),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      20.0, 0.0, 20.0, 0.0),
                                              child: Wrap(
                                                spacing: 10.0,
                                                runSpacing: 10.0,
                                                alignment: WrapAlignment.start,
                                                crossAxisAlignment:
                                                    WrapCrossAlignment.start,
                                                direction: Axis.horizontal,
                                                runAlignment:
                                                    WrapAlignment.start,
                                                verticalDirection:
                                                    VerticalDirection.down,
                                                clipBehavior: Clip.none,
                                                children: [
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      _model.isByEmail = true;
                                                      _model.isByphone = false;
                                                      safeSetState(() {});
                                                    },
                                                    child: Container(
                                                      width: 200.0,
                                                      height: 40.0,
                                                      decoration: BoxDecoration(
                                                        color: _model.isByEmail
                                                            ? Color(0xFF33A398)
                                                            : FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryBackground,
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                  8.0),
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  8.0),
                                                        ),
                                                        border: Border.all(
                                                          color: _model
                                                                  .isByEmail
                                                              ? Color(
                                                                  0x00000000)
                                                              : Color(
                                                                  0xFFDCE5E3),
                                                        ),
                                                      ),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          Icon(
                                                            Icons
                                                                .email_outlined,
                                                            color: _model
                                                                    .isByEmail
                                                                ? FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground
                                                                : FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                            size: 24.0,
                                                          ),
                                                          Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              'icetb6vn' /* Email */,
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: _model
                                                                          .isByEmail
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryBackground
                                                                      : FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ]
                                                            .divide(SizedBox(
                                                                width: 5.0))
                                                            .addToStart(
                                                                SizedBox(
                                                                    width: 5.0))
                                                            .addToEnd(SizedBox(
                                                                width: 5.0)),
                                                      ),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      _model.isByphone = true;
                                                      _model.isByEmail = false;
                                                      safeSetState(() {});
                                                    },
                                                    child: Container(
                                                      width: 200.0,
                                                      height: 40.0,
                                                      decoration: BoxDecoration(
                                                        color: _model.isByphone
                                                            ? Color(0xFF33A398)
                                                            : FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryBackground,
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          topRight:
                                                              Radius.circular(
                                                                  8.0),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  8.0),
                                                        ),
                                                        border: Border.all(
                                                          color: _model
                                                                  .isByphone
                                                              ? Color(
                                                                  0x00000000)
                                                              : Color(
                                                                  0xFFDCE5E3),
                                                        ),
                                                      ),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          Icon(
                                                            Icons.phone,
                                                            color: _model
                                                                    .isByphone
                                                                ? FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground
                                                                : FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                            size: 24.0,
                                                          ),
                                                          Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              'pue24tpn' /* Τηλ */,
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: _model
                                                                          .isByphone
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryBackground
                                                                      : FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ]
                                                            .divide(SizedBox(
                                                                width: 5.0))
                                                            .addToStart(
                                                                SizedBox(
                                                                    width: 5.0))
                                                            .addToEnd(SizedBox(
                                                                width: 5.0)),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 250.0,
                                                    decoration: BoxDecoration(),
                                                    child: Container(
                                                      width: 200.0,
                                                      child: TextFormField(
                                                        controller: _model
                                                            .filterFieldTextController,
                                                        focusNode: _model
                                                            .filterFieldFocusNode,
                                                        onFieldSubmitted:
                                                            (_) async {
                                                          safeSetState(() => _model
                                                              .programmeSessionsListPagingController
                                                              ?.refresh());
                                                          await _model
                                                              .waitForOnePageForProgrammeSessionsList();
                                                        },
                                                        autofocus: false,
                                                        enabled: true,
                                                        obscureText: false,
                                                        decoration:
                                                            InputDecoration(
                                                          isDense: true,
                                                          labelStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                          hintText: _model
                                                                  .isByphone
                                                              ? 'Αναζήτηση με κινητό'
                                                              : 'Αναζήτηση με email',
                                                          hintStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                          enabledBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: Color(
                                                                  0xFFDCE5E3),
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          focusedBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: Color(
                                                                  0xFF33A398),
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          errorBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .error,
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          focusedErrorBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .error,
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          filled: true,
                                                          fillColor:
                                                              Color(0xFFF9FBFB),
                                                          prefixIcon: Icon(
                                                            Icons.search_sharp,
                                                          ),
                                                        ),
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              font: GoogleFonts
                                                                  .inter(
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              fontSize: 16.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                        cursorColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        enableInteractiveSelection:
                                                            true,
                                                        validator: _model
                                                            .filterFieldTextControllerValidator
                                                            .asValidator(
                                                                context),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ]
                                              .divide(SizedBox(height: 20.0))
                                              .addToStart(
                                                  SizedBox(height: 20.0))
                                              .addToEnd(SizedBox(height: 20.0)),
                                        ),
                                      ),
                                    ),
                                  ]
                                      .addToStart(SizedBox(width: 20.0))
                                      .addToEnd(SizedBox(width: 20.0)),
                                ),
                                Container(
                                  height: 450.0,
                                  decoration: BoxDecoration(),
                                  child: PagedListView<ApiPagingParams,
                                      dynamic>.separated(
                                    pagingController: _model
                                        .setProgrammeSessionsListController(
                                      (nextPageMarker) => ScheduleGroup
                                          .getTherapistSessionsCall
                                          .call(
                                        bucket: 'upcoming',
                                        offset: nextPageMarker.numItems,
                                        limit: 30,
                                        date: dateTimeFormat(
                                          "yyyy-MM-dd",
                                          _model.selectedSessionDate,
                                          locale: FFLocalizations.of(context)
                                              .languageCode,
                                        ),
                                        jwt: FFAppState().accessToken,
                                        includeRecentCancellations: true,
                                        search: _model
                                            .filterFieldTextController.text,
                                        languageCode:
                                            FFAppState().languageSelected,
                                      ),
                                    ),
                                    padding: EdgeInsets.zero,
                                    primary: false,
                                    reverse: false,
                                    scrollDirection: Axis.vertical,
                                    separatorBuilder: (_, __) =>
                                        SizedBox(height: 20.0),
                                    builderDelegate:
                                        PagedChildBuilderDelegate<dynamic>(
                                      // Customize what your widget looks like when it's loading the first page.
                                      firstPageProgressIndicatorBuilder: (_) =>
                                          Center(
                                        child: SizedBox(
                                          width: 100.0,
                                          height: 100.0,
                                          child: SpinKitPulse(
                                            color: Color(0xFF2FA39C),
                                            size: 100.0,
                                          ),
                                        ),
                                      ),
                                      // Customize what your widget looks like when it's loading another page.
                                      newPageProgressIndicatorBuilder: (_) =>
                                          Center(
                                        child: SizedBox(
                                          width: 100.0,
                                          height: 100.0,
                                          child: SpinKitPulse(
                                            color: Color(0xFF2FA39C),
                                            size: 100.0,
                                          ),
                                        ),
                                      ),
                                      noItemsFoundIndicatorBuilder: (_) =>
                                          NoBookedSessionsWidget(),
                                      itemBuilder:
                                          (context, _, programmeSessionIndex) {
                                        final programmeSessionItem = _model
                                            .programmeSessionsListPagingController!
                                            .itemList![programmeSessionIndex];
                                        return Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              (FFMainAxisAlignment.start)
                                                  .flutterValue,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  (FFMainAxisAlignment.center)
                                                      .flutterValue,
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    width: 1500.0,
                                                    decoration: BoxDecoration(),
                                                    child: Visibility(
                                                      visible: getJsonField(
                                                        programmeSessionItem,
                                                        r'''$.is_first_session_of_day''',
                                                      ),
                                                      child: Text(
                                                        dateTimeFormat(
                                                          "MMMM y",
                                                          functions
                                                              .stringToDate(
                                                                  getJsonField(
                                                            programmeSessionItem,
                                                            r'''$.scheduled_date''',
                                                          ).toString()),
                                                          locale:
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .languageCode,
                                                        ),
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              font: GoogleFonts
                                                                  .inter(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              color: Color(
                                                                  0xFF67777E),
                                                              fontSize: 16.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ]
                                                  .addToStart(
                                                      SizedBox(width: 20.0))
                                                  .addToEnd(
                                                      SizedBox(width: 20.0)),
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  (FFMainAxisAlignment.center)
                                                      .flutterValue,
                                              children: [
                                                Flexible(
                                                  child: Container(
                                                    width: 1500.0,
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12.0),
                                                      border: Border.all(
                                                        color:
                                                            Color(0xFFDCE5E3),
                                                        width: 1.5,
                                                      ),
                                                    ),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      crossAxisAlignment:
                                                          (FFCrossAxisAlignment
                                                                  .stretch)
                                                              .flutterValue,
                                                      textBaseline: TextBaseline
                                                          .alphabetic,
                                                      children: [
                                                        if (getJsonField(
                                                              programmeSessionItem,
                                                              r'''$.is_rescheduled''',
                                                            ) ||
                                                            (getJsonField(
                                                                  programmeSessionItem,
                                                                  r'''$.pending_proposal_id''',
                                                                ) !=
                                                                null) ||
                                                            getJsonField(
                                                              programmeSessionItem,
                                                              r'''$.cancellation_notice_visible''',
                                                            ))
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Expanded(
                                                                child:
                                                                    Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: functions.jsonToString(
                                                                                getJsonField(
                                                                              programmeSessionItem,
                                                                              r'''$.status''',
                                                                            )) ==
                                                                            'cancelled'
                                                                        ? Color(
                                                                            0x26FF5963)
                                                                        : Color(
                                                                            0x27E29236),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            12.0),
                                                                    border:
                                                                        Border
                                                                            .all(
                                                                      color: functions.jsonToString(
                                                                                  getJsonField(
                                                                                programmeSessionItem,
                                                                                r'''$.status''',
                                                                              )) ==
                                                                              'cancelled'
                                                                          ? FlutterFlowTheme.of(context)
                                                                              .error
                                                                          : Color(
                                                                              0xFFE29236),
                                                                    ),
                                                                  ),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children:
                                                                            [
                                                                          FaIcon(
                                                                            FaIconData(const IconData(/* exclamationTriangle */ 0xf071,
                                                                                fontFamily: 'FontAwesomeSolid',
                                                                                fontPackage: 'font_awesome_flutter')),
                                                                            color: functions.jsonToString(getJsonField(
                                                                                      programmeSessionItem,
                                                                                      r'''$.status''',
                                                                                    )) ==
                                                                                    'cancelled'
                                                                                ? FlutterFlowTheme.of(context).error
                                                                                : Color(0xFFE29236),
                                                                            size:
                                                                                24.0,
                                                                          ),
                                                                          Expanded(
                                                                            child:
                                                                                Text(
                                                                              () {
                                                                                if (functions.jsonToString(getJsonField(
                                                                                      programmeSessionItem,
                                                                                      r'''$.status''',
                                                                                    )) ==
                                                                                    'cancelled') {
                                                                                  return getJsonField(
                                                                                    programmeSessionItem,
                                                                                    r'''$.cancellation_message''',
                                                                                  ).toString();
                                                                                } else if (getJsonField(
                                                                                      programmeSessionItem,
                                                                                      r'''$.pending_proposal_id''',
                                                                                    ) !=
                                                                                    null) {
                                                                                  return 'Έχει προταθεί αλλαγή της συνεδρίας για ${dateTimeFormat(
                                                                                    "dd/MM/yyyy, HH:mm",
                                                                                    functions.parseSessionDate(getJsonField(
                                                                                      programmeSessionItem,
                                                                                      r'''$.pending_proposal_target_start''',
                                                                                    ).toString()),
                                                                                    locale: FFLocalizations.of(context).languageCode,
                                                                                  )}. Αναμένεται αποδοχή από τον θεραπευόμενο.';
                                                                                } else {
                                                                                  return FFLocalizations.of(context).getVariableText(
                                                                                    elText: 'Η συνεδρία έχει επαναπρογραμματιστεί.',
                                                                                    enText: 'The session has been rescheduled.',
                                                                                  );
                                                                                }
                                                                              }(),
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    fontSize: 16.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ].divide(SizedBox(width: 20.0)).addToStart(SizedBox(width: 10.0)).addToEnd(SizedBox(width: 10.0)),
                                                                      ),
                                                                    ]
                                                                        .addToStart(SizedBox(
                                                                            height:
                                                                                10.0))
                                                                        .addToEnd(SizedBox(
                                                                            height:
                                                                                10.0)),
                                                                  ),
                                                                ),
                                                              ),
                                                            ]
                                                                .addToStart(
                                                                    SizedBox(
                                                                        width:
                                                                            20.0))
                                                                .addToEnd(SizedBox(
                                                                    width:
                                                                        20.0)),
                                                          ),
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          crossAxisAlignment:
                                                              (FFCrossAxisAlignment
                                                                      .start)
                                                                  .flutterValue,
                                                          textBaseline:
                                                              TextBaseline
                                                                  .alphabetic,
                                                          children: [
                                                            Container(
                                                              width: 50.0,
                                                              height: 50.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Color(
                                                                    0x1A33A398),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12.0),
                                                              ),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    (FFMainAxisAlignment
                                                                            .center)
                                                                        .flutterValue,
                                                                children: [
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        (FFMainAxisAlignment.center)
                                                                            .flutterValue,
                                                                    children: [
                                                                      Icon(
                                                                        Icons
                                                                            .videocam_rounded,
                                                                        color: Color(
                                                                            0xFF33A398),
                                                                        size:
                                                                            24.0,
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Expanded(
                                                                        child: Builder(builder:
                                                                            (context) {
                                                                          final selectionRegistrar =
                                                                              SelectionContainer.maybeOf(context);
                                                                          final richText =
                                                                              RichText(
                                                                            textScaler:
                                                                                MediaQuery.of(context).textScaler,
                                                                            selectionRegistrar:
                                                                                selectionRegistrar,
                                                                            selectionColor:
                                                                                DefaultSelectionStyle.of(context).selectionColor ?? DefaultSelectionStyle.defaultColor,
                                                                            text:
                                                                                TextSpan(
                                                                              children: [
                                                                                TextSpan(
                                                                                  text: getJsonField(
                                                                                    programmeSessionItem,
                                                                                    r'''$.patient.first_name''',
                                                                                  ).toString(),
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        font: GoogleFonts.roboto(
                                                                                          fontWeight: FontWeight.normal,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                        fontSize: 16.0,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.normal,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                                TextSpan(
                                                                                  text: FFLocalizations.of(context).getText(
                                                                                    'bjuo21ul' /*   */,
                                                                                  ),
                                                                                  style: TextStyle(),
                                                                                ),
                                                                                TextSpan(
                                                                                  text: getJsonField(
                                                                                    programmeSessionItem,
                                                                                    r'''$.patient.last_name''',
                                                                                  ).toString(),
                                                                                  style: TextStyle(),
                                                                                )
                                                                              ],
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.roboto(
                                                                                      fontWeight: FontWeight.normal,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    fontSize: 16.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.normal,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          );
                                                                          if (selectionRegistrar ==
                                                                              null) {
                                                                            return richText;
                                                                          }
                                                                          return MouseRegion(
                                                                            cursor:
                                                                                DefaultSelectionStyle.of(context).mouseCursor ?? SystemMouseCursors.text,
                                                                            child:
                                                                                richText,
                                                                          );
                                                                        }),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        (FFCrossAxisAlignment.start)
                                                                            .flutterValue,
                                                                    textBaseline:
                                                                        TextBaseline
                                                                            .alphabetic,
                                                                    children: [
                                                                      Icon(
                                                                        Icons
                                                                            .calendar_today,
                                                                        color: Color(
                                                                            0xFF747989),
                                                                        size:
                                                                            18.0,
                                                                      ),
                                                                      Text(
                                                                        dateTimeFormat(
                                                                          "EEEE d MMMM y",
                                                                          functions
                                                                              .stringToDate(getJsonField(
                                                                            programmeSessionItem,
                                                                            r'''$.scheduled_date''',
                                                                          ).toString()),
                                                                          locale:
                                                                              FFLocalizations.of(context).languageCode,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.normal,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: Color(0xFF67777E),
                                                                              fontSize: 16.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.normal,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            10.0)),
                                                                  ),
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        (FFCrossAxisAlignment.start)
                                                                            .flutterValue,
                                                                    textBaseline:
                                                                        TextBaseline
                                                                            .alphabetic,
                                                                    children: [
                                                                      FaIcon(
                                                                        FaIconData(const IconData(
                                                                            /* clock */ 0xf017,
                                                                            fontFamily:
                                                                                'FontAwesomeRegular',
                                                                            fontPackage:
                                                                                'font_awesome_flutter')),
                                                                        color: Color(
                                                                            0xFF747989),
                                                                        size:
                                                                            18.0,
                                                                      ),
                                                                      Text(
                                                                        functions
                                                                            .sessionStartTimeLabel(getJsonField(
                                                                          programmeSessionItem,
                                                                          r'''$.starts_at''',
                                                                        ).toString()),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.normal,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: Color(0xFF67777E),
                                                                              fontSize: 16.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.normal,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            10.0)),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        10.0)),
                                                              ),
                                                            ),
                                                          ]
                                                              .divide(SizedBox(
                                                                  width: 20.0))
                                                              .addToStart(
                                                                  SizedBox(
                                                                      width:
                                                                          20.0))
                                                              .addToEnd(SizedBox(
                                                                  width: 20.0)),
                                                        ),
                                                        Expanded(
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Expanded(
                                                                child:
                                                                    FFButtonWidget(
                                                                  onPressed:
                                                                      () async {
                                                                    _model.isPatientMatched13 =
                                                                        await action_blocks
                                                                            .checkPatientAccess(
                                                                      context,
                                                                      patientId:
                                                                          getJsonField(
                                                                        programmeSessionItem,
                                                                        r'''$.patient.id''',
                                                                      ),
                                                                      jwt: FFAppState()
                                                                          .accessToken,
                                                                    );
                                                                    if (_model
                                                                        .isPatientMatched13!) {
                                                                      context
                                                                          .pushNamed(
                                                                        UniquePatientDataWidget
                                                                            .routeName,
                                                                        queryParameters:
                                                                            {
                                                                          'patientID':
                                                                              serializeParam(
                                                                            getJsonField(
                                                                              programmeSessionItem,
                                                                              r'''$.patient_id''',
                                                                            ),
                                                                            ParamType.int,
                                                                          ),
                                                                          'patientName':
                                                                              serializeParam(
                                                                            getJsonField(
                                                                              programmeSessionItem,
                                                                              r'''$.patient.first_name''',
                                                                            ).toString(),
                                                                            ParamType.String,
                                                                          ),
                                                                          'patientSurname':
                                                                              serializeParam(
                                                                            getJsonField(
                                                                              programmeSessionItem,
                                                                              r'''$.patient.last_name''',
                                                                            ).toString(),
                                                                            ParamType.String,
                                                                          ),
                                                                          'patientEmail':
                                                                              serializeParam(
                                                                            getJsonField(
                                                                              programmeSessionItem,
                                                                              r'''$.patient.email''',
                                                                            ).toString(),
                                                                            ParamType.String,
                                                                          ),
                                                                        }.withoutNulls,
                                                                      );
                                                                    }

                                                                    safeSetState(
                                                                        () {});
                                                                  },
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'kzc83are' /* Πληροφορίες ασθενούς */,
                                                                  ),
                                                                  icon: Icon(
                                                                    Icons
                                                                        .person_outline,
                                                                    size: 15.0,
                                                                  ),
                                                                  options:
                                                                      FFButtonOptions(
                                                                    height:
                                                                        40.0,
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            16.0,
                                                                            0.0,
                                                                            16.0,
                                                                            0.0),
                                                                    iconPadding:
                                                                        EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    textStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.interTight(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .fontStyle,
                                                                        ),
                                                                    elevation:
                                                                        0.0,
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: Color(
                                                                          0xFFDCE5E3),
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                ),
                                                              ),
                                                            ]
                                                                .addToStart(
                                                                    SizedBox(
                                                                        width:
                                                                            20.0))
                                                                .addToEnd(SizedBox(
                                                                    width:
                                                                        20.0)),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Expanded(
                                                                child: badges
                                                                    .Badge(
                                                                  badgeContent:
                                                                      Text(
                                                                    valueOrDefault<
                                                                        String>(
                                                                      getJsonField(
                                                                        programmeSessionItem,
                                                                        r'''$.patient.unread_message_count''',
                                                                      )?.toString(),
                                                                      '1',
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.interTight(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                          ),
                                                                          color:
                                                                              Colors.white,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                  showBadge:
                                                                      getJsonField(
                                                                    programmeSessionItem,
                                                                    r'''$.patient.has_unread_messages''',
                                                                  ),
                                                                  shape: badges
                                                                      .BadgeShape
                                                                      .circle,
                                                                  badgeColor:
                                                                      FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                  elevation:
                                                                      4.0,
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          8.0,
                                                                          8.0,
                                                                          8.0,
                                                                          8.0),
                                                                  position: badges
                                                                          .BadgePosition
                                                                      .topEnd(),
                                                                  animationType:
                                                                      badges
                                                                          .BadgeAnimationType
                                                                          .scale,
                                                                  toAnimate:
                                                                      true,
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Expanded(
                                                                        child:
                                                                            FFButtonWidget(
                                                                          onPressed:
                                                                              () async {
                                                                            _model.isPatientMatched14 =
                                                                                await action_blocks.checkPatientAccess(
                                                                              context,
                                                                              patientId: getJsonField(
                                                                                programmeSessionItem,
                                                                                r'''$.patient.id''',
                                                                              ),
                                                                              jwt: FFAppState().accessToken,
                                                                            );
                                                                            if (_model.isPatientMatched14!) {
                                                                              _model.scheduleChatCall = await MainGroup.markPatientChatReadCall.call(
                                                                                patientId: getJsonField(
                                                                                  programmeSessionItem,
                                                                                  r'''$.patient.id''',
                                                                                ),
                                                                                jwt: FFAppState().accessToken,
                                                                              );

                                                                              if ((_model.scheduleChatCall?.succeeded ?? true)) {
                                                                                context.pushNamed(
                                                                                  PatientChatPageWidget.routeName,
                                                                                  queryParameters: {
                                                                                    'patientId': serializeParam(
                                                                                      getJsonField(
                                                                                        programmeSessionItem,
                                                                                        r'''$.patient_id''',
                                                                                      ),
                                                                                      ParamType.int,
                                                                                    ),
                                                                                    'name': serializeParam(
                                                                                      getJsonField(
                                                                                        programmeSessionItem,
                                                                                        r'''$.patient.first_name''',
                                                                                      ).toString(),
                                                                                      ParamType.String,
                                                                                    ),
                                                                                    'surname': serializeParam(
                                                                                      getJsonField(
                                                                                        programmeSessionItem,
                                                                                        r'''$.patient.last_name''',
                                                                                      ).toString(),
                                                                                      ParamType.String,
                                                                                    ),
                                                                                  }.withoutNulls,
                                                                                );

                                                                                safeSetState(() => _model.programmeSessionsListPagingController?.refresh());
                                                                              } else {
                                                                                ScaffoldMessenger.of(context).showSnackBar(
                                                                                  SnackBar(
                                                                                    content: Text(
                                                                                      getJsonField(
                                                                                        (_model.scheduleChatCall?.jsonBody ?? ''),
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
                                                                              }
                                                                            }

                                                                            safeSetState(() {});
                                                                          },
                                                                          text:
                                                                              FFLocalizations.of(context).getText(
                                                                            's96jyygw' /* Συνομιλήστε με τον ασθενή */,
                                                                          ),
                                                                          icon:
                                                                              Icon(
                                                                            Icons.arrow_forward,
                                                                            size:
                                                                                15.0,
                                                                          ),
                                                                          options:
                                                                              FFButtonOptions(
                                                                            height:
                                                                                40.0,
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                16.0,
                                                                                0.0,
                                                                                16.0,
                                                                                0.0),
                                                                            iconAlignment:
                                                                                IconAlignment.end,
                                                                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                                0.0,
                                                                                0.0,
                                                                                0.0,
                                                                                0.0),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryBackground,
                                                                            textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                  font: GoogleFonts.interTight(
                                                                                    fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                  ),
                                                                                  color: FlutterFlowTheme.of(context).primaryText,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                ),
                                                                            elevation:
                                                                                0.0,
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: Color(0xFFDCE5E3),
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ]
                                                                .addToStart(
                                                                    SizedBox(
                                                                        width:
                                                                            20.0))
                                                                .addToEnd(SizedBox(
                                                                    width:
                                                                        20.0)),
                                                          ),
                                                        ),
                                                        if (functions
                                                                .jsonToString(
                                                                    getJsonField(
                                                              programmeSessionItem,
                                                              r'''$.status''',
                                                            )) ==
                                                            'booked')
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                (FFMainAxisAlignment
                                                                        .spaceBetween)
                                                                    .flutterValue,
                                                            children: [
                                                              Expanded(
                                                                child: Builder(
                                                                  builder:
                                                                      (context) =>
                                                                          FFButtonWidget(
                                                                    onPressed:
                                                                        () async {
                                                                      _model.isPatientMatched15 =
                                                                          await action_blocks
                                                                              .checkPatientAccess(
                                                                        context,
                                                                        patientId:
                                                                            getJsonField(
                                                                          programmeSessionItem,
                                                                          r'''$.patient.id''',
                                                                        ),
                                                                        jwt: FFAppState()
                                                                            .accessToken,
                                                                      );
                                                                      if (_model
                                                                          .isPatientMatched15!) {
                                                                        await showDialog(
                                                                          context:
                                                                              context,
                                                                          builder:
                                                                              (dialogContext) {
                                                                            return Dialog(
                                                                              elevation: 0,
                                                                              insetPadding: EdgeInsets.zero,
                                                                              backgroundColor: Colors.transparent,
                                                                              alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                              child: GestureDetector(
                                                                                onTap: () {
                                                                                  FocusScope.of(dialogContext).unfocus();
                                                                                  FocusManager.instance.primaryFocus?.unfocus();
                                                                                },
                                                                                child: CancelTherapistSessionDialogueWidget(
                                                                                  sessionDate: dateTimeFormat(
                                                                                    "EEEE d MMMM y",
                                                                                    functions.stringToDate(getJsonField(
                                                                                      programmeSessionItem,
                                                                                      r'''$.scheduled_date''',
                                                                                    ).toString()),
                                                                                    locale: FFLocalizations.of(context).languageCode,
                                                                                  ),
                                                                                  sessionTime: functions.sessionStartTimeLabel(getJsonField(
                                                                                    programmeSessionItem,
                                                                                    r'''$.starts_at''',
                                                                                  ).toString()),
                                                                                  onConfirmCancellation: () async {
                                                                                    _model.cancelTherapistSessionResponse = await ScheduleGroup.cancelTherapistSessionCall.call(
                                                                                      sessionId: getJsonField(
                                                                                        programmeSessionItem,
                                                                                        r'''$.id''',
                                                                                      ).toString(),
                                                                                      expectedRevision: getJsonField(
                                                                                        programmeSessionItem,
                                                                                        r'''$.revision''',
                                                                                      ).toString(),
                                                                                      idempotencyKey: functions.newSaveKey(),
                                                                                      jwt: FFAppState().accessToken,
                                                                                    );

                                                                                    if ((_model.cancelTherapistSessionResponse?.succeeded ?? true)) {
                                                                                      safeSetState(() => _model.programmeSessionsListPagingController?.refresh());
                                                                                      await _model.waitForOnePageForProgrammeSessionsList();
                                                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                                                        SnackBar(
                                                                                          content: Text(
                                                                                            ScheduleGroup.cancelTherapistSessionCall
                                                                                                .successMessage(
                                                                                                  (_model.cancelTherapistSessionResponse?.jsonBody ?? ''),
                                                                                                )
                                                                                                .toString(),
                                                                                            style: TextStyle(
                                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                                            ),
                                                                                          ),
                                                                                          duration: Duration(milliseconds: 4000),
                                                                                          backgroundColor: FlutterFlowTheme.of(context).secondary,
                                                                                        ),
                                                                                      );
                                                                                    } else {
                                                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                                                        SnackBar(
                                                                                          content: Text(
                                                                                            ScheduleGroup.cancelTherapistSessionCall
                                                                                                .errorMessage(
                                                                                                  (_model.cancelTherapistSessionResponse?.jsonBody ?? ''),
                                                                                                )
                                                                                                .toString(),
                                                                                            style: TextStyle(
                                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                            ),
                                                                                          ),
                                                                                          duration: Duration(milliseconds: 4000),
                                                                                          backgroundColor: FlutterFlowTheme.of(context).error,
                                                                                        ),
                                                                                      );
                                                                                    }
                                                                                  },
                                                                                ),
                                                                              ),
                                                                            );
                                                                          },
                                                                        );
                                                                      }

                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                    text: FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'avhm1pfo' /* Ακύρωση */,
                                                                    ),
                                                                    icon: Icon(
                                                                      Icons
                                                                          .cancel_outlined,
                                                                      size:
                                                                          20.0,
                                                                    ),
                                                                    options:
                                                                        FFButtonOptions(
                                                                      width:
                                                                          150.0,
                                                                      height:
                                                                          40.0,
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          16.0,
                                                                          0.0),
                                                                      iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                      textStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.interTight(
                                                                              fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                          ),
                                                                      elevation:
                                                                          0.0,
                                                                      borderSide:
                                                                          BorderSide(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .error,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8.0),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Expanded(
                                                                child: Builder(
                                                                  builder:
                                                                      (context) =>
                                                                          FFButtonWidget(
                                                                    onPressed:
                                                                        () async {
                                                                      _model.isPatientMatched16 =
                                                                          await action_blocks
                                                                              .checkPatientAccess(
                                                                        context,
                                                                        patientId:
                                                                            getJsonField(
                                                                          programmeSessionItem,
                                                                          r'''$.patient.id''',
                                                                        ),
                                                                        jwt: FFAppState()
                                                                            .accessToken,
                                                                      );
                                                                      if (_model
                                                                          .isPatientMatched16!) {
                                                                        if (getJsonField(
                                                                          programmeSessionItem,
                                                                          r'''$.allowed_actions.therapist_propose''',
                                                                        )) {
                                                                          await showDialog(
                                                                            context:
                                                                                context,
                                                                            builder:
                                                                                (dialogContext) {
                                                                              return Dialog(
                                                                                elevation: 0,
                                                                                insetPadding: EdgeInsets.zero,
                                                                                backgroundColor: Colors.transparent,
                                                                                alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                                child: GestureDetector(
                                                                                  onTap: () {
                                                                                    FocusScope.of(dialogContext).unfocus();
                                                                                    FocusManager.instance.primaryFocus?.unfocus();
                                                                                  },
                                                                                  child: ProposeRescheduleDialogueWidget(
                                                                                    sessionId: getJsonField(
                                                                                      programmeSessionItem,
                                                                                      r'''$.id''',
                                                                                    ).toString(),
                                                                                    sessionRevision: getJsonField(
                                                                                      programmeSessionItem,
                                                                                      r'''$.revision''',
                                                                                    ),
                                                                                    originalSessionStart: functions.parseSessionDate(getJsonField(
                                                                                      programmeSessionItem,
                                                                                      r'''$.starts_at''',
                                                                                    ).toString())!,
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            },
                                                                          );

                                                                          safeSetState(() => _model
                                                                              .programmeSessionsListPagingController
                                                                              ?.refresh());
                                                                          await _model
                                                                              .waitForOnePageForProgrammeSessionsList();
                                                                        }
                                                                      }

                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                    text: FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'k3pxssnu' /* Αλλαγή */,
                                                                    ),
                                                                    icon: Icon(
                                                                      Icons
                                                                          .restore,
                                                                      size:
                                                                          20.0,
                                                                    ),
                                                                    options:
                                                                        FFButtonOptions(
                                                                      width:
                                                                          150.0,
                                                                      height:
                                                                          40.0,
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          16.0,
                                                                          0.0),
                                                                      iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                      textStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.interTight(
                                                                              fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                Color(0xFF33A398),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                          ),
                                                                      elevation:
                                                                          0.0,
                                                                      borderSide:
                                                                          BorderSide(
                                                                        color: Color(
                                                                            0xFF33A398),
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8.0),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ]
                                                                .divide(SizedBox(
                                                                    width:
                                                                        20.0))
                                                                .addToStart(
                                                                    SizedBox(
                                                                        width:
                                                                            20.0))
                                                                .addToEnd(SizedBox(
                                                                    width:
                                                                        20.0)),
                                                          ),
                                                        if (getJsonField(
                                                              programmeSessionItem,
                                                              r'''$.pending_proposal_id''',
                                                            ) !=
                                                            null)
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Expanded(
                                                                child: Builder(
                                                                  builder:
                                                                      (context) =>
                                                                          FFButtonWidget(
                                                                    onPressed:
                                                                        () async {
                                                                      _model.isPatientMatched17 =
                                                                          await action_blocks
                                                                              .checkPatientAccess(
                                                                        context,
                                                                        patientId:
                                                                            getJsonField(
                                                                          programmeSessionItem,
                                                                          r'''$.patient.id''',
                                                                        ),
                                                                        jwt: FFAppState()
                                                                            .accessToken,
                                                                      );
                                                                      if (_model
                                                                          .isPatientMatched17!) {
                                                                        await showDialog(
                                                                          context:
                                                                              context,
                                                                          builder:
                                                                              (dialogContext) {
                                                                            return Dialog(
                                                                              elevation: 0,
                                                                              insetPadding: EdgeInsets.zero,
                                                                              backgroundColor: Colors.transparent,
                                                                              alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                              child: GestureDetector(
                                                                                onTap: () {
                                                                                  FocusScope.of(dialogContext).unfocus();
                                                                                  FocusManager.instance.primaryFocus?.unfocus();
                                                                                },
                                                                                child: WithdrawRescheduleDialogueWidget(
                                                                                  sessionDate: getJsonField(
                                                                                    programmeSessionItem,
                                                                                    r'''$.scheduled_date''',
                                                                                  ).toString(),
                                                                                  sessionTime: getJsonField(
                                                                                    programmeSessionItem,
                                                                                    r'''$.starts_at''',
                                                                                  ).toString(),
                                                                                  onConfirmWithdraw: () async {
                                                                                    _model.apiResultwaq = await ScheduleGroup.withdrawTherapistRescheduleProposalCall.call(
                                                                                      proposalId: getJsonField(
                                                                                        programmeSessionItem,
                                                                                        r'''$.pending_proposal_id''',
                                                                                      ).toString(),
                                                                                      idempotencyKey: functions.newSaveKey(),
                                                                                      expectedRevision: getJsonField(
                                                                                        programmeSessionItem,
                                                                                        r'''$.revision''',
                                                                                      ),
                                                                                      jwt: FFAppState().accessToken,
                                                                                    );

                                                                                    if ((_model.apiResultwaq?.succeeded ?? true)) {
                                                                                      safeSetState(() => _model.programmeSessionsListPagingController?.refresh());
                                                                                      await _model.waitForOnePageForProgrammeSessionsList();
                                                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                                                        SnackBar(
                                                                                          content: Text(
                                                                                            'Η πρόταση αλλαγής ανακλήθηκε. Η αρχική συνεδρία παραμένει σε ισχύ.',
                                                                                            style: TextStyle(
                                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                                            ),
                                                                                          ),
                                                                                          duration: Duration(milliseconds: 4000),
                                                                                          backgroundColor: FlutterFlowTheme.of(context).success,
                                                                                        ),
                                                                                      );
                                                                                      Navigator.pop(context);
                                                                                    } else {
                                                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                                                        SnackBar(
                                                                                          content: Text(
                                                                                            ScheduleGroup.withdrawTherapistRescheduleProposalCall
                                                                                                .errorMessage(
                                                                                                  (_model.apiResultwaq?.jsonBody ?? ''),
                                                                                                )
                                                                                                .toString(),
                                                                                            style: TextStyle(
                                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                            ),
                                                                                          ),
                                                                                          duration: Duration(milliseconds: 4000),
                                                                                          backgroundColor: FlutterFlowTheme.of(context).error,
                                                                                        ),
                                                                                      );
                                                                                    }
                                                                                  },
                                                                                ),
                                                                              ),
                                                                            );
                                                                          },
                                                                        );
                                                                      }

                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                    text: FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'xvcxul0x' /* Ανάκληση αλλαγής */,
                                                                    ),
                                                                    options:
                                                                        FFButtonOptions(
                                                                      height:
                                                                          40.0,
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          16.0,
                                                                          0.0),
                                                                      iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                      textStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.interTight(
                                                                              fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                Color(0xFF7C3AED),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                          ),
                                                                      elevation:
                                                                          0.0,
                                                                      borderSide:
                                                                          BorderSide(
                                                                        color: Color(
                                                                            0xFF7C3AED),
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8.0),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ]
                                                                .addToStart(
                                                                    SizedBox(
                                                                        width:
                                                                            20.0))
                                                                .addToEnd(SizedBox(
                                                                    width:
                                                                        20.0)),
                                                          ),
                                                      ]
                                                          .divide(SizedBox(
                                                              height: 20.0))
                                                          .addToStart(SizedBox(
                                                              height: 20.0))
                                                          .addToEnd(SizedBox(
                                                              height: 20.0)),
                                                    ),
                                                  ),
                                                ),
                                              ]
                                                  .addToStart(
                                                      SizedBox(width: 20.0))
                                                  .addToEnd(
                                                      SizedBox(width: 20.0)),
                                            ),
                                          ].divide(SizedBox(height: 10.0)),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(height: 20.0)),
                            ),
                          ),
                        ),
                      ].addToStart(SizedBox(height: 20.0)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

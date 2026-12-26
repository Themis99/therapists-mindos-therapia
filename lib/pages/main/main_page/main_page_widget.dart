import '/auth/custom_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/top_bar_widget.dart';
import '/drawer/therapists_drawer/therapists_drawer_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/main/no_new_matches/no_new_matches_widget.dart';
import '/schedule_pages/components/cancel_therapist_session_dialogue/cancel_therapist_session_dialogue_widget.dart';
import '/schedule_pages/components/no_booked_sessions/no_booked_sessions_widget.dart';
import '/schedule_pages/components/propose_reschedule_dialogue/propose_reschedule_dialogue_widget.dart';
import '/schedule_pages/components/video_call_dialog/video_call_dialog_widget.dart';
import '/schedule_pages/components/withdraw_reschedule_dialogue/withdraw_reschedule_dialogue_widget.dart';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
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
import 'main_page_model.dart';
export 'main_page_model.dart';

class MainPageWidget extends StatefulWidget {
  const MainPageWidget({super.key});

  static String routeName = 'mainPage';
  static String routePath = '/mainPage';

  @override
  State<MainPageWidget> createState() => _MainPageWidgetState();
}

class _MainPageWidgetState extends State<MainPageWidget> {
  late MainPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MainPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      Function() _navigate = () {};
      _model.apiResultqm8 =
          await TherapistProfileAndBioGroup.getProfileCall.call(
        jwt: FFAppState().accessToken,
        languageCode: FFAppState().languageSelected,
      );

      if ((_model.apiResultqm8?.succeeded ?? true)) {
        await actions.callRealtime(
          context,
          'start',
          'wss://therapyplatform.onrender.com/ws/calls/patient/',
          FFAppState().accessToken,
          (eventType) async {
            Function() _navigate = () {};
            if (eventType == 'refresh') {
              safeSetState(() => _model.apiRequestCompleter1 = null);
              await _model.waitForApiRequestCompleted1();
              if (_model.isCallDialogOpen &&
                  (_model.activeCallSessionId != null &&
                      _model.activeCallSessionId != '')) {
                _model.apiResultuof =
                    await ScheduleGroup.getTherapistSessionDetailCall.call(
                  sessionId: _model.activeCallSessionId,
                  jwt: FFAppState().accessToken,
                  languageCode: FFAppState().languageSelected,
                );

                if (!(_model.apiResultuof?.succeeded ?? true) ||
                    (functions.jsonToString(getJsonField(
                          (_model.apiResultuof?.jsonBody ?? ''),
                          r'''$.data.status''',
                        )) !=
                        'booked')) {
                  _model.isCallDialogOpen = false;
                  _model.activeCallSessionId = null;
                  Navigator.pop(context);
                  if ((_model.apiResultuof?.succeeded ?? true)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          getJsonField(
                            (_model.apiResultuof?.jsonBody ?? ''),
                            r'''$.data.cancellation_message''',
                          ).toString(),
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
                          getJsonField(
                            (_model.apiResultuof?.jsonBody ?? ''),
                            r'''$.error''',
                          ).toString(),
                          style: TextStyle(
                            color: FlutterFlowTheme.of(context).primaryText,
                          ),
                        ),
                        duration: Duration(milliseconds: 4000),
                        backgroundColor: FlutterFlowTheme.of(context).secondary,
                      ),
                    );
                  }
                }
              }
            } else {
              if (eventType == 'auth_required') {
                if (_model.isCallDialogOpen) {
                  _model.isCallDialogOpen = false;
                  _model.activeCallSessionId = null;
                  safeSetState(() {});
                  Navigator.pop(context);
                }
                FFAppState().accessToken = '';
                FFAppState().refreshToken = '';
                FFAppState().userInfoTherapist = UserInfoStruct();
                safeSetState(() {});
                GoRouter.of(context).prepareAuthEvent();
                await authManager.signOut();
                GoRouter.of(context).clearRedirectLocation();

                _navigate = () =>
                    context.goNamedAuth(LoginWidget.routeName, context.mounted);
              }
            }

            _navigate();
          },
        );
      } else {
        if (FFAppState().accessToken == '') {
          FFAppState().accessToken = '';
          FFAppState().refreshToken = '';
          FFAppState().userInfoTherapist = UserInfoStruct();
          FFAppState().therapistImage = '';
          safeSetState(() {});
          GoRouter.of(context).prepareAuthEvent();
          await authManager.signOut();
          GoRouter.of(context).clearRedirectLocation();

          _navigate =
              () => context.goNamedAuth(LoginWidget.routeName, context.mounted);
        }
      }

      _navigate();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    // On page dispose action.
    () async {
      await actions.callRealtime(
        context,
        'stop',
        '',
        '',
        (eventType) async {},
      );
    }();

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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        drawer: Container(
          width: 300.0,
          child: Drawer(
            elevation: 16.0,
            child: wrapWithModel(
              model: _model.therapistsDrawerModel1,
              updateCallback: () => safeSetState(() {}),
              child: TherapistsDrawerWidget(
                activeIndex: 0,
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
                              activeIndex: 0,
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
                                    Expanded(
                                      child: Builder(builder: (context) {
                                        final selectionRegistrar =
                                            SelectionContainer.maybeOf(context);
                                        final richText = RichText(
                                          textScaler:
                                              MediaQuery.of(context).textScaler,
                                          selectionRegistrar:
                                              selectionRegistrar,
                                          selectionColor:
                                              DefaultSelectionStyle.of(context)
                                                      .selectionColor ??
                                                  DefaultSelectionStyle
                                                      .defaultColor,
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'hlhxglvn' /* Καλώς ήρθες,  */,
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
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
                                                          fontSize: 24.0,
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
                                              TextSpan(
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'zzjk8rzg' /*   */,
                                                ),
                                                style: TextStyle(),
                                              ),
                                              TextSpan(
                                                text: FFAppState()
                                                    .userInfoTherapist
                                                    .therapistName,
                                                style: TextStyle(),
                                              ),
                                              TextSpan(
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'slxuyl79' /*   */,
                                                ),
                                                style: TextStyle(),
                                              ),
                                              TextSpan(
                                                text: FFAppState()
                                                    .userInfoTherapist
                                                    .therapistLastName,
                                                style: TextStyle(),
                                              )
                                            ],
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  fontSize: 22.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        );
                                        if (selectionRegistrar == null) {
                                          return richText;
                                        }
                                        return MouseRegion(
                                          cursor:
                                              DefaultSelectionStyle.of(context)
                                                      .mouseCursor ??
                                                  SystemMouseCursors.text,
                                          child: richText,
                                        );
                                      }),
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
                                          '196lgu0w' /* Επισκόπηση της ημέρας σας. */,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF67777E),
                                              fontSize: 18.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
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
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Icon(
                                      Icons.notifications_none,
                                      color: Color(0xFF33A398),
                                      size: 28.0,
                                    ),
                                    Expanded(
                                      child: Text(
                                        FFLocalizations.of(context).getText(
                                          '0loqc746' /* Ειδοποιήσεις */,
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
                                              fontSize: 20.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ]
                                      .divide(SizedBox(width: 10.0))
                                      .addToStart(SizedBox(width: 20.0))
                                      .addToEnd(SizedBox(width: 20.0)),
                                ),
                                FutureBuilder<ApiCallResponse>(
                                  future: ScheduleGroup
                                      .getTherapistNewMatchesCall
                                      .call(
                                    offset: 0,
                                    limit: 1,
                                    jwt: FFAppState().accessToken,
                                    languageCode: FFAppState().languageSelected,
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
                                    final rowGetTherapistNewMatchesResponse =
                                        snapshot.data!;

                                    return Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Expanded(
                                          child: Container(
                                            width: 1000.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(12.0),
                                              border: Border.all(
                                                color: Color(0xFFDCE5E3),
                                                width: 1.5,
                                              ),
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Container(
                                                      width: 45.0,
                                                      height: 45.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0x2733A398),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12.0),
                                                        border: Border.all(
                                                          color:
                                                              Color(0xFF33A398),
                                                        ),
                                                      ),
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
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
                                                                (FFMainAxisAlignment
                                                                        .center)
                                                                    .flutterValue,
                                                            children: [
                                                              Icon(
                                                                Icons
                                                                    .person_add,
                                                                color: Color(
                                                                    0xFF33A398),
                                                                size: 24.0,
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Expanded(
                                                            child: Builder(
                                                                builder:
                                                                    (context) {
                                                              final selectionRegistrar =
                                                                  SelectionContainer
                                                                      .maybeOf(
                                                                          context);
                                                              final richText =
                                                                  RichText(
                                                                textScaler: MediaQuery.of(
                                                                        context)
                                                                    .textScaler,
                                                                selectionRegistrar:
                                                                    selectionRegistrar,
                                                                selectionColor: DefaultSelectionStyle.of(
                                                                            context)
                                                                        .selectionColor ??
                                                                    DefaultSelectionStyle
                                                                        .defaultColor,
                                                                text: TextSpan(
                                                                  children: [
                                                                    TextSpan(
                                                                      text:
                                                                          getJsonField(
                                                                        rowGetTherapistNewMatchesResponse
                                                                            .jsonBody,
                                                                        r'''$.meta.total_count''',
                                                                      ).toString(),
                                                                      style:
                                                                          TextStyle(),
                                                                    ),
                                                                    TextSpan(
                                                                      text: FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'efb2pgv0' /*    */,
                                                                      ),
                                                                      style:
                                                                          TextStyle(),
                                                                    ),
                                                                    TextSpan(
                                                                      text: FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'vl13p31p' /* νέοι ασθενείς αντιστοιχίστηκαν... */,
                                                                      ),
                                                                      style:
                                                                          TextStyle(),
                                                                    )
                                                                  ],
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            16.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              );
                                                              if (selectionRegistrar ==
                                                                  null) {
                                                                return richText;
                                                              }
                                                              return MouseRegion(
                                                                cursor: DefaultSelectionStyle.of(
                                                                            context)
                                                                        .mouseCursor ??
                                                                    SystemMouseCursors
                                                                        .text,
                                                                child: richText,
                                                              );
                                                            }),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ]
                                                      .divide(
                                                          SizedBox(width: 20.0))
                                                      .addToStart(
                                                          SizedBox(width: 20.0))
                                                      .addToEnd(SizedBox(
                                                          width: 20.0)),
                                                ),
                                              ]
                                                  .addToStart(
                                                      SizedBox(height: 20.0))
                                                  .addToEnd(
                                                      SizedBox(height: 20.0)),
                                            ),
                                          ),
                                        ),
                                      ]
                                          .addToStart(SizedBox(width: 20.0))
                                          .addToEnd(SizedBox(width: 20.0)),
                                    );
                                  },
                                ),
                                FutureBuilder<ApiCallResponse>(
                                  future: (_model.apiRequestCompleter1 ??=
                                          Completer<ApiCallResponse>()
                                            ..complete(ScheduleGroup
                                                .getTherapistSessionsCall
                                                .call(
                                              bucket: 'upcoming',
                                              offset: 0,
                                              limit: 6,
                                              jwt: FFAppState().accessToken,
                                              includeRecentCancellations: true,
                                              languageCode:
                                                  FFAppState().languageSelected,
                                            )))
                                      .future,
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
                                    final patientsColumGetTherapistSessionsResponse =
                                        snapshot.data!;

                                    return Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Icon(
                                              Icons.video_call_outlined,
                                              color: Color(0xFF33A398),
                                              size: 28.0,
                                            ),
                                            Expanded(
                                              child: Text(
                                                FFLocalizations.of(context)
                                                    .getText(
                                                  'l4lun5ar' /* Προγραμματισμένη συνεδρία */,
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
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
                                                          fontSize: 22.0,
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
                                              .divide(SizedBox(width: 10.0))
                                              .addToStart(SizedBox(width: 20.0))
                                              .addToEnd(SizedBox(width: 20.0)),
                                        ),
                                        if (getJsonField(
                                              patientsColumGetTherapistSessionsResponse
                                                  .jsonBody,
                                              r'''$.data[0]''',
                                            ) !=
                                            null)
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Flexible(
                                                child: Container(
                                                  width: 1500.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                    border: Border.all(
                                                      color: Color(0xFFDCE5E3),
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
                                                    textBaseline:
                                                        TextBaseline.alphabetic,
                                                    children: [
                                                      if (getJsonField(
                                                            patientsColumGetTherapistSessionsResponse
                                                                .jsonBody,
                                                            r'''$.data[0].is_rescheduled''',
                                                          ) ||
                                                          (getJsonField(
                                                                patientsColumGetTherapistSessionsResponse
                                                                    .jsonBody,
                                                                r'''$.data[0].pending_proposal_id''',
                                                              ) !=
                                                              null) ||
                                                          getJsonField(
                                                            patientsColumGetTherapistSessionsResponse
                                                                .jsonBody,
                                                            r'''$.data[0].cancellation_notice_visible''',
                                                          ))
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Expanded(
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: functions.jsonToString(
                                                                              getJsonField(
                                                                            patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                            r'''$.data[0].status''',
                                                                          )) ==
                                                                          'cancelled'
                                                                      ? Color(
                                                                          0x25FF5963)
                                                                      : Color(
                                                                          0x27E29236),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              12.0),
                                                                  border: Border
                                                                      .all(
                                                                    color: functions.jsonToString(
                                                                                getJsonField(
                                                                              patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                              r'''$.data[0].status''',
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
                                                                          MainAxisSize
                                                                              .max,
                                                                      children:
                                                                          [
                                                                        FaIcon(
                                                                          FaIconData(const IconData(
                                                                              /* exclamationTriangle */ 0xf071,
                                                                              fontFamily: 'FontAwesomeSolid',
                                                                              fontPackage: 'font_awesome_flutter')),
                                                                          color: functions.jsonToString(getJsonField(
                                                                                    patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                    r'''$.data[0].status''',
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
                                                                              if (getJsonField(
                                                                                    patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                    r'''$.data[0].pending_proposal_id''',
                                                                                  ) !=
                                                                                  null) {
                                                                                return 'Έχει προταθεί αλλαγή της συνεδρίας για . Αναμένεται αποδοχή από τον θεραπευόμενο.${dateTimeFormat(
                                                                                  "dd/MM/yyyy, HH:mm",
                                                                                  functions.parseSessionDate(getJsonField(
                                                                                    patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                    r'''$.data[0].pending_proposal_target_start''',
                                                                                  ).toString()),
                                                                                  locale: FFLocalizations.of(context).languageCode,
                                                                                )}';
                                                                              } else if (functions.jsonToString(getJsonField(
                                                                                    patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                    r'''$.data[0].status''',
                                                                                  )) ==
                                                                                  'cancelled') {
                                                                                return getJsonField(
                                                                                  patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                  r'''$.data[0].cancellation_message''',
                                                                                ).toString();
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
                                                                      ].divide(SizedBox(width: 20.0)).addToStart(SizedBox(width: 10.0)).addToEnd(
                                                                              SizedBox(width: 10.0)),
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
                                                                  width: 20.0)),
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
                                                              border:
                                                                  Border.all(
                                                                color: Color(
                                                                    0xFF33A398),
                                                                width: 1.5,
                                                              ),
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
                                                                      (FFMainAxisAlignment
                                                                              .center)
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
                                                                      child: Builder(
                                                                          builder:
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
                                                                                  patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                  r'''$.data[0].patient.first_name''',
                                                                                ).toString(),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.roboto(
                                                                                        fontWeight: FontWeight.w600,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      fontSize: 16.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                              TextSpan(
                                                                                text: FFLocalizations.of(context).getText(
                                                                                  'ckw46mwt' /*   */,
                                                                                ),
                                                                                style: TextStyle(),
                                                                              ),
                                                                              TextSpan(
                                                                                text: getJsonField(
                                                                                  patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                  r'''$.data[0].patient.last_name''',
                                                                                ).toString(),
                                                                                style: TextStyle(),
                                                                              )
                                                                            ],
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.roboto(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  fontSize: 16.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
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
                                                                      (FFCrossAxisAlignment
                                                                              .start)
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
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        valueOrDefault<
                                                                            String>(
                                                                          dateTimeFormat(
                                                                            "EEEE d MMMM y",
                                                                            functions.stringToDate(getJsonField(
                                                                              patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                              r'''$.data[0].scheduled_date''',
                                                                            ).toString()),
                                                                            locale:
                                                                                FFLocalizations.of(context).languageCode,
                                                                          ),
                                                                          'Date',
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
                                                                      (FFCrossAxisAlignment
                                                                              .start)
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
                                                                    Flexible(
                                                                      child:
                                                                          Text(
                                                                        functions
                                                                            .sessionStartTimeLabel(getJsonField(
                                                                          patientsColumGetTherapistSessionsResponse
                                                                              .jsonBody,
                                                                          r'''$.data[0].starts_at''',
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
                                                                    ),
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          'v8y7nywq' /*  -  45 λεπτά */,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: Color(0xFF67777E),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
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
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              (FFMainAxisAlignment
                                                                      .start)
                                                                  .flutterValue,
                                                          children: [
                                                            if (getJsonField(
                                                              patientsColumGetTherapistSessionsResponse
                                                                  .jsonBody,
                                                              r'''$.data[0].patient.is_currently_matched''',
                                                            ))
                                                              Expanded(
                                                                child:
                                                                    FFButtonWidget(
                                                                  onPressed:
                                                                      () async {
                                                                    _model.isPatientMatched3 =
                                                                        await action_blocks
                                                                            .checkPatientAccess(
                                                                      context,
                                                                      patientId:
                                                                          getJsonField(
                                                                        patientsColumGetTherapistSessionsResponse
                                                                            .jsonBody,
                                                                        r'''$.data[0].patient.id''',
                                                                      ),
                                                                      jwt: FFAppState()
                                                                          .accessToken,
                                                                    );
                                                                    if (_model
                                                                        .isPatientMatched3!) {
                                                                      context
                                                                          .pushNamed(
                                                                        UniquePatientDataWidget
                                                                            .routeName,
                                                                        queryParameters:
                                                                            {
                                                                          'patientID':
                                                                              serializeParam(
                                                                            getJsonField(
                                                                              patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                              r'''$.data[0].patient_id''',
                                                                            ),
                                                                            ParamType.int,
                                                                          ),
                                                                          'patientName':
                                                                              serializeParam(
                                                                            getJsonField(
                                                                              patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                              r'''$.data[0].patient.first_name''',
                                                                            ).toString(),
                                                                            ParamType.String,
                                                                          ),
                                                                          'patientSurname':
                                                                              serializeParam(
                                                                            getJsonField(
                                                                              patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                              r'''$.data[0].patient.last_name''',
                                                                            ).toString(),
                                                                            ParamType.String,
                                                                          ),
                                                                          'patientEmail':
                                                                              serializeParam(
                                                                            getJsonField(
                                                                              patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                              r'''$.data[0].patient.email''',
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
                                                                    '54yojr20' /* Πληροφορίες ασθενούς */,
                                                                  ),
                                                                  icon: Icon(
                                                                    Icons
                                                                        .person_outline,
                                                                    size: 15.0,
                                                                  ),
                                                                  options:
                                                                      FFButtonOptions(
                                                                    width:
                                                                        500.0,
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
                                                                  width: 20.0)),
                                                        ),
                                                      ),
                                                      if (getJsonField(
                                                        patientsColumGetTherapistSessionsResponse
                                                            .jsonBody,
                                                        r'''$.data[0].patient.is_currently_matched''',
                                                      ))
                                                        Expanded(
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                (FFMainAxisAlignment
                                                                        .start)
                                                                    .flutterValue,
                                                            children: [
                                                              Expanded(
                                                                child: badges
                                                                    .Badge(
                                                                  badgeContent:
                                                                      Text(
                                                                    valueOrDefault<
                                                                        String>(
                                                                      getJsonField(
                                                                        patientsColumGetTherapistSessionsResponse
                                                                            .jsonBody,
                                                                        r'''$.data[0].patient.unread_message_count''',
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
                                                                    patientsColumGetTherapistSessionsResponse
                                                                        .jsonBody,
                                                                    r'''$.data[0].patient.has_unread_messages''',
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
                                                                            _model.isPatientMatched4 =
                                                                                await action_blocks.checkPatientAccess(
                                                                              context,
                                                                              patientId: getJsonField(
                                                                                patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                r'''$.data[0].patient.id''',
                                                                              ),
                                                                              jwt: FFAppState().accessToken,
                                                                            );
                                                                            if (_model.isPatientMatched4!) {
                                                                              _model.markMessageCall = await MainGroup.markPatientChatReadCall.call(
                                                                                patientId: getJsonField(
                                                                                  patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                  r'''$.data[0].patient.id''',
                                                                                ),
                                                                                jwt: FFAppState().accessToken,
                                                                              );

                                                                              if ((_model.markMessageCall?.succeeded ?? true)) {
                                                                                context.pushNamed(
                                                                                  PatientChatPageWidget.routeName,
                                                                                  queryParameters: {
                                                                                    'patientId': serializeParam(
                                                                                      getJsonField(
                                                                                        patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                        r'''$.data[0].patient_id''',
                                                                                      ),
                                                                                      ParamType.int,
                                                                                    ),
                                                                                    'name': serializeParam(
                                                                                      getJsonField(
                                                                                        patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                        r'''$.data[0].patient.first_name''',
                                                                                      ).toString(),
                                                                                      ParamType.String,
                                                                                    ),
                                                                                    'surname': serializeParam(
                                                                                      getJsonField(
                                                                                        patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                        r'''$.data[0].patient.last_name''',
                                                                                      ).toString(),
                                                                                      ParamType.String,
                                                                                    ),
                                                                                  }.withoutNulls,
                                                                                );

                                                                                safeSetState(() => _model.apiRequestCompleter1 = null);
                                                                              } else {
                                                                                ScaffoldMessenger.of(context).showSnackBar(
                                                                                  SnackBar(
                                                                                    content: Text(
                                                                                      getJsonField(
                                                                                        (_model.markMessageCall?.jsonBody ?? ''),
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
                                                                            '6zspyaq6' /* Συνομιλήστε με τον ασθενή */,
                                                                          ),
                                                                          icon:
                                                                              Icon(
                                                                            Icons.arrow_forward,
                                                                            size:
                                                                                15.0,
                                                                          ),
                                                                          options:
                                                                              FFButtonOptions(
                                                                            width:
                                                                                550.0,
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
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          if (getJsonField(
                                                            patientsColumGetTherapistSessionsResponse
                                                                .jsonBody,
                                                            r'''$.data[0].call.can_join''',
                                                          ))
                                                            Expanded(
                                                              child: Builder(
                                                                builder:
                                                                    (context) =>
                                                                        FFButtonWidget(
                                                                  onPressed:
                                                                      () async {
                                                                    _model.apiResultsnh =
                                                                        await ScheduleGroup
                                                                            .getTherapistCallTokenCall
                                                                            .call(
                                                                      sessionId:
                                                                          getJsonField(
                                                                        patientsColumGetTherapistSessionsResponse
                                                                            .jsonBody,
                                                                        r'''$.data[0].id''',
                                                                      ).toString(),
                                                                      jwt: FFAppState()
                                                                          .accessToken,
                                                                      languageCode:
                                                                          FFAppState()
                                                                              .languageSelected,
                                                                    );

                                                                    if ((_model
                                                                            .apiResultsnh
                                                                            ?.succeeded ??
                                                                        true)) {
                                                                      _model.isCallDialogOpen =
                                                                          true;
                                                                      _model.activeCallSessionId =
                                                                          getJsonField(
                                                                        (_model.apiResultsnh?.jsonBody ??
                                                                            ''),
                                                                        r'''$.data.session_id''',
                                                                      ).toString();
                                                                      safeSetState(
                                                                          () {});
                                                                      await showDialog(
                                                                        barrierDismissible:
                                                                            false,
                                                                        context:
                                                                            context,
                                                                        builder:
                                                                            (dialogContext) {
                                                                          return Dialog(
                                                                            elevation:
                                                                                0,
                                                                            insetPadding:
                                                                                EdgeInsets.zero,
                                                                            backgroundColor:
                                                                                Colors.transparent,
                                                                            alignment:
                                                                                AlignmentDirectional(0.0, -1.0).resolve(Directionality.of(context)),
                                                                            child:
                                                                                GestureDetector(
                                                                              onTap: () {
                                                                                FocusScope.of(dialogContext).unfocus();
                                                                                FocusManager.instance.primaryFocus?.unfocus();
                                                                              },
                                                                              child: Container(
                                                                                height: 560.0,
                                                                                width: 700.0,
                                                                                child: VideoCallDialogWidget(
                                                                                  appId: getJsonField(
                                                                                    (_model.apiResultsnh?.jsonBody ?? ''),
                                                                                    r'''$.data.app_id''',
                                                                                  ).toString(),
                                                                                  channelName: getJsonField(
                                                                                    (_model.apiResultsnh?.jsonBody ?? ''),
                                                                                    r'''$.data.channel_name''',
                                                                                  ).toString(),
                                                                                  token: getJsonField(
                                                                                    (_model.apiResultsnh?.jsonBody ?? ''),
                                                                                    r'''$.data.token''',
                                                                                  ).toString(),
                                                                                  uid: getJsonField(
                                                                                    (_model.apiResultsnh?.jsonBody ?? ''),
                                                                                    r'''$.data.uid''',
                                                                                  ),
                                                                                  expiresAt: getJsonField(
                                                                                    (_model.apiResultsnh?.jsonBody ?? ''),
                                                                                    r'''$.data.expires_at''',
                                                                                  ).toString(),
                                                                                  serverNow: getJsonField(
                                                                                    (_model.apiResultsnh?.jsonBody ?? ''),
                                                                                    r'''$.meta.server_now''',
                                                                                  ).toString(),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          );
                                                                        },
                                                                      );

                                                                      _model.isCallDialogOpen =
                                                                          false;
                                                                      _model.activeCallSessionId =
                                                                          null;
                                                                      safeSetState(
                                                                          () {});
                                                                    } else {
                                                                      ScaffoldMessenger.of(
                                                                              context)
                                                                          .showSnackBar(
                                                                        SnackBar(
                                                                          content:
                                                                              Text(
                                                                            getJsonField(
                                                                              (_model.apiResultsnh?.jsonBody ?? ''),
                                                                              r'''$.error''',
                                                                            ).toString(),
                                                                            style:
                                                                                TextStyle(
                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                            ),
                                                                          ),
                                                                          duration:
                                                                              Duration(milliseconds: 4000),
                                                                          backgroundColor:
                                                                              FlutterFlowTheme.of(context).error,
                                                                        ),
                                                                      );
                                                                    }

                                                                    safeSetState(() =>
                                                                        _model.apiRequestCompleter1 =
                                                                            null);
                                                                    await _model
                                                                        .waitForApiRequestCompleted1();

                                                                    safeSetState(
                                                                        () {});
                                                                  },
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'xz0nwli3' /* Είσοδος στη συνεδρία */,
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
                                                                              Color(0xFF33A398),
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
                                                            .addToStart(
                                                                SizedBox(
                                                                    width:
                                                                        20.0))
                                                            .addToEnd(SizedBox(
                                                                width: 20.0)),
                                                      ),
                                                      if (functions
                                                              .jsonToString(
                                                                  getJsonField(
                                                            patientsColumGetTherapistSessionsResponse
                                                                .jsonBody,
                                                            r'''$.data[0].status''',
                                                          )) ==
                                                          'booked')
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              (FFMainAxisAlignment
                                                                      .start)
                                                                  .flutterValue,
                                                          children: [
                                                            Flexible(
                                                              child: Builder(
                                                                builder:
                                                                    (context) =>
                                                                        FFButtonWidget(
                                                                  onPressed:
                                                                      () async {
                                                                    _model.isPatientMatched5 =
                                                                        await action_blocks
                                                                            .checkPatientAccess(
                                                                      context,
                                                                      patientId:
                                                                          getJsonField(
                                                                        patientsColumGetTherapistSessionsResponse
                                                                            .jsonBody,
                                                                        r'''$.data[0].patient.id''',
                                                                      ),
                                                                      jwt: FFAppState()
                                                                          .accessToken,
                                                                    );
                                                                    if (_model
                                                                        .isPatientMatched5!) {
                                                                      await showDialog(
                                                                        context:
                                                                            context,
                                                                        builder:
                                                                            (dialogContext) {
                                                                          return Dialog(
                                                                            elevation:
                                                                                0,
                                                                            insetPadding:
                                                                                EdgeInsets.zero,
                                                                            backgroundColor:
                                                                                Colors.transparent,
                                                                            alignment:
                                                                                AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                            child:
                                                                                GestureDetector(
                                                                              onTap: () {
                                                                                FocusScope.of(dialogContext).unfocus();
                                                                                FocusManager.instance.primaryFocus?.unfocus();
                                                                              },
                                                                              child: CancelTherapistSessionDialogueWidget(
                                                                                sessionDate: dateTimeFormat(
                                                                                  "EEEE d MMMM y",
                                                                                  functions.stringToDate(getJsonField(
                                                                                    patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                    r'''$.data[0].scheduled_date''',
                                                                                  ).toString()),
                                                                                  locale: FFLocalizations.of(context).languageCode,
                                                                                ),
                                                                                sessionTime: functions.sessionStartTimeLabel(getJsonField(
                                                                                  patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                  r'''$.data[0].starts_at''',
                                                                                ).toString()),
                                                                                onConfirmCancellation: () async {
                                                                                  _model.cancelTherapistSessionResponseMainMostRecend = await ScheduleGroup.cancelTherapistSessionCall.call(
                                                                                    sessionId: getJsonField(
                                                                                      patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                      r'''$.data[0].id''',
                                                                                    ).toString(),
                                                                                    expectedRevision: getJsonField(
                                                                                      patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                      r'''$.data[0].revision''',
                                                                                    ).toString(),
                                                                                    idempotencyKey: functions.newSaveKey(),
                                                                                    jwt: FFAppState().accessToken,
                                                                                  );

                                                                                  if ((_model.cancelTherapistSessionResponseMainMostRecend?.succeeded ?? true)) {
                                                                                    safeSetState(() => _model.apiRequestCompleter1 = null);
                                                                                    await _model.waitForApiRequestCompleted1();
                                                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                                                      SnackBar(
                                                                                        content: Text(
                                                                                          ScheduleGroup.cancelTherapistSessionCall
                                                                                              .successMessage(
                                                                                                (_model.cancelTherapistSessionResponseMainMostRecend?.jsonBody ?? ''),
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
                                                                                                (_model.cancelTherapistSessionResponseMainMostRecend?.jsonBody ?? ''),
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

                                                                      safeSetState(() =>
                                                                          _model.apiRequestCompleter1 =
                                                                              null);
                                                                      await _model
                                                                          .waitForApiRequestCompleted1();
                                                                    }

                                                                    safeSetState(
                                                                        () {});
                                                                  },
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'fgxb2qvv' /* Ακύρωση */,
                                                                  ),
                                                                  icon: Icon(
                                                                    Icons
                                                                        .cancel_outlined,
                                                                    size: 20.0,
                                                                  ),
                                                                  options:
                                                                      FFButtonOptions(
                                                                    width:
                                                                        500.0,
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
                                                                              FlutterFlowTheme.of(context).error,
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
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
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
                                                                    _model.isPatientMatched6 =
                                                                        await action_blocks
                                                                            .checkPatientAccess(
                                                                      context,
                                                                      patientId:
                                                                          getJsonField(
                                                                        patientsColumGetTherapistSessionsResponse
                                                                            .jsonBody,
                                                                        r'''$.data[0].patient.id''',
                                                                      ),
                                                                      jwt: FFAppState()
                                                                          .accessToken,
                                                                    );
                                                                    if (_model
                                                                        .isPatientMatched6!) {
                                                                      if (getJsonField(
                                                                        patientsColumGetTherapistSessionsResponse
                                                                            .jsonBody,
                                                                        r'''$.data[0].allowed_actions.therapist_propose''',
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
                                                                                    patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                    r'''$.data[0].id''',
                                                                                  ).toString(),
                                                                                  sessionRevision: getJsonField(
                                                                                    patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                    r'''$.data[0].revision''',
                                                                                  ),
                                                                                  originalSessionStart: functions.parseSessionDate(getJsonField(
                                                                                    patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                    r'''$.data[0].starts_at''',
                                                                                  ).toString())!,
                                                                                ),
                                                                              ),
                                                                            );
                                                                          },
                                                                        );

                                                                        safeSetState(() =>
                                                                            _model.apiRequestCompleter1 =
                                                                                null);
                                                                        await _model
                                                                            .waitForApiRequestCompleted1();
                                                                      }
                                                                    }

                                                                    safeSetState(
                                                                        () {});
                                                                  },
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'e29c5klg' /* Αλλαγή */,
                                                                  ),
                                                                  icon: Icon(
                                                                    Icons
                                                                        .restore,
                                                                    size: 20.0,
                                                                  ),
                                                                  options:
                                                                      FFButtonOptions(
                                                                    width:
                                                                        500.0,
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
                                                                              Color(0xFF33A398),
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
                                                                  width: 20.0))
                                                              .addToStart(
                                                                  SizedBox(
                                                                      width:
                                                                          20.0))
                                                              .addToEnd(SizedBox(
                                                                  width: 20.0)),
                                                        ),
                                                      if (getJsonField(
                                                            patientsColumGetTherapistSessionsResponse
                                                                .jsonBody,
                                                            r'''$.data[0].pending_proposal_id''',
                                                          ) !=
                                                          null)
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Expanded(
                                                              child: Builder(
                                                                builder:
                                                                    (context) =>
                                                                        FFButtonWidget(
                                                                  onPressed:
                                                                      () async {
                                                                    _model.isPatientMatched7 =
                                                                        await action_blocks
                                                                            .checkPatientAccess(
                                                                      context,
                                                                      patientId:
                                                                          getJsonField(
                                                                        patientsColumGetTherapistSessionsResponse
                                                                            .jsonBody,
                                                                        r'''$.data[0].patient.id''',
                                                                      ),
                                                                      jwt: FFAppState()
                                                                          .accessToken,
                                                                    );
                                                                    if (_model
                                                                        .isPatientMatched7!) {
                                                                      await showDialog(
                                                                        context:
                                                                            context,
                                                                        builder:
                                                                            (dialogContext) {
                                                                          return Dialog(
                                                                            elevation:
                                                                                0,
                                                                            insetPadding:
                                                                                EdgeInsets.zero,
                                                                            backgroundColor:
                                                                                Colors.transparent,
                                                                            alignment:
                                                                                AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                            child:
                                                                                GestureDetector(
                                                                              onTap: () {
                                                                                FocusScope.of(dialogContext).unfocus();
                                                                                FocusManager.instance.primaryFocus?.unfocus();
                                                                              },
                                                                              child: WithdrawRescheduleDialogueWidget(
                                                                                sessionDate: getJsonField(
                                                                                  patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                  r'''$.data[0].scheduled_date''',
                                                                                ).toString(),
                                                                                sessionTime: getJsonField(
                                                                                  patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                  r'''$.data[0].starts_at''',
                                                                                ).toString(),
                                                                                onConfirmWithdraw: () async {
                                                                                  _model.apiResultwaqMainUpocoming = await ScheduleGroup.withdrawTherapistRescheduleProposalCall.call(
                                                                                    proposalId: getJsonField(
                                                                                      patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                      r'''$.data[0].pending_proposal_id''',
                                                                                    ).toString(),
                                                                                    idempotencyKey: functions.newSaveKey(),
                                                                                    expectedRevision: getJsonField(
                                                                                      patientsColumGetTherapistSessionsResponse.jsonBody,
                                                                                      r'''$.data[0].revision''',
                                                                                    ),
                                                                                    jwt: FFAppState().accessToken,
                                                                                  );

                                                                                  if ((_model.apiResultwaqMainUpocoming?.succeeded ?? true)) {
                                                                                    safeSetState(() => _model.apiRequestCompleter1 = null);
                                                                                    await _model.waitForApiRequestCompleted1();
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
                                                                                                (_model.apiResultwaqMainUpocoming?.jsonBody ?? ''),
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

                                                                      safeSetState(() =>
                                                                          _model.apiRequestCompleter1 =
                                                                              null);
                                                                      await _model
                                                                          .waitForApiRequestCompleted1();
                                                                    }

                                                                    safeSetState(
                                                                        () {});
                                                                  },
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '1xaafrib' /* Ανάκληση αλλαγής */,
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
                                                                              Color(0xFF7C3AED),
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
                                                                  width: 20.0)),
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
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Icon(
                                              Icons.calendar_today,
                                              color: Color(0xFF33A398),
                                              size: 24.0,
                                            ),
                                            Expanded(
                                              child:
                                                  Builder(builder: (context) {
                                                final selectionRegistrar =
                                                    SelectionContainer.maybeOf(
                                                        context);
                                                final richText = RichText(
                                                  textScaler:
                                                      MediaQuery.of(context)
                                                          .textScaler,
                                                  selectionRegistrar:
                                                      selectionRegistrar,
                                                  selectionColor:
                                                      DefaultSelectionStyle.of(
                                                                  context)
                                                              .selectionColor ??
                                                          DefaultSelectionStyle
                                                              .defaultColor,
                                                  text: TextSpan(
                                                    children: [
                                                      TextSpan(
                                                        text:
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                          'q58q61be' /* Προσεχή Ραντεβού  */,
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
                                                              fontSize: 20.0,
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
                                                      )
                                                    ],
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
                                                          fontSize: 22.0,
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
                                                );
                                                if (selectionRegistrar ==
                                                    null) {
                                                  return richText;
                                                }
                                                return MouseRegion(
                                                  cursor: DefaultSelectionStyle
                                                              .of(context)
                                                          .mouseCursor ??
                                                      SystemMouseCursors.text,
                                                  child: richText,
                                                );
                                              }),
                                            ),
                                          ]
                                              .divide(SizedBox(width: 10.0))
                                              .addToStart(SizedBox(width: 20.0))
                                              .addToEnd(SizedBox(width: 20.0)),
                                        ),
                                        Builder(
                                          builder: (context) {
                                            final upcomingSession = functions
                                                .sessionsAfterNext(ScheduleGroup
                                                    .getTherapistSessionsCall
                                                    .sessions(
                                                  patientsColumGetTherapistSessionsResponse
                                                      .jsonBody,
                                                ))
                                                .toList()
                                                .take(5)
                                                .toList();
                                            if (upcomingSession.isEmpty) {
                                              return NoBookedSessionsWidget();
                                            }

                                            return ListView.separated(
                                              padding: EdgeInsets.zero,
                                              primary: false,
                                              shrinkWrap: true,
                                              scrollDirection: Axis.vertical,
                                              itemCount: upcomingSession.length,
                                              separatorBuilder: (_, __) =>
                                                  SizedBox(height: 20.0),
                                              itemBuilder: (context,
                                                  upcomingSessionIndex) {
                                                final upcomingSessionItem =
                                                    upcomingSession[
                                                        upcomingSessionIndex];
                                                return Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Flexible(
                                                      child: Container(
                                                        width: 1500.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      12.0),
                                                          border: Border.all(
                                                            color: Color(
                                                                0xFFDCE5E3),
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
                                                          textBaseline:
                                                              TextBaseline
                                                                  .alphabetic,
                                                          children: [
                                                            if (getJsonField(
                                                                  upcomingSessionItem,
                                                                  r'''$.is_rescheduled''',
                                                                ) ||
                                                                (getJsonField(
                                                                      upcomingSessionItem,
                                                                      r'''$.pending_proposal_id''',
                                                                    ) !=
                                                                    null) ||
                                                                getJsonField(
                                                                  upcomingSessionItem,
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
                                                                        color: functions.jsonToString(getJsonField(
                                                                                  upcomingSessionItem,
                                                                                  r'''$.status''',
                                                                                )) ==
                                                                                'cancelled'
                                                                            ? Color(0x26FF5963)
                                                                            : Color(0x27E29236),
                                                                        borderRadius:
                                                                            BorderRadius.circular(12.0),
                                                                        border:
                                                                            Border.all(
                                                                          color: functions.jsonToString(getJsonField(
                                                                                    upcomingSessionItem,
                                                                                    r'''$.status''',
                                                                                  )) ==
                                                                                  'cancelled'
                                                                              ? FlutterFlowTheme.of(context).error
                                                                              : Color(0xFFE29236),
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children:
                                                                            [
                                                                          Row(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            children:
                                                                                [
                                                                              FaIcon(
                                                                                FaIconData(const IconData(/* exclamationTriangle */ 0xf071, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter')),
                                                                                color: functions.jsonToString(getJsonField(
                                                                                          upcomingSessionItem,
                                                                                          r'''$.status''',
                                                                                        )) ==
                                                                                        'cancelled'
                                                                                    ? FlutterFlowTheme.of(context).error
                                                                                    : Color(0xFFE29236),
                                                                                size: 24.0,
                                                                              ),
                                                                              Expanded(
                                                                                child: Text(
                                                                                  () {
                                                                                    if (functions.jsonToString(getJsonField(
                                                                                          upcomingSessionItem,
                                                                                          r'''$.status''',
                                                                                        )) ==
                                                                                        'cancelled') {
                                                                                      return getJsonField(
                                                                                        upcomingSessionItem,
                                                                                        r'''$.cancellation_message''',
                                                                                      ).toString();
                                                                                    } else if (getJsonField(
                                                                                          upcomingSessionItem,
                                                                                          r'''$.pending_proposal_id''',
                                                                                        ) !=
                                                                                        null) {
                                                                                      return 'Έχει προταθεί αλλαγή της συνεδρίας για ${functions.parseSessionDate(getJsonField(
                                                                                            upcomingSessionItem,
                                                                                            r'''$.pending_proposal_target_start''',
                                                                                          ).toString())?.toString()}. Αναμένεται αποδοχή από τον θεραπευόμενο.';
                                                                                    } else {
                                                                                      return 'Η συνεδρία έχει επαναπρογραμματιστεί.';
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
                                                                        ].addToStart(SizedBox(height: 10.0)).addToEnd(SizedBox(height: 10.0)),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ]
                                                                    .addToStart(
                                                                        SizedBox(
                                                                            width:
                                                                                20.0))
                                                                    .addToEnd(
                                                                        SizedBox(
                                                                            width:
                                                                                20.0)),
                                                              ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .calendar_month,
                                                                  color: Color(
                                                                      0xFF33A398),
                                                                  size: 24.0,
                                                                ),
                                                                Expanded(
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'j9cstkvv' /* Το επόμενο ραντεβού σας */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              Color(0xFF33A398),
                                                                          fontSize:
                                                                              16.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ]
                                                                  .divide(SizedBox(
                                                                      width:
                                                                          10.0))
                                                                  .addToStart(
                                                                      SizedBox(
                                                                          width:
                                                                              20.0))
                                                                  .addToEnd(
                                                                      SizedBox(
                                                                          width:
                                                                              20.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              crossAxisAlignment:
                                                                  (FFCrossAxisAlignment
                                                                          .start)
                                                                      .flutterValue,
                                                              textBaseline:
                                                                  TextBaseline
                                                                      .alphabetic,
                                                              children: [
                                                                Container(
                                                                  width: 60.0,
                                                                  height: 60.0,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: Color(
                                                                        0x1A33A398),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            12.0),
                                                                    border:
                                                                        Border
                                                                            .all(
                                                                      color: Color(
                                                                          0xFF33A398),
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
                                                                        mainAxisAlignment:
                                                                            (FFMainAxisAlignment.center).flutterValue,
                                                                        children: [
                                                                          Text(
                                                                            valueOrDefault<String>(
                                                                              dateTimeFormat(
                                                                                "MMM",
                                                                                functions.stringToDate(getJsonField(
                                                                                  upcomingSessionItem,
                                                                                  r'''$.scheduled_date''',
                                                                                ).toString()),
                                                                                locale: FFLocalizations.of(context).languageCode,
                                                                              ),
                                                                              'OKT',
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  fontSize: 12.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        mainAxisAlignment:
                                                                            (FFMainAxisAlignment.center).flutterValue,
                                                                        children: [
                                                                          Text(
                                                                            valueOrDefault<String>(
                                                                              dateTimeFormat(
                                                                                "d",
                                                                                functions.stringToDate(getJsonField(
                                                                                  upcomingSessionItem,
                                                                                  r'''$.scheduled_date''',
                                                                                ).toString()),
                                                                                locale: FFLocalizations.of(context).languageCode,
                                                                              ),
                                                                              '26',
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: Color(0xFF33A398),
                                                                                  fontSize: 20.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ]
                                                                        .divide(SizedBox(
                                                                            height:
                                                                                5.0))
                                                                        .addToStart(SizedBox(
                                                                            height:
                                                                                10.0))
                                                                        .addToEnd(SizedBox(
                                                                            height:
                                                                                10.0)),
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
                                                                            MainAxisSize.max,
                                                                        children: [
                                                                          Expanded(
                                                                            child:
                                                                                Text(
                                                                              dateTimeFormat(
                                                                                "EEEE d MMMM y",
                                                                                functions.stringToDate(getJsonField(
                                                                                  upcomingSessionItem,
                                                                                  r'''$.scheduled_date''',
                                                                                ).toString()),
                                                                                locale: FFLocalizations.of(context).languageCode,
                                                                              ),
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
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        crossAxisAlignment:
                                                                            (FFCrossAxisAlignment.start).flutterValue,
                                                                        textBaseline:
                                                                            TextBaseline.alphabetic,
                                                                        children:
                                                                            [
                                                                          FaIcon(
                                                                            FaIconData(const IconData(/* clock */ 0xf017,
                                                                                fontFamily: 'FontAwesomeRegular',
                                                                                fontPackage: 'font_awesome_flutter')),
                                                                            color:
                                                                                Color(0xFF67777E),
                                                                            size:
                                                                                18.0,
                                                                          ),
                                                                          Expanded(
                                                                            child:
                                                                                Builder(builder: (context) {
                                                                              final selectionRegistrar = SelectionContainer.maybeOf(context);
                                                                              final richText = RichText(
                                                                                textScaler: MediaQuery.of(context).textScaler,
                                                                                selectionRegistrar: selectionRegistrar,
                                                                                selectionColor: DefaultSelectionStyle.of(context).selectionColor ?? DefaultSelectionStyle.defaultColor,
                                                                                text: TextSpan(
                                                                                  children: [
                                                                                    TextSpan(
                                                                                      text: functions.sessionStartTimeLabel(getJsonField(
                                                                                        upcomingSessionItem,
                                                                                        r'''$.starts_at''',
                                                                                      ).toString()),
                                                                                      style: TextStyle(),
                                                                                    )
                                                                                  ],
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        font: GoogleFonts.inter(
                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                        color: Color(0xFF67777E),
                                                                                        fontSize: 16.0,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                              );
                                                                              if (selectionRegistrar == null) {
                                                                                return richText;
                                                                              }
                                                                              return MouseRegion(
                                                                                cursor: DefaultSelectionStyle.of(context).mouseCursor ?? SystemMouseCursors.text,
                                                                                child: richText,
                                                                              );
                                                                            }),
                                                                          ),
                                                                        ].divide(SizedBox(width: 10.0)),
                                                                      ),
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        crossAxisAlignment:
                                                                            (FFCrossAxisAlignment.start).flutterValue,
                                                                        textBaseline:
                                                                            TextBaseline.alphabetic,
                                                                        children:
                                                                            [
                                                                          Icon(
                                                                            Icons.hourglass_empty_sharp,
                                                                            color:
                                                                                Color(0xFF33A398),
                                                                            size:
                                                                                18.0,
                                                                          ),
                                                                          Expanded(
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                '3lt1e8ok' /* 45 λεπτά */,
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    color: Color(0xFF33A398),
                                                                                    fontSize: 16.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ].divide(SizedBox(width: 10.0)),
                                                                      ),
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        crossAxisAlignment:
                                                                            (FFCrossAxisAlignment.start).flutterValue,
                                                                        textBaseline:
                                                                            TextBaseline.alphabetic,
                                                                        children:
                                                                            [
                                                                          Icon(
                                                                            Icons.person_outline,
                                                                            color:
                                                                                Color(0xFF747989),
                                                                            size:
                                                                                20.0,
                                                                          ),
                                                                          Expanded(
                                                                            child:
                                                                                Builder(builder: (context) {
                                                                              final selectionRegistrar = SelectionContainer.maybeOf(context);
                                                                              final richText = RichText(
                                                                                textScaler: MediaQuery.of(context).textScaler,
                                                                                selectionRegistrar: selectionRegistrar,
                                                                                selectionColor: DefaultSelectionStyle.of(context).selectionColor ?? DefaultSelectionStyle.defaultColor,
                                                                                text: TextSpan(
                                                                                  children: [
                                                                                    TextSpan(
                                                                                      text: getJsonField(
                                                                                        upcomingSessionItem,
                                                                                        r'''$.patient.first_name''',
                                                                                      ).toString(),
                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                            font: GoogleFonts.inter(
                                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                            ),
                                                                                            color: Color(0xFF67777E),
                                                                                            fontSize: 16.0,
                                                                                            letterSpacing: 0.0,
                                                                                            fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                    ),
                                                                                    TextSpan(
                                                                                      text: FFLocalizations.of(context).getText(
                                                                                        'ac5hld9j' /*   */,
                                                                                      ),
                                                                                      style: TextStyle(),
                                                                                    ),
                                                                                    TextSpan(
                                                                                      text: getJsonField(
                                                                                        upcomingSessionItem,
                                                                                        r'''$.patient.last_name''',
                                                                                      ).toString(),
                                                                                      style: TextStyle(),
                                                                                    )
                                                                                  ],
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        font: GoogleFonts.inter(
                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                        color: Color(0xFF67777E),
                                                                                        fontSize: 16.0,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                              );
                                                                              if (selectionRegistrar == null) {
                                                                                return richText;
                                                                              }
                                                                              return MouseRegion(
                                                                                cursor: DefaultSelectionStyle.of(context).mouseCursor ?? SystemMouseCursors.text,
                                                                                child: richText,
                                                                              );
                                                                            }),
                                                                          ),
                                                                        ].divide(SizedBox(width: 10.0)),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        height:
                                                                            8.0)),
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
                                                                  .addToEnd(
                                                                      SizedBox(
                                                                          width:
                                                                              20.0)),
                                                            ),
                                                            Divider(
                                                              thickness: 2.0,
                                                              indent: 20.0,
                                                              endIndent: 20.0,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .alternate,
                                                            ),
                                                            Expanded(
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  if (getJsonField(
                                                                    upcomingSessionItem,
                                                                    r'''$.patient.is_currently_matched''',
                                                                  ))
                                                                    Expanded(
                                                                      child:
                                                                          FFButtonWidget(
                                                                        onPressed:
                                                                            () async {
                                                                          _model.isPatientMatched8 =
                                                                              await action_blocks.checkPatientAccess(
                                                                            context,
                                                                            patientId:
                                                                                getJsonField(
                                                                              upcomingSessionItem,
                                                                              r'''$.patient.id''',
                                                                            ),
                                                                            jwt:
                                                                                FFAppState().accessToken,
                                                                          );
                                                                          if (_model
                                                                              .isPatientMatched8!) {
                                                                            context.pushNamed(
                                                                              UniquePatientDataWidget.routeName,
                                                                              queryParameters: {
                                                                                'patientID': serializeParam(
                                                                                  getJsonField(
                                                                                    upcomingSessionItem,
                                                                                    r'''$.patient_id''',
                                                                                  ),
                                                                                  ParamType.int,
                                                                                ),
                                                                                'patientName': serializeParam(
                                                                                  getJsonField(
                                                                                    upcomingSessionItem,
                                                                                    r'''$.patient.first_name''',
                                                                                  ).toString(),
                                                                                  ParamType.String,
                                                                                ),
                                                                                'patientSurname': serializeParam(
                                                                                  getJsonField(
                                                                                    upcomingSessionItem,
                                                                                    r'''$.patient.last_name''',
                                                                                  ).toString(),
                                                                                  ParamType.String,
                                                                                ),
                                                                                'patientEmail': serializeParam(
                                                                                  getJsonField(
                                                                                    upcomingSessionItem,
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
                                                                        text: FFLocalizations.of(context)
                                                                            .getText(
                                                                          'mun6uimn' /* Πληροφορίες ασθενούς */,
                                                                        ),
                                                                        icon:
                                                                            Icon(
                                                                          Icons
                                                                              .person_outline,
                                                                          size:
                                                                              20.0,
                                                                        ),
                                                                        options:
                                                                            FFButtonOptions(
                                                                          width:
                                                                              500.0,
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
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          textStyle: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .override(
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
                                                                            color:
                                                                                Color(0xFFDCE5E3),
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                ]
                                                                    .addToStart(
                                                                        SizedBox(
                                                                            width:
                                                                                20.0))
                                                                    .addToEnd(
                                                                        SizedBox(
                                                                            width:
                                                                                20.0)),
                                                              ),
                                                            ),
                                                            if (getJsonField(
                                                              upcomingSessionItem,
                                                              r'''$.patient.is_currently_matched''',
                                                            ))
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
                                                                              upcomingSessionItem,
                                                                              r'''$.patient.unread_message_count''',
                                                                            )?.toString(),
                                                                            '1',
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .override(
                                                                                font: GoogleFonts.interTight(
                                                                                  fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                ),
                                                                                color: Colors.white,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                              ),
                                                                        ),
                                                                        showBadge:
                                                                            getJsonField(
                                                                          upcomingSessionItem,
                                                                          r'''$.patient.has_unread_messages''',
                                                                        ),
                                                                        shape: badges
                                                                            .BadgeShape
                                                                            .circle,
                                                                        badgeColor:
                                                                            FlutterFlowTheme.of(context).error,
                                                                        elevation:
                                                                            4.0,
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            8.0,
                                                                            8.0,
                                                                            8.0,
                                                                            8.0),
                                                                        position:
                                                                            badges.BadgePosition.topEnd(),
                                                                        animationType: badges
                                                                            .BadgeAnimationType
                                                                            .scale,
                                                                        toAnimate:
                                                                            true,
                                                                        child:
                                                                            Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            Expanded(
                                                                              child: FFButtonWidget(
                                                                                onPressed: () async {
                                                                                  _model.isPatientMatched9 = await action_blocks.checkPatientAccess(
                                                                                    context,
                                                                                    patientId: getJsonField(
                                                                                      upcomingSessionItem,
                                                                                      r'''$.patient.id''',
                                                                                    ),
                                                                                    jwt: FFAppState().accessToken,
                                                                                  );
                                                                                  if (_model.isPatientMatched9!) {
                                                                                    _model.markChatMessageCallMainList = await MainGroup.markPatientChatReadCall.call(
                                                                                      patientId: getJsonField(
                                                                                        upcomingSessionItem,
                                                                                        r'''$.patient.id''',
                                                                                      ),
                                                                                      jwt: FFAppState().accessToken,
                                                                                    );

                                                                                    if ((_model.markChatMessageCallMainList?.succeeded ?? true)) {
                                                                                      context.pushNamed(
                                                                                        PatientChatPageWidget.routeName,
                                                                                        queryParameters: {
                                                                                          'patientId': serializeParam(
                                                                                            getJsonField(
                                                                                              upcomingSessionItem,
                                                                                              r'''$.patient_id''',
                                                                                            ),
                                                                                            ParamType.int,
                                                                                          ),
                                                                                          'name': serializeParam(
                                                                                            getJsonField(
                                                                                              upcomingSessionItem,
                                                                                              r'''$.patient.first_name''',
                                                                                            ).toString(),
                                                                                            ParamType.String,
                                                                                          ),
                                                                                          'surname': serializeParam(
                                                                                            getJsonField(
                                                                                              upcomingSessionItem,
                                                                                              r'''$.patient.last_name''',
                                                                                            ).toString(),
                                                                                            ParamType.String,
                                                                                          ),
                                                                                        }.withoutNulls,
                                                                                      );

                                                                                      safeSetState(() => _model.apiRequestCompleter1 = null);
                                                                                    } else {
                                                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                                                        SnackBar(
                                                                                          content: Text(
                                                                                            getJsonField(
                                                                                              (_model.markChatMessageCallMainList?.jsonBody ?? ''),
                                                                                              r'''$.error''',
                                                                                            ).toString(),
                                                                                            style: TextStyle(
                                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                                            ),
                                                                                          ),
                                                                                          duration: Duration(milliseconds: 4000),
                                                                                          backgroundColor: FlutterFlowTheme.of(context).secondary,
                                                                                        ),
                                                                                      );
                                                                                    }
                                                                                  }

                                                                                  safeSetState(() {});
                                                                                },
                                                                                text: FFLocalizations.of(context).getText(
                                                                                  'nchoduks' /* Συνομιλήστε με τον ασθενή */,
                                                                                ),
                                                                                icon: Icon(
                                                                                  Icons.arrow_forward,
                                                                                  size: 20.0,
                                                                                ),
                                                                                options: FFButtonOptions(
                                                                                  width: 500.0,
                                                                                  height: 40.0,
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                                                                  iconAlignment: IconAlignment.end,
                                                                                  iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                  color: FlutterFlowTheme.of(context).secondaryBackground,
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
                                                                                  elevation: 0.0,
                                                                                  borderSide: BorderSide(
                                                                                    color: Color(0xFFDCE5E3),
                                                                                  ),
                                                                                  borderRadius: BorderRadius.circular(8.0),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ]
                                                                      .addToStart(SizedBox(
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
                                                                  upcomingSessionItem,
                                                                  r'''$.status''',
                                                                )) ==
                                                                'booked')
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    (FFMainAxisAlignment
                                                                            .start)
                                                                        .flutterValue,
                                                                children: [
                                                                  Flexible(
                                                                    child:
                                                                        Builder(
                                                                      builder:
                                                                          (context) =>
                                                                              FFButtonWidget(
                                                                        onPressed:
                                                                            () async {
                                                                          _model.isPatientMatched10 =
                                                                              await action_blocks.checkPatientAccess(
                                                                            context,
                                                                            patientId:
                                                                                getJsonField(
                                                                              upcomingSessionItem,
                                                                              r'''$.patient.id''',
                                                                            ),
                                                                            jwt:
                                                                                FFAppState().accessToken,
                                                                          );
                                                                          if (_model
                                                                              .isPatientMatched10!) {
                                                                            await showDialog(
                                                                              context: context,
                                                                              builder: (dialogContext) {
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
                                                                                          upcomingSessionItem,
                                                                                          r'''$.scheduled_date''',
                                                                                        ).toString()),
                                                                                        locale: FFLocalizations.of(context).languageCode,
                                                                                      ),
                                                                                      sessionTime: functions.sessionStartTimeLabel(getJsonField(
                                                                                        upcomingSessionItem,
                                                                                        r'''$.starts_at''',
                                                                                      ).toString()),
                                                                                      onConfirmCancellation: () async {
                                                                                        _model.cancelTherapistSessionResponseMainList = await ScheduleGroup.cancelTherapistSessionCall.call(
                                                                                          sessionId: getJsonField(
                                                                                            upcomingSessionItem,
                                                                                            r'''$.id''',
                                                                                          ).toString(),
                                                                                          expectedRevision: getJsonField(
                                                                                            upcomingSessionItem,
                                                                                            r'''$.revision''',
                                                                                          ).toString(),
                                                                                          idempotencyKey: functions.newSaveKey(),
                                                                                          jwt: FFAppState().accessToken,
                                                                                        );

                                                                                        if ((_model.cancelTherapistSessionResponseMainList?.succeeded ?? true)) {
                                                                                          safeSetState(() => _model.apiRequestCompleter1 = null);
                                                                                          await _model.waitForApiRequestCompleted1();
                                                                                          ScaffoldMessenger.of(context).showSnackBar(
                                                                                            SnackBar(
                                                                                              content: Text(
                                                                                                ScheduleGroup.cancelTherapistSessionCall
                                                                                                    .successMessage(
                                                                                                      (_model.cancelTherapistSessionResponseMainList?.jsonBody ?? ''),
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
                                                                                                      (_model.cancelTherapistSessionResponseMainList?.jsonBody ?? ''),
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
                                                                        text: FFLocalizations.of(context)
                                                                            .getText(
                                                                          '114z1lro' /* Ακύρωση */,
                                                                        ),
                                                                        icon:
                                                                            Icon(
                                                                          Icons
                                                                              .cancel_outlined,
                                                                          size:
                                                                              20.0,
                                                                        ),
                                                                        options:
                                                                            FFButtonOptions(
                                                                          width:
                                                                              500.0,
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
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          textStyle: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .override(
                                                                                font: GoogleFonts.interTight(
                                                                                  fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).error,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                              ),
                                                                          elevation:
                                                                              0.0,
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Flexible(
                                                                    child:
                                                                        Builder(
                                                                      builder:
                                                                          (context) =>
                                                                              FFButtonWidget(
                                                                        onPressed:
                                                                            () async {
                                                                          setAppLanguage(
                                                                              context,
                                                                              'el');
                                                                          _model.isPatientMatched11 =
                                                                              await action_blocks.checkPatientAccess(
                                                                            context,
                                                                            patientId:
                                                                                getJsonField(
                                                                              upcomingSessionItem,
                                                                              r'''$.patient.id''',
                                                                            ),
                                                                            jwt:
                                                                                FFAppState().accessToken,
                                                                          );
                                                                          if (_model
                                                                              .isPatientMatched11!) {
                                                                            if (getJsonField(
                                                                              upcomingSessionItem,
                                                                              r'''$.allowed_actions.therapist_propose''',
                                                                            )) {
                                                                              await showDialog(
                                                                                context: context,
                                                                                builder: (dialogContext) {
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
                                                                                          upcomingSessionItem,
                                                                                          r'''$.id''',
                                                                                        ).toString(),
                                                                                        sessionRevision: getJsonField(
                                                                                          upcomingSessionItem,
                                                                                          r'''$.revision''',
                                                                                        ),
                                                                                        originalSessionStart: functions.parseSessionDate(getJsonField(
                                                                                          upcomingSessionItem,
                                                                                          r'''$.starts_at''',
                                                                                        ).toString())!,
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              );

                                                                              safeSetState(() => _model.apiRequestCompleter1 = null);
                                                                              await _model.waitForApiRequestCompleted1();
                                                                            }
                                                                          }

                                                                          safeSetState(
                                                                              () {});
                                                                        },
                                                                        text: FFLocalizations.of(context)
                                                                            .getText(
                                                                          '0fouz743' /* Αλλαγή */,
                                                                        ),
                                                                        icon:
                                                                            Icon(
                                                                          Icons
                                                                              .restore,
                                                                          size:
                                                                              20.0,
                                                                        ),
                                                                        options:
                                                                            FFButtonOptions(
                                                                          width:
                                                                              500.0,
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
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          textStyle: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .override(
                                                                                font: GoogleFonts.interTight(
                                                                                  fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                ),
                                                                                color: Color(0xFF33A398),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                              ),
                                                                          elevation:
                                                                              0.0,
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                Color(0xFF33A398),
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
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
                                                                    .addToEnd(
                                                                        SizedBox(
                                                                            width:
                                                                                20.0)),
                                                              ),
                                                            if (getJsonField(
                                                                  upcomingSessionItem,
                                                                  r'''$.pending_proposal_id''',
                                                                ) !=
                                                                null)
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Expanded(
                                                                    child:
                                                                        Builder(
                                                                      builder:
                                                                          (context) =>
                                                                              FFButtonWidget(
                                                                        onPressed:
                                                                            () async {
                                                                          _model.isPatientMatched12 =
                                                                              await action_blocks.checkPatientAccess(
                                                                            context,
                                                                            patientId:
                                                                                getJsonField(
                                                                              upcomingSessionItem,
                                                                              r'''$.patient.id''',
                                                                            ),
                                                                            jwt:
                                                                                FFAppState().accessToken,
                                                                          );
                                                                          if (_model
                                                                              .isPatientMatched12!) {
                                                                            await showDialog(
                                                                              context: context,
                                                                              builder: (dialogContext) {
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
                                                                                        upcomingSessionItem,
                                                                                        r'''$.scheduled_date''',
                                                                                      ).toString(),
                                                                                      sessionTime: getJsonField(
                                                                                        upcomingSessionItem,
                                                                                        r'''$.starts_at''',
                                                                                      ).toString(),
                                                                                      onConfirmWithdraw: () async {
                                                                                        _model.apiResultwaq = await ScheduleGroup.withdrawTherapistRescheduleProposalCall.call(
                                                                                          proposalId: getJsonField(
                                                                                            upcomingSessionItem,
                                                                                            r'''$.pending_proposal_id''',
                                                                                          ).toString(),
                                                                                          idempotencyKey: functions.newSaveKey(),
                                                                                          expectedRevision: getJsonField(
                                                                                            upcomingSessionItem,
                                                                                            r'''$.revision''',
                                                                                          ),
                                                                                          jwt: FFAppState().accessToken,
                                                                                        );

                                                                                        if ((_model.apiResultwaq?.succeeded ?? true)) {
                                                                                          safeSetState(() => _model.apiRequestCompleter1 = null);
                                                                                          await _model.waitForApiRequestCompleted1();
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
                                                                        text: FFLocalizations.of(context)
                                                                            .getText(
                                                                          'rwazu3ab' /* Ανάκληση αλλαγής */,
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
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          textStyle: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .override(
                                                                                font: GoogleFonts.interTight(
                                                                                  fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                ),
                                                                                color: Color(0xFF7C3AED),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                              ),
                                                                          elevation:
                                                                              0.0,
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                Color(0xFF7C3AED),
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ]
                                                                    .addToStart(
                                                                        SizedBox(
                                                                            width:
                                                                                20.0))
                                                                    .addToEnd(
                                                                        SizedBox(
                                                                            width:
                                                                                20.0)),
                                                              ),
                                                          ]
                                                              .divide(SizedBox(
                                                                  height: 21.0))
                                                              .addToStart(
                                                                  SizedBox(
                                                                      height:
                                                                          20.0))
                                                              .addToEnd(SizedBox(
                                                                  height:
                                                                      20.0)),
                                                        ),
                                                      ),
                                                    ),
                                                  ]
                                                      .addToStart(
                                                          SizedBox(width: 20.0))
                                                      .addToEnd(SizedBox(
                                                          width: 20.0)),
                                                );
                                              },
                                            );
                                          },
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Flexible(
                                              child: FFButtonWidget(
                                                onPressed: () async {
                                                  context.pushNamed(
                                                      SchedulePageWidget
                                                          .routeName);
                                                },
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  '89x8i0bw' /* Δείτε όλα τα ραντεβού */,
                                                ),
                                                icon: Icon(
                                                  Icons.calendar_month,
                                                  size: 20.0,
                                                ),
                                                options: FFButtonOptions(
                                                  width: 500.0,
                                                  height: 45.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        color:
                                                            Color(0xFF33A398),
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
                                                      BorderRadius.circular(
                                                          12.0),
                                                ),
                                              ),
                                            ),
                                          ]
                                              .addToStart(SizedBox(width: 20.0))
                                              .addToEnd(SizedBox(width: 20.0)),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Builder(
                                              builder: (context) =>
                                                  FFButtonWidget(
                                                onPressed: () async {
                                                  _model.testPatientCall =
                                                      await ScheduleGroup
                                                          .getTherapistVideoTestRoomCall
                                                          .call(
                                                    jwt: FFAppState()
                                                        .accessToken,
                                                  );

                                                  if ((_model.testPatientCall
                                                          ?.succeeded ??
                                                      true)) {
                                                    await showDialog(
                                                      barrierDismissible: false,
                                                      context: context,
                                                      builder: (dialogContext) {
                                                        return Dialog(
                                                          elevation: 0,
                                                          insetPadding:
                                                              EdgeInsets.zero,
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          alignment: AlignmentDirectional(
                                                                  0.0, 0.0)
                                                              .resolve(
                                                                  Directionality.of(
                                                                      context)),
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              FocusScope.of(
                                                                      dialogContext)
                                                                  .unfocus();
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();
                                                            },
                                                            child:
                                                                VideoCallDialogWidget(
                                                              appId:
                                                                  getJsonField(
                                                                (_model.testPatientCall
                                                                        ?.jsonBody ??
                                                                    ''),
                                                                r'''$.data.app_id''',
                                                              ).toString(),
                                                              channelName:
                                                                  getJsonField(
                                                                (_model.testPatientCall
                                                                        ?.jsonBody ??
                                                                    ''),
                                                                r'''$.data.channel_name''',
                                                              ).toString(),
                                                              token:
                                                                  getJsonField(
                                                                (_model.testPatientCall
                                                                        ?.jsonBody ??
                                                                    ''),
                                                                r'''$.data.token''',
                                                              ).toString(),
                                                              uid: getJsonField(
                                                                (_model.testPatientCall
                                                                        ?.jsonBody ??
                                                                    ''),
                                                                r'''$.data.uid''',
                                                              ),
                                                              expiresAt:
                                                                  getJsonField(
                                                                (_model.testPatientCall
                                                                        ?.jsonBody ??
                                                                    ''),
                                                                r'''$.data.expires_at''',
                                                              ).toString(),
                                                              serverNow:
                                                                  getJsonField(
                                                                (_model.testPatientCall
                                                                        ?.jsonBody ??
                                                                    ''),
                                                                r'''$.meta.server_now''',
                                                              ).toString(),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          getJsonField(
                                                            (_model.testPatientCall
                                                                    ?.jsonBody ??
                                                                ''),
                                                            r'''$.message''',
                                                          ).toString(),
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                      ),
                                                    );
                                                  }

                                                  safeSetState(() => _model
                                                          .apiRequestCompleter1 =
                                                      null);
                                                  await _model
                                                      .waitForApiRequestCompleted1();

                                                  safeSetState(() {});
                                                },
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  '6w7j15ck' /* test button  */,
                                                ),
                                                options: FFButtonOptions(
                                                  height: 40.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  textStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                                            color: Colors.white,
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
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                              ),
                                            ),
                                          ]
                                              .addToStart(SizedBox(width: 20.0))
                                              .addToEnd(SizedBox(width: 20.0)),
                                        ),
                                      ].divide(SizedBox(height: 20.0)),
                                    );
                                  },
                                ),
                                Expanded(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        (FFMainAxisAlignment.center)
                                            .flutterValue,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          width: 1500.0,
                                          decoration: BoxDecoration(),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Icon(
                                                Icons.person_add,
                                                color: Color(0xFF33A398),
                                                size: 24.0,
                                              ),
                                              Expanded(
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    'eymjpyiw' /* Νέες Αντιστοιχίσεις Ασθενών */,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 22.0,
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
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ),
                                      ),
                                    ]
                                        .divide(SizedBox(width: 10.0))
                                        .addToStart(SizedBox(width: 20.0))
                                        .addToEnd(SizedBox(width: 20.0)),
                                  ),
                                ),
                                PagedListView<ApiPagingParams,
                                    dynamic>.separated(
                                  pagingController: _model
                                      .setNewMatchedPatientsListViewController(
                                    (nextPageMarker) => ScheduleGroup
                                        .getTherapistNewMatchesCall
                                        .call(
                                      offset: nextPageMarker.numItems,
                                      limit: 20,
                                      jwt: FFAppState().accessToken,
                                    ),
                                  ),
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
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
                                        NoNewMatchesWidget(),
                                    itemBuilder: (context, _, newMatchesIndex) {
                                      final newMatchesItem = _model
                                          .newMatchedPatientsListViewPagingController!
                                          .itemList![newMatchesIndex];
                                      return Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.center)
                                                .flutterValue,
                                        children: [
                                          Flexible(
                                            child: Container(
                                              width: 1500.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                borderRadius:
                                                    BorderRadius.circular(12.0),
                                                border: Border.all(
                                                  color: Color(0xFFDCE5E3),
                                                  width: 1.5,
                                                ),
                                              ),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        (FFCrossAxisAlignment
                                                                .start)
                                                            .flutterValue,
                                                    textBaseline:
                                                        TextBaseline.alphabetic,
                                                    children: [
                                                      Container(
                                                        width: 50.0,
                                                        height: 50.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0x1A33A398),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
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
                                                                  (FFMainAxisAlignment
                                                                          .center)
                                                                      .flutterValue,
                                                              children: [
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'zxe018o1' /* Ε */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: Color(
                                                                            0xFF33A398),
                                                                        fontSize:
                                                                            18.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Expanded(
                                                                  child: Builder(
                                                                      builder:
                                                                          (context) {
                                                                    final selectionRegistrar =
                                                                        SelectionContainer.maybeOf(
                                                                            context);
                                                                    final richText =
                                                                        RichText(
                                                                      textScaler:
                                                                          MediaQuery.of(context)
                                                                              .textScaler,
                                                                      selectionRegistrar:
                                                                          selectionRegistrar,
                                                                      selectionColor: DefaultSelectionStyle.of(context)
                                                                              .selectionColor ??
                                                                          DefaultSelectionStyle
                                                                              .defaultColor,
                                                                      text:
                                                                          TextSpan(
                                                                        children: [
                                                                          TextSpan(
                                                                            text:
                                                                                getJsonField(
                                                                              newMatchesItem,
                                                                              r'''$.patient.first_name''',
                                                                            ).toString(),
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
                                                                          TextSpan(
                                                                            text:
                                                                                FFLocalizations.of(context).getText(
                                                                              '3rkg01n4' /*   */,
                                                                            ),
                                                                            style:
                                                                                TextStyle(),
                                                                          ),
                                                                          TextSpan(
                                                                            text:
                                                                                getJsonField(
                                                                              newMatchesItem,
                                                                              r'''$.patient.last_name''',
                                                                            ).toString(),
                                                                            style:
                                                                                TextStyle(),
                                                                          )
                                                                        ],
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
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
                                                                    );
                                                                    if (selectionRegistrar ==
                                                                        null) {
                                                                      return richText;
                                                                    }
                                                                    return MouseRegion(
                                                                      cursor: DefaultSelectionStyle.of(context)
                                                                              .mouseCursor ??
                                                                          SystemMouseCursors
                                                                              .text,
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
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .mail_outlined,
                                                                  color: Color(
                                                                      0xFF67777E),
                                                                  size: 22.0,
                                                                ),
                                                                Expanded(
                                                                  child: Text(
                                                                    getJsonField(
                                                                      newMatchesItem,
                                                                      r'''$.patient.email''',
                                                                    ).toString(),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              Color(0xFF67777E),
                                                                          fontSize:
                                                                              16.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .phone_rounded,
                                                                  color: Color(
                                                                      0xFF67777E),
                                                                  size: 22.0,
                                                                ),
                                                                Expanded(
                                                                  child: Text(
                                                                    valueOrDefault<
                                                                        String>(
                                                                      getJsonField(
                                                                        newMatchesItem,
                                                                        r'''$.patient.phone''',
                                                                      )?.toString(),
                                                                      '--',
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
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              Color(0xFF67777E),
                                                                          fontSize:
                                                                              16.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 10.0)),
                                                        ),
                                                      ),
                                                    ]
                                                        .divide(SizedBox(
                                                            width: 20.0))
                                                        .addToStart(SizedBox(
                                                            width: 20.0))
                                                        .addToEnd(SizedBox(
                                                            width: 20.0)),
                                                  ),
                                                  Divider(
                                                    thickness: 2.0,
                                                    indent: 20.0,
                                                    endIndent: 20.0,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .alternate,
                                                  ),
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Expanded(
                                                        child: FFButtonWidget(
                                                          onPressed: () async {
                                                            _model.isPatientMatched =
                                                                await action_blocks
                                                                    .checkPatientAccess(
                                                              context,
                                                              patientId:
                                                                  getJsonField(
                                                                newMatchesItem,
                                                                r'''$.patient.id''',
                                                              ),
                                                              jwt: FFAppState()
                                                                  .accessToken,
                                                            );
                                                            if (_model
                                                                .isPatientMatched!) {
                                                              context.pushNamed(
                                                                UniquePatientDataWidget
                                                                    .routeName,
                                                                queryParameters:
                                                                    {
                                                                  'patientID':
                                                                      serializeParam(
                                                                    getJsonField(
                                                                      newMatchesItem,
                                                                      r'''$.patient.id''',
                                                                    ),
                                                                    ParamType
                                                                        .int,
                                                                  ),
                                                                  'patientName':
                                                                      serializeParam(
                                                                    getJsonField(
                                                                      newMatchesItem,
                                                                      r'''$.patient.first_name''',
                                                                    ).toString(),
                                                                    ParamType
                                                                        .String,
                                                                  ),
                                                                  'patientSurname':
                                                                      serializeParam(
                                                                    getJsonField(
                                                                      newMatchesItem,
                                                                      r'''$.patient.last_name''',
                                                                    ).toString(),
                                                                    ParamType
                                                                        .String,
                                                                  ),
                                                                  'patientEmail':
                                                                      serializeParam(
                                                                    getJsonField(
                                                                      newMatchesItem,
                                                                      r'''$.patient.email''',
                                                                    ).toString(),
                                                                    ParamType
                                                                        .String,
                                                                  ),
                                                                }.withoutNulls,
                                                              );
                                                            }

                                                            safeSetState(() {});
                                                          },
                                                          text: FFLocalizations
                                                                  .of(context)
                                                              .getText(
                                                            'fpqsrlw9' /* Πληροφορίες ασθενούς */,
                                                          ),
                                                          icon: Icon(
                                                            Icons
                                                                .person_outline,
                                                            size: 18.0,
                                                          ),
                                                          options:
                                                              FFButtonOptions(
                                                            height: 40.0,
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                            iconPadding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        0.0,
                                                                        0.0),
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            textStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .interTight(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontStyle,
                                                                    ),
                                                            elevation: 0.0,
                                                            borderSide:
                                                                BorderSide(
                                                              color: Color(
                                                                  0xFFDCE5E3),
                                                              width: 1.5,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                        ),
                                                      ),
                                                    ]
                                                        .addToStart(SizedBox(
                                                            width: 20.0))
                                                        .addToEnd(SizedBox(
                                                            width: 20.0)),
                                                  ),
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Expanded(
                                                        child: badges.Badge(
                                                          badgeContent: Text(
                                                            valueOrDefault<
                                                                String>(
                                                              getJsonField(
                                                                newMatchesItem,
                                                                r'''$.patient.unread_message_count''',
                                                              )?.toString(),
                                                              '1',
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .titleSmall
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .interTight(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Colors
                                                                      .white,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                          showBadge:
                                                              getJsonField(
                                                            newMatchesItem,
                                                            r'''$.patient.has_unread_messages''',
                                                          ),
                                                          shape: badges
                                                              .BadgeShape
                                                              .circle,
                                                          badgeColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .error,
                                                          elevation: 4.0,
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      8.0,
                                                                      8.0,
                                                                      8.0,
                                                                      8.0),
                                                          position: badges
                                                                  .BadgePosition
                                                              .topEnd(),
                                                          animationType: badges
                                                              .BadgeAnimationType
                                                              .scale,
                                                          toAnimate: true,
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
                                                                    _model.isPatientMatched2 =
                                                                        await action_blocks
                                                                            .checkPatientAccess(
                                                                      context,
                                                                      patientId:
                                                                          getJsonField(
                                                                        newMatchesItem,
                                                                        r'''$.patient.id''',
                                                                      ),
                                                                      jwt: FFAppState()
                                                                          .accessToken,
                                                                    );
                                                                    if (_model
                                                                        .isPatientMatched2!) {
                                                                      _model.markChatsNewMatched = await MainGroup
                                                                          .markPatientChatReadCall
                                                                          .call(
                                                                        patientId:
                                                                            getJsonField(
                                                                          newMatchesItem,
                                                                          r'''$.patient.id''',
                                                                        ),
                                                                        jwt: FFAppState()
                                                                            .accessToken,
                                                                      );

                                                                      if ((_model
                                                                              .markChatsNewMatched
                                                                              ?.succeeded ??
                                                                          true)) {
                                                                        context
                                                                            .pushNamed(
                                                                          PatientChatPageWidget
                                                                              .routeName,
                                                                          queryParameters:
                                                                              {
                                                                            'patientId':
                                                                                serializeParam(
                                                                              getJsonField(
                                                                                newMatchesItem,
                                                                                r'''$.patient.id''',
                                                                              ),
                                                                              ParamType.int,
                                                                            ),
                                                                            'name':
                                                                                serializeParam(
                                                                              getJsonField(
                                                                                newMatchesItem,
                                                                                r'''$.patient.first_name''',
                                                                              ).toString(),
                                                                              ParamType.String,
                                                                            ),
                                                                            'surname':
                                                                                serializeParam(
                                                                              getJsonField(
                                                                                newMatchesItem,
                                                                                r'''$.patient.last_name''',
                                                                              ).toString(),
                                                                              ParamType.String,
                                                                            ),
                                                                          }.withoutNulls,
                                                                        );

                                                                        safeSetState(() => _model
                                                                            .newMatchedPatientsListViewPagingController
                                                                            ?.refresh());
                                                                      } else {
                                                                        ScaffoldMessenger.of(context)
                                                                            .showSnackBar(
                                                                          SnackBar(
                                                                            content:
                                                                                Text(
                                                                              getJsonField(
                                                                                (_model.markChatsNewMatched?.jsonBody ?? ''),
                                                                                r'''$.error''',
                                                                              ).toString(),
                                                                              style: TextStyle(
                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                              ),
                                                                            ),
                                                                            duration:
                                                                                Duration(milliseconds: 4000),
                                                                            backgroundColor:
                                                                                FlutterFlowTheme.of(context).error,
                                                                          ),
                                                                        );
                                                                      }
                                                                    }

                                                                    safeSetState(
                                                                        () {});
                                                                  },
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'chxhwm1b' /* Συνομιλήστε με τον ασθενή */,
                                                                  ),
                                                                  icon: Icon(
                                                                    Icons
                                                                        .arrow_forward,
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
                                                                    iconAlignment:
                                                                        IconAlignment
                                                                            .end,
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
                                                                      width:
                                                                          1.5,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ]
                                                        .addToStart(SizedBox(
                                                            width: 20.0))
                                                        .addToEnd(SizedBox(
                                                            width: 20.0)),
                                                  ),
                                                ]
                                                    .divide(
                                                        SizedBox(height: 20.0))
                                                    .addToStart(
                                                        SizedBox(height: 20.0))
                                                    .addToEnd(
                                                        SizedBox(height: 20.0)),
                                              ),
                                            ),
                                          ),
                                        ]
                                            .addToStart(SizedBox(width: 20.0))
                                            .addToEnd(SizedBox(width: 20.0)),
                                      );
                                    },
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

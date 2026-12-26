import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/patient_pages/empty_components/empty_transcription/empty_transcription_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:simple_calendar_i0a8ud/app_state.dart'
    as simple_calendar_i0a8ud_app_state;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'transciption_page_model.dart';
export 'transciption_page_model.dart';

class TransciptionPageWidget extends StatefulWidget {
  const TransciptionPageWidget({
    super.key,
    required this.pantientId,
    required this.transcriptionid,
    required this.patientName,
    required this.patientLastName,
  });

  final int? pantientId;
  final String? transcriptionid;
  final String? patientName;
  final String? patientLastName;

  static String routeName = 'transciptionPage';
  static String routePath = '/transciptionPage';

  @override
  State<TransciptionPageWidget> createState() => _TransciptionPageWidgetState();
}

class _TransciptionPageWidgetState extends State<TransciptionPageWidget> {
  late TransciptionPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TransciptionPageModel());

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

    return FutureBuilder<ApiCallResponse>(
      future: PatientsGroup.getSessionTranscriptionCall.call(
        patientId: widget.pantientId,
        transcriptionId: widget.transcriptionid,
        jwt: FFAppState().accessToken,
        languageCode: FFAppState().languageSelected,
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 100.0,
                height: 100.0,
                child: SpinKitPulse(
                  color: Color(0xFF2FA39C),
                  size: 100.0,
                ),
              ),
            ),
          );
        }
        final transciptionPageGetSessionTranscriptionResponse = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: SafeArea(
              top: true,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Container(
                          width: double.infinity,
                          constraints: BoxConstraints(
                            maxWidth: 850.0,
                          ),
                          decoration: BoxDecoration(),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  FFButtonWidget(
                                    onPressed: () async {
                                      if (Navigator.of(context).canPop()) {
                                        context.pop();
                                      }
                                      context.pushNamed(
                                        PatientSessionHistoryWidget.routeName,
                                        queryParameters: {
                                          'patientName': serializeParam(
                                            '',
                                            ParamType.String,
                                          ),
                                          'patientLastName': serializeParam(
                                            '',
                                            ParamType.String,
                                          ),
                                          'patientid': serializeParam(
                                            widget.pantientId,
                                            ParamType.int,
                                          ),
                                        }.withoutNulls,
                                      );
                                    },
                                    text: FFLocalizations.of(context).getText(
                                      'z9xpzbps' /* Πίσω */,
                                    ),
                                    icon: Icon(
                                      Icons.arrow_back,
                                      size: 15.0,
                                    ),
                                    options: FFButtonOptions(
                                      width: 150.0,
                                      height: 40.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: FlutterFlowTheme.of(context)
                                          .primaryBackground,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            font: GoogleFonts.interTight(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF57636C),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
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
                                    child: Builder(builder: (context) {
                                      final selectionRegistrar =
                                          SelectionContainer.maybeOf(context);
                                      final richText = RichText(
                                        textScaler:
                                            MediaQuery.of(context).textScaler,
                                        selectionRegistrar: selectionRegistrar,
                                        selectionColor:
                                            DefaultSelectionStyle.of(context)
                                                    .selectionColor ??
                                                DefaultSelectionStyle
                                                    .defaultColor,
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: FFLocalizations.of(context)
                                                  .getText(
                                                'auywp3eo' /* Ημερομηνια:  */,
                                              ),
                                              style: TextStyle(),
                                            ),
                                            TextSpan(
                                              text: dateTimeFormat(
                                                "MMMMEEEEd",
                                                functions
                                                    .stringToDate(getJsonField(
                                                  transciptionPageGetSessionTranscriptionResponse
                                                      .jsonBody,
                                                  r'''$.data.date''',
                                                ).toString()),
                                                locale:
                                                    FFLocalizations.of(context)
                                                        .languageCode,
                                              ),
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
                                                fontSize: 16.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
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
                                    child: Builder(builder: (context) {
                                      final selectionRegistrar =
                                          SelectionContainer.maybeOf(context);
                                      final richText = RichText(
                                        textScaler:
                                            MediaQuery.of(context).textScaler,
                                        selectionRegistrar: selectionRegistrar,
                                        selectionColor:
                                            DefaultSelectionStyle.of(context)
                                                    .selectionColor ??
                                                DefaultSelectionStyle
                                                    .defaultColor,
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: FFLocalizations.of(context)
                                                  .getText(
                                                'gtoz596i' /* Ωρα:  */,
                                              ),
                                              style: TextStyle(),
                                            ),
                                            TextSpan(
                                              text: getJsonField(
                                                transciptionPageGetSessionTranscriptionResponse
                                                    .jsonBody,
                                                r'''$.data.time''',
                                              ).toString(),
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
                                                fontSize: 16.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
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
                                    child: Builder(builder: (context) {
                                      final selectionRegistrar =
                                          SelectionContainer.maybeOf(context);
                                      final richText = RichText(
                                        textScaler:
                                            MediaQuery.of(context).textScaler,
                                        selectionRegistrar: selectionRegistrar,
                                        selectionColor:
                                            DefaultSelectionStyle.of(context)
                                                    .selectionColor ??
                                                DefaultSelectionStyle
                                                    .defaultColor,
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: FFLocalizations.of(context)
                                                  .getText(
                                                'krqppj1i' /* Όνομα θεραπευόμενου: */,
                                              ),
                                              style: TextStyle(),
                                            ),
                                            TextSpan(
                                              text: FFLocalizations.of(context)
                                                  .getText(
                                                'opktf5zj' /*   */,
                                              ),
                                              style: TextStyle(),
                                            ),
                                            TextSpan(
                                              text: valueOrDefault<String>(
                                                widget.patientName,
                                                'Name',
                                              ),
                                              style: TextStyle(),
                                            ),
                                            TextSpan(
                                              text: FFLocalizations.of(context)
                                                  .getText(
                                                '7dmdf8o8' /*   */,
                                              ),
                                              style: TextStyle(),
                                            ),
                                            TextSpan(
                                              text: valueOrDefault<String>(
                                                widget.patientLastName,
                                                'LastName',
                                              ),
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
                                                fontSize: 16.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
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
                                  Flexible(
                                    child: FFButtonWidget(
                                      onPressed: () async {
                                        await actions.downloadTranscriptTxt(
                                          getJsonField(
                                            transciptionPageGetSessionTranscriptionResponse
                                                .jsonBody,
                                            r'''$.data.full_text''',
                                          ).toString(),
                                          getJsonField(
                                            transciptionPageGetSessionTranscriptionResponse
                                                .jsonBody,
                                            r'''$.data.date''',
                                          ).toString(),
                                          getJsonField(
                                            transciptionPageGetSessionTranscriptionResponse
                                                .jsonBody,
                                            r'''$.data.time''',
                                          ).toString(),
                                          getJsonField(
                                            transciptionPageGetSessionTranscriptionResponse
                                                .jsonBody,
                                            r'''$.data.patient.full_name''',
                                          ).toString(),
                                          getJsonField(
                                            transciptionPageGetSessionTranscriptionResponse
                                                .jsonBody,
                                            r'''$.data.therapist.full_name''',
                                          ).toString(),
                                          '',
                                        );
                                      },
                                      text: FFLocalizations.of(context).getText(
                                        '79vwdoju' /* Εξαγωγή συνομιλίας */,
                                      ),
                                      options: FFButtonOptions(
                                        width: 350.0,
                                        height: 40.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: Color(0xFF33A398),
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              font: GoogleFonts.interTight(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                              color: Colors.white,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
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
                                  Flexible(
                                    child: FFButtonWidget(
                                      onPressed: !getJsonField(
                                        transciptionPageGetSessionTranscriptionResponse
                                            .jsonBody,
                                        r'''$.data.has_transcript''',
                                      )
                                          ? null
                                          : () async {
                                              context.pushNamed(
                                                TranscriptionAIAnalysisWidget
                                                    .routeName,
                                                queryParameters: {
                                                  'patientid': serializeParam(
                                                    widget.pantientId,
                                                    ParamType.int,
                                                  ),
                                                  'transcriptionid':
                                                      serializeParam(
                                                    widget.transcriptionid,
                                                    ParamType.String,
                                                  ),
                                                  'patientName': serializeParam(
                                                    widget.patientName,
                                                    ParamType.String,
                                                  ),
                                                  'patientLastName':
                                                      serializeParam(
                                                    widget.patientLastName,
                                                    ParamType.String,
                                                  ),
                                                }.withoutNulls,
                                              );
                                            },
                                      text: FFLocalizations.of(context).getText(
                                        'cpfu72g7' /* Αναλυτής ΑΙ */,
                                      ),
                                      options: FFButtonOptions(
                                        width: 350.0,
                                        height: 40.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: Color(0xFF33A398),
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              font: GoogleFonts.interTight(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                              color: Colors.white,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                        disabledColor: Color(0x7F33A398),
                                      ),
                                    ),
                                  ),
                                ]
                                    .addToStart(SizedBox(width: 20.0))
                                    .addToEnd(SizedBox(width: 20.0)),
                              ),
                              Divider(
                                thickness: 2.0,
                                indent: 20.0,
                                endIndent: 20.0,
                                color: FlutterFlowTheme.of(context).alternate,
                              ),
                              Expanded(
                                child: Container(
                                  height: 650.0,
                                  decoration: BoxDecoration(),
                                  child: Builder(
                                    builder: (context) {
                                      final segmentsItem = PatientsGroup
                                          .getSessionTranscriptionCall
                                          .segments(
                                            transciptionPageGetSessionTranscriptionResponse
                                                .jsonBody,
                                          )
                                          .toList();
                                      if (segmentsItem.isEmpty) {
                                        return EmptyTranscriptionWidget(
                                          response: getJsonField(
                                            transciptionPageGetSessionTranscriptionResponse
                                                .jsonBody,
                                            r'''$.message''',
                                          ).toString(),
                                        );
                                      }

                                      return ListView.separated(
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        scrollDirection: Axis.vertical,
                                        itemCount: segmentsItem.length,
                                        separatorBuilder: (_, __) =>
                                            SizedBox(height: 20.0),
                                        itemBuilder:
                                            (context, segmentsItemIndex) {
                                          final segmentsItemItem =
                                              segmentsItem[segmentsItemIndex];
                                          return Builder(
                                            builder: (context) {
                                              if (functions.jsonToString(
                                                      getJsonField(
                                                    segmentsItemItem,
                                                    r'''$.speaker''',
                                                  )) ==
                                                  'therapist') {
                                                return Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    100.0,
                                                                    0.0),
                                                        child: Builder(
                                                            builder: (context) {
                                                          final selectionRegistrar =
                                                              SelectionContainer
                                                                  .maybeOf(
                                                                      context);
                                                          final richText =
                                                              RichText(
                                                            textScaler:
                                                                MediaQuery.of(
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
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '2v0x5pbk' /* Θεραπευτής: */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: Color(
                                                                            0xFF33A398),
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
                                                                TextSpan(
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'r5f1p7h8' /*   */,
                                                                  ),
                                                                  style:
                                                                      TextStyle(),
                                                                ),
                                                                TextSpan(
                                                                  text:
                                                                      getJsonField(
                                                                    segmentsItemItem,
                                                                    r'''$.text''',
                                                                  ).toString(),
                                                                  style:
                                                                      TextStyle(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                  ),
                                                                )
                                                              ],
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
                                                                        0xFF33A398),
                                                                    fontSize:
                                                                        16.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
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
                                                            cursor: DefaultSelectionStyle.of(
                                                                        context)
                                                                    .mouseCursor ??
                                                                SystemMouseCursors
                                                                    .text,
                                                            child: richText,
                                                          );
                                                        }),
                                                      ),
                                                    ),
                                                  ]
                                                      .addToStart(
                                                          SizedBox(width: 20.0))
                                                      .addToEnd(SizedBox(
                                                          width: 20.0)),
                                                );
                                              } else {
                                                return Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      (FFMainAxisAlignment.end)
                                                          .flutterValue,
                                                  children: [
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    100.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Builder(
                                                            builder: (context) {
                                                          final selectionRegistrar =
                                                              SelectionContainer
                                                                  .maybeOf(
                                                                      context);
                                                          final richText =
                                                              RichText(
                                                            textScaler:
                                                                MediaQuery.of(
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
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'r81qnoj1' /* Θεραπευόμενος: */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .primaryText,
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
                                                                TextSpan(
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '212ijgyw' /*   */,
                                                                  ),
                                                                  style:
                                                                      TextStyle(),
                                                                ),
                                                                TextSpan(
                                                                  text:
                                                                      getJsonField(
                                                                    segmentsItemItem,
                                                                    r'''$.text''',
                                                                  ).toString(),
                                                                  style:
                                                                      TextStyle(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                  ),
                                                                )
                                                              ],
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
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                    fontSize:
                                                                        16.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                            textAlign:
                                                                TextAlign.end,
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
                                                    ),
                                                  ]
                                                      .addToStart(
                                                          SizedBox(width: 20.0))
                                                      .addToEnd(SizedBox(
                                                          width: 20.0)),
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
                            ].divide(SizedBox(height: 20.0)),
                          ),
                        ),
                      ),
                    ),
                  ]
                      .addToStart(SizedBox(height: 20.0))
                      .addToEnd(SizedBox(height: 20.0)),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

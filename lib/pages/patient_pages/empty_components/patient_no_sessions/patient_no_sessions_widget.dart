import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'patient_no_sessions_model.dart';
export 'patient_no_sessions_model.dart';

class PatientNoSessionsWidget extends StatefulWidget {
  const PatientNoSessionsWidget({super.key});

  @override
  State<PatientNoSessionsWidget> createState() =>
      _PatientNoSessionsWidgetState();
}

class _PatientNoSessionsWidgetState extends State<PatientNoSessionsWidget> {
  late PatientNoSessionsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PatientNoSessionsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: (FFMainAxisAlignment.center).flutterValue,
          children: [
            Expanded(
              child: Text(
                FFLocalizations.of(context).getText(
                  'fceqetvm' /* Ο θεραπευομενος δεν εχει πραγμ... */,
                ),
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: Color(0xFF67777E),
                      fontSize: 16.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
            ),
          ].addToStart(SizedBox(width: 20.0)).addToEnd(SizedBox(width: 20.0)),
        ),
      ].addToStart(SizedBox(height: 20.0)).addToEnd(SizedBox(height: 20.0)),
    );
  }
}

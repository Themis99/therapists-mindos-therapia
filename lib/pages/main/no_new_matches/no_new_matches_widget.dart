import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'no_new_matches_model.dart';
export 'no_new_matches_model.dart';

class NoNewMatchesWidget extends StatefulWidget {
  const NoNewMatchesWidget({super.key});

  @override
  State<NoNewMatchesWidget> createState() => _NoNewMatchesWidgetState();
}

class _NoNewMatchesWidgetState extends State<NoNewMatchesWidget> {
  late NoNewMatchesModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NoNewMatchesModel());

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
            Text(
              FFLocalizations.of(context).getText(
                'g6cram1c' /* Δεν υπάρχουν νέες αντιστοιχήσε... */,
              ),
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
          ],
        ),
      ].addToStart(SizedBox(height: 20.0)).addToEnd(SizedBox(height: 20.0)),
    );
  }
}

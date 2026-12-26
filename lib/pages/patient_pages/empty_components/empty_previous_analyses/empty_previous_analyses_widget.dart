import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'empty_previous_analyses_model.dart';
export 'empty_previous_analyses_model.dart';

class EmptyPreviousAnalysesWidget extends StatefulWidget {
  const EmptyPreviousAnalysesWidget({super.key});

  @override
  State<EmptyPreviousAnalysesWidget> createState() =>
      _EmptyPreviousAnalysesWidgetState();
}

class _EmptyPreviousAnalysesWidgetState
    extends State<EmptyPreviousAnalysesWidget> {
  late EmptyPreviousAnalysesModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EmptyPreviousAnalysesModel());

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
                  'lpqfl0rn' /* Δεν υπαρχουν προηγουμενες αναλ... */,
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

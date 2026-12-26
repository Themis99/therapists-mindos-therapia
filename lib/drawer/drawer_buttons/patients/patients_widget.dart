import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'patients_model.dart';
export 'patients_model.dart';

class PatientsWidget extends StatefulWidget {
  const PatientsWidget({
    super.key,
    required this.selectedButton,
  });

  final bool? selectedButton;

  @override
  State<PatientsWidget> createState() => _PatientsWidgetState();
}

class _PatientsWidgetState extends State<PatientsWidget> {
  late PatientsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PatientsModel());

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
      width: 300.0,
      height: 35.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Icon(
            Icons.group,
            color:
                widget.selectedButton! ? Color(0xFF2FA39C) : Color(0xFF6B7C80),
            size: 28.0,
          ),
          Expanded(
            child: Text(
              FFLocalizations.of(context).getText(
                'jzetflt7' /* θεραπευόμενοι */,
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight: FontWeight.w500,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: widget.selectedButton!
                        ? Color(0xFF2FA39C)
                        : Color(0xFF6B7C80),
                    fontSize: 18.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w500,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
          ),
        ].divide(SizedBox(width: 20.0)).addToStart(SizedBox(width: 20.0)),
      ),
    );
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'schedule_day_model.dart';
export 'schedule_day_model.dart';

class ScheduleDayWidget extends StatefulWidget {
  const ScheduleDayWidget({super.key});

  @override
  State<ScheduleDayWidget> createState() => _ScheduleDayWidgetState();
}

class _ScheduleDayWidgetState extends State<ScheduleDayWidget> {
  late ScheduleDayModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ScheduleDayModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

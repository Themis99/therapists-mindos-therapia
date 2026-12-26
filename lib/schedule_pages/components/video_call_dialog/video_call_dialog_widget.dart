import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'video_call_dialog_model.dart';
export 'video_call_dialog_model.dart';

class VideoCallDialogWidget extends StatefulWidget {
  const VideoCallDialogWidget({
    super.key,
    required this.appId,
    required this.channelName,
    required this.token,
    required this.uid,
    required this.expiresAt,
    required this.serverNow,
  });

  final String? appId;
  final String? channelName;
  final String? token;
  final int? uid;
  final String? expiresAt;
  final String? serverNow;

  @override
  State<VideoCallDialogWidget> createState() => _VideoCallDialogWidgetState();
}

class _VideoCallDialogWidgetState extends State<VideoCallDialogWidget> {
  late VideoCallDialogModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VideoCallDialogModel());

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
      width: 700.0,
      height: 560.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Flexible(
                child: Container(
                  width: 700.0,
                  height: 560.0,
                  child: custom_widgets.AgoraCallPanel(
                    width: 700.0,
                    height: 560.0,
                    appId: widget.appId!,
                    channelName: widget.channelName!,
                    token: widget.token!,
                    uid: widget.uid!,
                    expiresAt: widget.expiresAt!,
                    serverNow: widget.serverNow!,
                    waitingText: 'Αναμονή για τον ασθενή…',
                    localDisplayName: 'Εσύ',
                    remoteDisplayName: 'Θεραπευόμενος',
                  ),
                ),
              ),
            ],
          ),
        ].divide(SizedBox(height: 20.0)),
      ),
    );
  }
}

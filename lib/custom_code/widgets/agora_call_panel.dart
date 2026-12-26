// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/actions/actions.dart' as action_blocks;
import "package:simple_calendar_i0a8ud/backend/schema/structs/index.dart"
    as simple_calendar_i0a8ud_data_schema;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:file_selector/file_selector.dart' as files;
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

class AgoraCallPanel extends StatefulWidget {
  const AgoraCallPanel({
    super.key,
    this.width,
    this.height,
    required this.appId,
    required this.channelName,
    required this.token,
    required this.uid,
    required this.expiresAt,
    required this.serverNow,
    required this.waitingText,
    this.localDisplayName,
    this.remoteDisplayName,
    this.languageCode,
  });

  final double? width;
  final double? height;
  // Retain the older dialog binding. The waiting copy follows languageCode.
  final String appId, channelName, token, expiresAt, serverNow, waitingText;
  final String? localDisplayName, remoteDisplayName, languageCode;
  final int uid;

  @override
  State<AgoraCallPanel> createState() => _AgoraCallPanelState();
}

class _AgoraCallPanelState extends State<AgoraCallPanel>
    with WidgetsBindingObserver {
  static const _callSurface = Color(0xff1d2930);
  static const _callAccent = Color(0xff2fa39c);
  static const _joinGreen = Color(0xff14804a);
  static const _endRed = Color(0xffbd3444);

  String _t(String greek, String english) {
    final language =
        widget.languageCode?.trim().toLowerCase().split(RegExp('[-_]')).first;
    final useGreek = language == null ||
        language.isEmpty ||
        language == 'el' ||
        language == 'greek';
    return useGreek ? greek : english;
  }

  RtcEngine? _engine;
  RtcEngineEventHandler? _events;
  VideoViewController? _localView, _remoteView;
  final _selfTileKey = GlobalKey();
  int? _remoteUid;
  Timer? _expiryTimer;
  final _elapsed = Stopwatch();
  Duration _remainingAtOpen = Duration.zero;
  Future<void>? _starting, _closing, _operation;
  bool _joined = false, _mic = false, _camera = false;
  bool? _cameraTarget;
  bool _previewReady = false, _joining = false;
  bool _reconnecting = false, _remoteCamera = true, _remoteMuted = false;
  bool _ending = false;
  bool _loadingDevices = false;
  bool _backgroundAvailable = false;
  bool _pickingBackground = false;
  VirtualBackgroundSource? _background;
  String get _backgroundLabel => switch (_background?.backgroundSourceType) {
        BackgroundSourceType.backgroundBlur => _t('Θόλωμα', 'Blur'),
        BackgroundSourceType.backgroundImg =>
          _t('Δική μου φωτογραφία', 'My photo'),
        _ => _t('Χωρίς εφέ', 'No effect'),
      };
  String? _message;
  List<_DevicePicker> _devices = [];
  ModalBottomSheetRoute<void>? _settingsRoute;
  ValueNotifier<int>? _settingsRevision;
  final _clock =
      Stream<int>.periodic(const Duration(seconds: 1), (tick) => tick);

  bool get _mobile =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.android);

  bool _isHumanUid(int uid) => (uid == 1 || uid == 2) && uid != widget.uid;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final end = DateTime.tryParse(widget.expiresAt);
    final now = DateTime.tryParse(widget.serverNow);
    if (end != null && now != null) _remainingAtOpen = end.difference(now);
    _elapsed.start();
    if (_remainingAtOpen <= Duration.zero) {
      _message = _t(
          'Ο χρόνος της συνεδρίας έχει ολοκληρωθεί.', 'The session has ended.');
      return;
    }
    _expiryTimer = Timer(_remainingAtOpen, _expire);
    _starting = _start();
  }

  void _update(VoidCallback change) {
    if (!mounted || _ending) return;
    setState(change);
    _refreshSettings();
  }

  void _refreshSettings() {
    final revision = _settingsRevision;
    if (revision != null) revision.value++;
  }

  Future<void> _start() async {
    var step = 'credentials';
    try {
      if (widget.appId.isEmpty ||
          widget.channelName.isEmpty ||
          widget.token.isEmpty ||
          widget.uid <= 0) {
        throw StateError('Missing call credentials');
      }
      var microphone = true;
      var camera = true;
      if (_mobile) {
        step = 'permissions';
        microphone = (await Permission.microphone.request()).isGranted;
        if (_ending) return;
        camera = (await Permission.camera.request()).isGranted;
      }
      if (_ending) return;
      step = 'initialize';
      final engine = createAgoraRtcEngine();
      _engine = engine;
      await engine.initialize(RtcEngineContext(
        appId: widget.appId,
        channelProfile: ChannelProfileType.channelProfileCommunication,
      ));
      if (_ending) return;
      final events = RtcEngineEventHandler(
        onJoinChannelSuccess: (_, __) => _update(() {
          debugPrint('[AgoraCallPanel] Joined channel');
          _joined = true;
          _joining = false;
        }),
        onUserJoined: (connection, uid, _) => _update(() {
          if (!_isHumanUid(uid)) return;
          if (_remoteUid == uid) return;
          _remoteUid = uid;
          _remoteCamera = true;
          _remoteMuted = false;
          _remoteView = VideoViewController.remote(
            rtcEngine: engine,
            canvas: VideoCanvas(uid: uid),
            connection: connection,
          );
        }),
        onUserOffline: (_, uid, __) => _update(() {
          if (!_isHumanUid(uid) || _remoteUid != uid) return;
          _remoteUid = null;
          _remoteView = null;
          _remoteCamera = true;
          _remoteMuted = false;
        }),
        onUserMuteVideo: (_, uid, muted) => _update(() {
          if (!_isHumanUid(uid)) return;
          if (_remoteUid == uid) _remoteCamera = !muted;
        }),
        onUserMuteAudio: (_, uid, muted) => _update(() {
          if (!_isHumanUid(uid)) return;
          if (_remoteUid == uid) _remoteMuted = muted;
        }),
        onRemoteVideoStateChanged: (_, uid, state, __, ___) => _update(() {
          if (!_isHumanUid(uid) || _remoteUid != uid) return;
          if (state == RemoteVideoState.remoteVideoStateStopped ||
              state == RemoteVideoState.remoteVideoStateFailed) {
            _remoteCamera = false;
          } else if (state == RemoteVideoState.remoteVideoStateDecoding) {
            _remoteCamera = true;
          }
        }),
        onConnectionStateChanged: (_, state, reason) => _update(() {
          _reconnecting =
              state == ConnectionStateType.connectionStateReconnecting;
          if (state == ConnectionStateType.connectionStateFailed) {
            _joining = false;
            _message = _t(
                'Η σύνδεση διακόπηκε. Κλείστε το παράθυρο και δοκιμάστε ξανά.',
                'Connection lost. Close the call and try again.');
            debugPrint('Agora connection failed (${reason.name}).');
          }
        }),
        onRequestToken: (_) {
          if (_elapsed.elapsed >= _remainingAtOpen) {
            _expire();
          } else {
            _update(() {
              _joined = false;
              _message = _t(
                  'Η πρόσβαση έληξε. Κλείστε το παράθυρο και δοκιμάστε ξανά.',
                  'Call access expired. Close the call and try again.');
            });
            unawaited(_end());
          }
        },
        onError: (error, _) => _update(() {
          _message = _t('Παρουσιάστηκε πρόβλημα στη βιντεοκλήση.',
              'Something went wrong with the video call.');
          debugPrint('Agora call error (${error.name}).');
        }),
      );
      _events = events;
      engine.registerEventHandler(events);
      if (_ending) return;
      step = 'enableVideo';
      await engine.enableVideo();
      if (_ending) return;
      await _applyVideoProfile(engine, 'pre');
      if (!kIsWeb) {
        try {
          await engine.setCameraCapturerConfiguration(
            const CameraCapturerConfiguration(
              format: VideoFormat(width: 1280, height: 720, fps: 30),
            ),
          );
        } catch (error) {
          final code =
              error is AgoraRtcException ? error.code : error.runtimeType;
          debugPrint('Agora camera capture profile unavailable ($code).');
        }
        try {
          await engine.setVideoDenoiserOptions(
            enabled: false,
            options: const VideoDenoiserOptions(),
          );
        } catch (error) {
          final code =
              error is AgoraRtcException ? error.code : error.runtimeType;
          debugPrint('Agora video denoiser config unavailable ($code).');
        }
      }
      if (_ending) return;
      step = 'startPreview';
      if (camera) {
        if (kIsWeb) {
          camera = await _tryStartWebPreview(engine);
        } else {
          await engine.startPreview();
        }
      }
      if (_ending) return;
      _update(() {
        _mic = microphone;
        _camera = camera;
        _previewReady = true;
        _localView = VideoViewController(
            rtcEngine: engine, canvas: const VideoCanvas(uid: 0));
      });
    } catch (error) {
      // Raw SDK exceptions can contain request data. Only expose the step and
      // a typed SDK code, or the exception type when the browser throws first.
      final code = error is AgoraRtcException ? error.code : error.runtimeType;
      _update(() {
        _joined = false;
        _mic = false;
        _camera = false;
        _previewReady = false;
        _remoteUid = null;
        _localView = null;
        _remoteView = null;
        _message = _t(
            'Η βιντεοκλήση δεν ξεκίνησε.', 'The video call could not start.');
      });
      debugPrint('Agora call failed ($step: $code).');
      await _release();
    }
  }

  void _joinCall() => _run((engine) async {
        debugPrint('[AgoraCallPanel] Join pressed');
        _update(() => _joining = true);
        try {
          await engine.joinChannel(
            token: widget.token,
            channelId: widget.channelName,
            uid: widget.uid,
            options: ChannelMediaOptions(
              clientRoleType: ClientRoleType.clientRoleBroadcaster,
              autoSubscribeAudio: true,
              autoSubscribeVideo: true,
              publishMicrophoneTrack: _mic,
              publishCameraTrack: _camera,
            ),
          );
        } catch (error) {
          final code =
              error is AgoraRtcException ? error.code : error.runtimeType;
          debugPrint('[AgoraCallPanel] Join failed ($code)');
          _update(() {
            _joining = false;
            _message = _t('Η σύνδεση απέτυχε. Δοκιμάστε ξανά.',
                'Could not connect. Try again.');
          });
        }
      });

  Future<void> _applyVideoProfile(RtcEngine engine, String stage) async {
    try {
      await engine.setVideoEncoderConfiguration(
        kIsWeb
            ? const VideoEncoderConfiguration(
                dimensions: VideoDimensions(width: 1280, height: 720),
                frameRate: 30,
                bitrate: 1800,
              )
            : const VideoEncoderConfiguration(
                dimensions: VideoDimensions(width: 1280, height: 720),
                frameRate: 30,
                bitrate: 1800,
                minBitrate: 600,
                orientationMode: OrientationMode.orientationModeAdaptive,
                degradationPreference: DegradationPreference.maintainBalanced,
              ),
      );
      debugPrint(
          '[AgoraCallPanel] Video profile applied ($stage: 1280x720@30)');
    } catch (error) {
      final code = error is AgoraRtcException ? error.code : error.runtimeType;
      debugPrint('[AgoraCallPanel] Video profile unavailable ($stage: $code).');
    }
  }

  Future<bool> _tryStartWebPreview(RtcEngine engine) async {
    try {
      await engine.startPreview();
      if (!_ending) {
        await _applyVideoProfile(engine, 'post');
      }
      return true;
    } catch (_) {
      await _stopPreviewSafely(engine);
      _update(() => _message = _t(
          'Η κάμερα δεν άνοιξε. Ελέγξτε την πρόσβαση στον περιηγητή και πατήστε ξανά το εικονίδιο της κάμερας.',
          'The camera could not start. Check your browser permissions and tap the camera icon again.'));
      return false;
    }
  }

  Future<void> _stopPreviewSafely(RtcEngine engine) async {
    try {
      await engine.stopPreview();
    } catch (_) {
      // A failed preview may not have opened a camera track.
    }
  }

  void _expire() {
    if (_ending || !mounted) return;
    setState(() => _message = _t(
        'Ο χρόνος της συνεδρίας έχει ολοκληρωθεί.', 'The session has ended.'));
    unawaited(_end());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        _elapsed.elapsed >= _remainingAtOpen) {
      _expire();
    }
  }

  Future<void> _release() async {
    final engine = _engine;
    final events = _events;
    _engine = null;
    _events = null;
    if (engine == null) return;
    try {
      if (events != null) engine.unregisterEventHandler(events);
      await engine.leaveChannel();
    } catch (_) {
      // Initialization may have stopped before joining.
    } finally {
      try {
        await engine.release();
      } catch (_) {
        // The SDK may have failed during initialization.
      }
    }
  }

  Future<void> _end() {
    final closing = _closing;
    if (closing != null) return closing;
    if (mounted) {
      setState(() => _ending = true);
    } else {
      _ending = true;
    }
    _expiryTimer?.cancel();
    _dismissSettings();
    return _closing = _finish();
  }

  Future<void> _finish() async {
    await _starting;
    await _operation;
    await _release();
  }

  Future<void> _leave() async {
    debugPrint('[AgoraCallPanel] Close or leave pressed');
    await _end();
    if (!mounted) return;
    if (ModalRoute.of(context)?.isCurrent == true) {
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    debugPrint(
        '[AgoraCallPanel] Widget disposed (joining=$_joining, joined=$_joined, ending=$_ending)');
    WidgetsBinding.instance.removeObserver(this);
    _ending = true;
    _expiryTimer?.cancel();
    if (_settingsRoute?.isActive == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _dismissSettings());
    }
    unawaited(_closing ?? _finish());
    super.dispose();
  }

  void _run(Future<void> Function(RtcEngine) action) {
    final engine = _engine;
    if (_operation != null ||
        _ending ||
        !_previewReady ||
        _joining ||
        engine == null) return;
    _update(() => _message = null);
    _operation = _runDeviceAction(engine, action);
    _refreshSettings();
  }

  Future<void> _runDeviceAction(
      RtcEngine engine, Future<void> Function(RtcEngine) action) async {
    try {
      await action(engine);
    } catch (_) {
      _update(() => _message = _t(
          'Η ρύθμιση δεν είναι διαθέσιμη σε αυτή τη συσκευή.',
          'This setting is unavailable on this device.'));
    } finally {
      _operation = null;
      _refreshSettings();
    }
  }

  void _toggleMic() => _run((engine) async {
        final enable = !_mic;
        if (enable &&
            _mobile &&
            !(await Permission.microphone.request()).isGranted) {
          _update(() => _message = _t(
              'Επιτρέψτε την πρόσβαση στο μικρόφωνο από τις ρυθμίσεις.',
              'Allow microphone access in your settings.'));
          return;
        }
        if (_ending) return;
        if (_joined) {
          await engine.updateChannelMediaOptions(
              ChannelMediaOptions(publishMicrophoneTrack: enable));
        }
        _update(() => _mic = enable);
      });

  void _toggleCamera() => _run((engine) async {
        final enable = !_camera;
        _update(() => _cameraTarget = enable);
        try {
          await _setCameraEnabled(engine, enable);
        } finally {
          _update(() => _cameraTarget = null);
        }
      });

  Future<void> _setCameraEnabled(RtcEngine engine, bool enable) async {
    if (enable && _mobile && !(await Permission.camera.request()).isGranted) {
      _update(() => _message = _t(
          'Επιτρέψτε την πρόσβαση στην κάμερα από τις ρυθμίσεις.',
          'Allow camera access in your settings.'));
      return;
    }
    if (_ending) return;
    if (enable && _background != null) {
      try {
        await engine.startPreview();
        await _applyBackground(engine, _background);
        if (_ending) return;
        if (_joined) {
          await engine.updateChannelMediaOptions(
            const ChannelMediaOptions(publishCameraTrack: true),
          );
        }
        _update(() => _camera = true);
      } catch (_) {
        await _stopPreviewSafely(engine);
        _update(() => _message = _t(
            'Το φόντο δεν εφαρμόστηκε. Η κάμερα παραμένει κλειστή.',
            'The background could not be applied. The camera is still off.'));
      }
      return;
    }
    if (!_joined) {
      if (enable && kIsWeb && !await _tryStartWebPreview(engine)) return;
      if (enable && !kIsWeb) await engine.startPreview();
      if (!enable) await engine.stopPreview();
      _update(() => _camera = enable);
      return;
    }
    if (kIsWeb && enable) {
      if (!await _tryStartWebPreview(engine) || _ending) return;
      try {
        await engine.updateChannelMediaOptions(
          const ChannelMediaOptions(publishCameraTrack: true),
        );
      } catch (_) {
        await _stopPreviewSafely(engine);
        rethrow;
      }
      _update(() => _camera = true);
      return;
    }
    await engine.updateChannelMediaOptions(
        ChannelMediaOptions(publishCameraTrack: enable));
    _update(() => _camera = enable);
    if (enable) {
      await engine.startPreview();
    } else {
      await engine.stopPreview();
    }
  }

  Future<void> _applyBackground(
      RtcEngine engine, VirtualBackgroundSource? source) {
    return engine.enableVirtualBackground(
      enabled: source != null,
      backgroundSource: source ?? VirtualBackgroundSource(),
      segproperty: SegmentationProperty(),
    );
  }

  Future<bool> _setBackground(
    RtcEngine engine,
    VirtualBackgroundSource? source, {
    Future<void> Function()? switchCamera,
  }) async {
    final wasSending = _joined && _camera;
    if (wasSending) {
      await engine.updateChannelMediaOptions(
        const ChannelMediaOptions(publishCameraTrack: false),
      );
    }
    try {
      if (_ending) return false;
      if (switchCamera != null) await switchCamera();
      if (_ending) return false;
      await _applyBackground(engine, source);
      _update(() => _background = source);
      if (wasSending && !_ending) {
        await engine.updateChannelMediaOptions(
          const ChannelMediaOptions(publishCameraTrack: true),
        );
      }
      return !_ending;
    } catch (_) {
      await _stopPreviewSafely(engine);
      _update(() {
        _camera = false;
        _message = _t('Δεν ήταν δυνατή η αλλαγή φόντου. Η κάμερα έκλεισε.',
            'The background could not be changed. The camera was turned off.');
      });
      return false;
    }
  }

  Future<void> _pickBackgroundPhoto() async {
    if (_pickingBackground || _ending) return;
    final images = files.XTypeGroup(
      label: _t('Εικόνες JPG και PNG', 'JPG and PNG images'),
      extensions: const ['jpg', 'jpeg', 'png'],
      mimeTypes: const ['image/jpeg', 'image/png'],
      uniformTypeIdentifiers: const ['public.jpeg', 'public.png'],
    );
    _update(() => _pickingBackground = true);
    try {
      final photo = await files.openFile(acceptedTypeGroups: [images]);
      if (_ending || photo == null) return;
      final size = await photo.length();
      if (!RegExp(r'\.(jpe?g|png)$', caseSensitive: false)
              .hasMatch(photo.name) ||
          photo.path.isEmpty ||
          size == 0 ||
          size > 10 * 1024 * 1024) {
        throw StateError('Invalid photo');
      }
      final codec = await ui.instantiateImageCodec(await photo.readAsBytes(),
          targetWidth: 32);
      try {
        final frame = await codec.getNextFrame();
        frame.image.dispose();
      } finally {
        codec.dispose();
      }
      if (_ending || !_camera || _settingsRoute?.isCurrent != true) return;
      _run((engine) async {
        await _setBackground(
          engine,
          VirtualBackgroundSource(
            backgroundSourceType: BackgroundSourceType.backgroundImg,
            source: photo.path,
            color: 0x1d2930,
          ),
        );
      });
    } catch (_) {
      _update(() => _message = _t(
          'Επιλέξτε μια έγκυρη εικόνα JPG ή PNG έως 10 MB.',
          'Choose a valid JPG or PNG image up to 10 MB.'));
    } finally {
      _update(() => _pickingBackground = false);
    }
  }

  Future<_DevicePicker> _picker(
      String label,
      Future<Map<String, String>> Function() enumerate,
      Future<String> Function() current,
      Future<void> Function(String) select,
      {bool isCamera = false}) async {
    Map<String, String> devices;
    try {
      devices = await enumerate();
    } catch (_) {
      devices = {};
    }
    String? selected;
    if (devices.isNotEmpty) {
      try {
        selected = await current();
      } catch (_) {
        // Some platforms offer selection but cannot report the current device.
      }
    }
    return _DevicePicker(label, devices, selected, select, isCamera: isCamera);
  }

  void _loadDevices() => _run((engine) async {
        _update(() => _loadingDevices = true);
        try {
          await _enumerateDevices(engine);
          if (!_ending && !kIsWeb) {
            var available = false;
            try {
              available = await engine.isFeatureAvailableOnDevice(
                  FeatureType.videoVirtualBackground);
            } catch (_) {
              // The native SDK can omit virtual backgrounds on some devices.
            }
            _update(() => _backgroundAvailable = available);
          }
        } finally {
          _update(() => _loadingDevices = false);
        }
      });

  Future<void> _enumerateDevices(RtcEngine engine) async {
    final audio = engine.getAudioDeviceManager();
    final video = engine.getVideoDeviceManager();
    final devices = await Future.wait([
      _picker(
          _t('Κάμερα', 'Camera'),
          () async => {
                for (final device in await video.enumerateVideoDevices())
                  if ((device.deviceId ?? '').isNotEmpty)
                    device.deviceId!:
                        device.deviceName ?? _t('Κάμερα', 'Camera'),
              },
          video.getDevice,
          video.setDevice,
          isCamera: true),
      _picker(
          _t('Μικρόφωνο', 'Microphone'),
          () async => {
                for (final device in await audio.enumerateRecordingDevices())
                  if ((device.deviceId ?? '').isNotEmpty)
                    device.deviceId!:
                        device.deviceName ?? _t('Μικρόφωνο', 'Microphone'),
              },
          audio.getRecordingDevice,
          audio.setRecordingDevice),
      _picker(
          _t('Ηχεία / ακουστικά', 'Speakers / headphones'),
          () async => {
                for (final device in await audio.enumeratePlaybackDevices())
                  if ((device.deviceId ?? '').isNotEmpty)
                    device.deviceId!:
                        device.deviceName ?? _t('Έξοδος ήχου', 'Audio output'),
              },
          audio.getPlaybackDevice,
          audio.setPlaybackDevice),
    ]);
    _update(() => _devices = devices);
  }

  String _displayName(String? value, String fallback) {
    final name = value?.trim();
    return name == null || name.isEmpty ? fallback : name;
  }

  Widget _videoTile({
    required String name,
    Widget? video,
    required bool showVideo,
    String? status,
    bool muted = false,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: ColoredBox(
        color: const Color(0xff24343e),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (video != null)
              Positioned.fill(
                key: const ValueKey('video'),
                child: Visibility(
                  visible: showVideo,
                  maintainState: true,
                  child: video,
                ),
              ),
            if (!showVideo)
              Center(
                child: status == null
                    ? Semantics(
                        label: _t('$name, η κάμερα είναι κλειστή',
                            '$name, camera is off'),
                        excludeSemantics: true,
                        child: CircleAvatar(
                          radius: 24,
                          backgroundColor: const Color(0xff395665),
                          foregroundColor: Colors.white,
                          child: Text(
                              String.fromCharCode(name.runes.first)
                                  .toUpperCase(),
                              style: const TextStyle(fontSize: 24)),
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(status,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white70)),
                      ),
              ),
            if (showVideo)
              Positioned(
                left: 8,
                right: 8,
                bottom: 8,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      child: Text(name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 12)),
                    ),
                  ),
                ),
              ),
            if (muted)
              Positioned(
                right: 8,
                top: 8,
                child: Tooltip(
                    message:
                        _t('Το μικρόφωνο είναι κλειστό', 'Microphone is muted'),
                    child: const CircleAvatar(
                        radius: 14,
                        backgroundColor: Colors.black54,
                        child: Icon(Icons.mic_off,
                            size: 15, color: Colors.white))),
              ),
          ],
        ),
      ),
    );
  }

  Widget _videoArea(double width) {
    final local = _localView;
    final selfTile = KeyedSubtree(
      key: _selfTileKey,
      child: _videoTile(
        name: _displayName(widget.localDisplayName, _t('Εσείς', 'You')),
        video: !_ending && local != null
            ? AgoraVideoView(controller: local)
            : null,
        showVideo:
            !_ending && _camera && local != null && _cameraTarget != true,
        status: _cameraTarget == true
            ? _t('Άνοιγμα κάμερας…', 'Turning on camera…')
            : !_previewReady
                ? _t('Προετοιμασία κάμερας…', 'Preparing camera…')
                : null,
        muted: !_mic && _previewReady && !_ending,
      ),
    );
    if (!_joined && !_ending) {
      return Center(child: AspectRatio(aspectRatio: 16 / 9, child: selfTile));
    }
    final remote = _remoteView;
    final remoteTile = _videoTile(
      name: _displayName(
          widget.remoteDisplayName, _t('Συνομιλητής', 'Other participant')),
      video: !_ending && remote != null
          ? AgoraVideoView(key: ValueKey(_remoteUid), controller: remote)
          : null,
      showVideo: !_ending && remote != null && _remoteCamera,
      status: _ending
          ? _t('Η κλήση ολοκληρώθηκε.', 'The call has ended.')
          : remote == null
              ? _t('Αναμονή για τον συνομιλητή…',
                  'Waiting for the other participant…')
              : null,
      muted: !_ending && _remoteUid != null && _remoteMuted,
    );
    final wide = width >= 570;
    return Flex(
      direction: wide ? Axis.horizontal : Axis.vertical,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(flex: 3, child: remoteTile),
        const SizedBox(width: 16, height: 16),
        Expanded(flex: 2, child: selfTile),
      ],
    );
  }

  Future<void> _openSettings() async {
    if (_settingsRoute != null || !_previewReady || _ending) return;
    final navigator = Navigator.of(context);
    final revision = ValueNotifier<int>(0);
    final route = ModalBottomSheetRoute<void>(
      isScrollControlled: true,
      useSafeArea: true,
      capturedThemes:
          InheritedTheme.capture(from: context, to: navigator.context),
      barrierLabel: _t('Κλείσιμο ρυθμίσεων', 'Close settings'),
      constraints: const BoxConstraints(maxWidth: 520),
      builder: (context) => SafeArea(
        top: false,
        child: ValueListenableBuilder<int>(
          valueListenable: revision,
          builder: (context, _, __) => _deviceSettings(context),
        ),
      ),
    );
    _settingsRoute = route;
    _settingsRevision = revision;
    try {
      final closed = navigator.push(route);
      _loadDevices();
      await closed;
      await route.completed;
    } finally {
      _settingsRoute = null;
      _settingsRevision = null;
      revision.dispose();
    }
  }

  void _dismissSettings() {
    final route = _settingsRoute;
    final navigator = route?.navigator;
    if (route != null &&
        route.isActive &&
        navigator != null &&
        navigator.mounted) {
      navigator.removeRoute(route);
    }
  }

  Widget _deviceSettings(BuildContext context) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(children: [
              Expanded(
                  child: Text(_t('Ρυθμίσεις κλήσης', 'Call settings'),
                      style: Theme.of(context).textTheme.titleMedium)),
              IconButton(
                  onPressed: _operation == null ? _loadDevices : null,
                  tooltip: _t('Ανανέωση συσκευών', 'Refresh devices'),
                  icon: const Icon(Icons.refresh)),
              IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  tooltip: _t('Κλείσιμο ρυθμίσεων', 'Close settings'),
                  icon: const Icon(Icons.close)),
            ]),
            if (_loadingDevices) const LinearProgressIndicator(),
            for (final picker in _devices) ...[
              const SizedBox(height: 8),
              Text(picker.label),
              DropdownButton<String>(
                isExpanded: true,
                value: picker.options.containsKey(picker.selected)
                    ? picker.selected
                    : null,
                hint: Text(picker.options.isEmpty
                    ? _t('Προεπιλογή συστήματος', 'System default')
                    : _t('Επιλογή συσκευής', 'Choose a device')),
                items: [
                  for (final entry in picker.options.entries)
                    DropdownMenuItem(
                        value: entry.key,
                        child:
                            Text(entry.value, overflow: TextOverflow.ellipsis)),
                ],
                onChanged: picker.options.isEmpty || _operation != null
                    ? null
                    : (value) {
                        if (value == null) return;
                        _run((engine) async {
                          if (picker.isCamera &&
                              _camera &&
                              _background != null) {
                            final applied = await _setBackground(
                              engine,
                              _background,
                              switchCamera: () => picker.select(value),
                            );
                            if (!applied) return;
                          } else {
                            await picker.select(value);
                          }
                          _update(() => picker.selected = value);
                        });
                      },
              ),
            ],
            const Divider(height: 24),
            Text(_t('Φόντο βίντεο', 'Video background'),
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            if (!_backgroundAvailable)
              Text(kIsWeb
                  ? _t(
                      'Τα εφέ φόντου δεν είναι ακόμη διαθέσιμα στον περιηγητή.',
                      'Background effects are not yet available in the browser.')
                  : _t('Τα εφέ φόντου δεν είναι διαθέσιμα σε αυτή τη συσκευή.',
                      'Background effects are unavailable on this device.'))
            else ...[
              Text(_camera
                  ? _backgroundLabel
                  : _t('Ανοίξτε την κάμερα για να επιλέξετε φόντο.',
                      'Turn on your camera to choose a background.')),
              Wrap(spacing: 6, children: [
                TextButton(
                  onPressed:
                      _camera && _operation == null && _background != null
                          ? () => _run((engine) async {
                                await _setBackground(engine, null);
                              })
                          : null,
                  child: Text(_t('Χωρίς εφέ', 'No effect')),
                ),
                TextButton(
                  onPressed: _camera &&
                          _operation == null &&
                          _background?.backgroundSourceType !=
                              BackgroundSourceType.backgroundBlur
                      ? () => _run((engine) async {
                            await _setBackground(
                              engine,
                              VirtualBackgroundSource(
                                backgroundSourceType:
                                    BackgroundSourceType.backgroundBlur,
                                blurDegree: BackgroundBlurDegree.blurDegreeHigh,
                              ),
                            );
                          })
                      : null,
                  child: Text(_t('Θόλωμα', 'Blur')),
                ),
                TextButton(
                  onPressed:
                      _camera && _operation == null && !_pickingBackground
                          ? _pickBackgroundPhoto
                          : null,
                  child: Text(_t('Δική μου φωτογραφία', 'My photo')),
                ),
              ]),
            ],
            if (_message case final message?) Text(message),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final viewport = MediaQuery.sizeOf(context);
    final padding = MediaQuery.paddingOf(context);
    return LayoutBuilder(builder: (context, constraints) {
      // The dialog supplies the actual available size. The viewport budget
      // also leaves space for its title and padding in short windows.
      final viewportWidth =
          math.max(0.0, viewport.width - padding.horizontal - 32);
      final viewportHeight =
          math.max(0.0, viewport.height - padding.vertical - 112);
      final width = math.min(
          840.0,
          math.min(
            math.min(constraints.maxWidth, viewportWidth),
            widget.width ?? double.infinity,
          ));
      final preferredHeight =
          width < 570 ? width * 1.25 + 164 : width * 9 / 16 + 180;
      final configuredHeight =
          math.min(preferredHeight, widget.height ?? double.infinity);
      // Keep the same popup size when switching from preview to the call.
      final targetHeight = math.max(500.0, configuredHeight);
      final height = math.min(
        math.min(constraints.maxHeight, viewportHeight),
        targetHeight,
      );
      final contentHeight = math.max(height, width < 570 ? 365.0 : 400.0);
      final panel = SizedBox(
        width: width,
        height: contentHeight,
        child: _buildPanel(width),
      );
      return PopScope<Object?>(
        // Guard the call popup against implicit dismissals. The red button
        // still runs cleanup and closes the route explicitly via _leave().
        canPop: ModalRoute.of(context) is! PopupRoute<dynamic>,
        child: SizedBox(
          width: width,
          height: height,
          child: SingleChildScrollView(
            physics: contentHeight <= height
                ? const NeverScrollableScrollPhysics()
                : null,
            child: panel,
          ),
        ),
      );
    });
  }

  Widget _buildPanel(double width) {
    final ready = _previewReady && !_joining && !_ending && _engine != null;
    final status = _ending
        ? _t('Η κλήση ολοκληρώθηκε', 'Call ended')
        : _reconnecting
            ? _t('Επανασύνδεση…', 'Reconnecting…')
            : _joined
                ? (_remoteUid == null
                    ? _t('Αναμονή', 'Waiting')
                    : _t('Σε εξέλιξη', 'In progress'))
                : _joining
                    ? _t('Σύνδεση…', 'Connecting…')
                    : _t('Προεπισκόπηση', 'Preview');
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: ColoredBox(
        color: _callSurface,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(children: [
            Row(children: [
              Icon(Icons.circle,
                  size: 8,
                  color: _joined && !_ending && !_reconnecting
                      ? _callAccent
                      : Colors.white54),
              const SizedBox(width: 8),
              Expanded(
                  child: Text(status,
                      style: const TextStyle(color: Colors.white))),
              if (_joined && !_ending)
                StreamBuilder<int>(
                  stream: _clock,
                  builder: (_, __) {
                    final remaining = _remainingLabel();
                    return Text(remaining,
                        semanticsLabel: _t('Χρόνος που απομένει: $remaining',
                            'Time remaining: $remaining'),
                        style: const TextStyle(color: Colors.white70));
                  },
                ),
            ]),
            const SizedBox(height: 16),
            Expanded(child: _videoArea(width)),
            if (_message case final message?)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Semantics(
                    liveRegion: true,
                    child: Text(message,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white70))),
              ),
            const SizedBox(height: 26),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              _control(_mic ? Icons.mic : Icons.mic_off,
                  _t('Μικρόφωνο', 'Microphone'), ready ? _toggleMic : null,
                  active: _mic),
              _control(
                  _camera ? Icons.videocam : Icons.videocam_off,
                  _t('Κάμερα', 'Camera'),
                  ready && _cameraTarget == null ? _toggleCamera : null,
                  active: _camera),
              _control(Icons.settings, _t('Ρυθμίσεις', 'Settings'),
                  ready ? _openSettings : null),
              _control(
                  Icons.call_end,
                  _joined ? _t('Αποχώρηση', 'Leave') : _t('Κλείσιμο', 'Close'),
                  _leave,
                  danger: true),
            ]),
            if (!_joined && !_ending)
              Padding(
                padding: const EdgeInsets.only(top: 14),
                child: FilledButton(
                  onPressed: ready ? _joinCall : null,
                  style: FilledButton.styleFrom(
                    backgroundColor: _joinGreen,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: const Color(0xff315f49),
                    disabledForegroundColor: const Color(0xffe0eee6),
                  ),
                  child: Text(_t('Συμμετοχή στην κλήση', 'Join call')),
                ),
              ),
          ]),
        ),
      ),
    );
  }

  String _remainingLabel() {
    final seconds =
        math.max(0, (_remainingAtOpen - _elapsed.elapsed).inSeconds);
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainder = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remainder';
  }

  Widget _control(IconData icon, String label, VoidCallback? onPressed,
      {bool? active, bool danger = false}) {
    return Flexible(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Semantics(
          toggled: active,
          child: Material(
            color: danger ? _endRed : Colors.white,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: SizedBox.square(
              dimension: 44,
              child: IconButton(
                onPressed: onPressed,
                tooltip: label,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  disabledBackgroundColor: Colors.transparent,
                  shape: const CircleBorder(),
                ),
                icon: Icon(icon,
                    size: 22,
                    color: danger
                        ? Colors.white
                        : onPressed == null
                            ? Colors.black38
                            : _callSurface),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white70, fontSize: 11)),
      ]),
    );
  }
}

class _DevicePicker {
  _DevicePicker(this.label, this.options, this.selected, this.select,
      {required this.isCamera});

  final String label;
  final Map<String, String> options;
  String? selected;
  final Future<void> Function(String) select;
  final bool isCamera;
}

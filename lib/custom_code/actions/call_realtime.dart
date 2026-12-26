// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/actions/actions.dart' as action_blocks;
import "package:simple_calendar_i0a8ud/backend/schema/structs/index.dart"
    as simple_calendar_i0a8ud_data_schema;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

_CallRealtime? _activeCallRealtime;
int _callRealtimeRevision = 0;

Future<void> callRealtime(
  BuildContext context,
  String? operation,
  String? socketUrl,
  String? accessToken,
  Future Function(String eventType)? onEvent,
) async {
  if (operation == 'stopAll' || operation == 'stop') {
    final active = _activeCallRealtime;
    if (operation == 'stopAll' || identical(active?.owner, context)) {
      ++_callRealtimeRevision;
      _activeCallRealtime = null;
      await active?.stop();
    }
    return;
  }
  if (operation != 'start') throw ArgumentError('Unknown call operation');
  final rawUrl = socketUrl?.trim() ?? '';
  final token = accessToken?.trim() ?? '';
  if (rawUrl.isEmpty || token.isEmpty || onEvent == null) {
    throw ArgumentError(
        'Starting calls requires a socket URL, access token, and event callback');
  }
  final parsedRaw = Uri.parse(rawUrl);
  final envWs =
      FFDevEnvironmentValues().wsBaseUrl.trim().replaceAll(RegExp(r'/+$'), '');
  final url = envWs.isNotEmpty ? '$envWs${parsedRaw.path}' : rawUrl;
  final uri = Uri.parse(url);
  if (!['wss', 'ws'].contains(uri.scheme) ||
      uri.host.isEmpty ||
      uri.hasQuery ||
      uri.hasFragment ||
      uri.userInfo.isNotEmpty) {
    throw ArgumentError(
        'Use a WebSocket URL without credentials or query parameters');
  }
  final previous = _activeCallRealtime;
  final revision = ++_callRealtimeRevision;
  _activeCallRealtime = null;
  await previous?.stop();
  if (!context.mounted || revision != _callRealtimeRevision) return;
  final active = _CallRealtime(context, uri, token, onEvent);
  _activeCallRealtime = active;
  active.start(); // Return now; never await the lifetime of a socket.
}

class _CallRealtime with WidgetsBindingObserver {
  _CallRealtime(this.owner, this.uri, this.accessToken, this.onEvent)
      : route = ModalRoute.of(owner);

  final BuildContext owner;
  final ModalRoute<dynamic>? route;
  final Uri uri;
  final String accessToken;
  final Future Function(String eventType) onEvent;
  WebSocketChannel? _channel;
  StreamSubscription<dynamic>? _subscription;
  Timer? _reconnect;
  Timer? _readyTimeout;
  Timer? _staleTimeout;
  int _generation = 0;
  int _attempt = 0;
  bool _stopped = false;
  bool _background = false;
  bool _authBlocked = false;
  bool _refreshRunning = false;
  bool _refreshRequested = false;

  bool get _visible => !_stopped && owner.mounted && (route?.isCurrent ?? true);
  bool get _mounted => !_stopped && owner.mounted;

  void start() {
    WidgetsBinding.instance.addObserver(this);
    _background = WidgetsBinding.instance.lifecycleState != null &&
        WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed;
    if (!_background) unawaited(_connect());
  }

  Future<void> _emit(String eventType) async {
    final allowBehindDialog = eventType == 'auth_required' ||
        eventType == 'unavailable' ||
        eventType == 'refresh';
    if (allowBehindDialog ? !_mounted : !_visible) return;
    try {
      await onEvent(eventType);
    } catch (_) {
      // UI/API errors are handled by the caller; never print credentials.
    }
  }

  Future<void> _requestRefresh() async {
    if (!_mounted || _background) return;
    _refreshRequested = true;
    if (_refreshRunning) return;
    _refreshRunning = true;
    try {
      do {
        _refreshRequested = false;
        await _emit('refresh');
      } while (_refreshRequested && _mounted && !_background);
    } finally {
      _refreshRunning = false;
    }
  }

  Future<void> _connect() async {
    if (_stopped ||
        _background ||
        _authBlocked ||
        !owner.mounted ||
        _channel != null) return;
    final generation = ++_generation;
    await _emit('connecting');
    if (_stopped || _background || generation != _generation) return;
    late final WebSocketChannel channel;
    try {
      channel = WebSocketChannel.connect(uri);
    } catch (_) {
      await _emit('offline');
      if (!_stopped && !_background && generation == _generation) {
        _reconnect =
            Timer(const Duration(seconds: 3), () => unawaited(_connect()));
      }
      return;
    }
    _channel = channel;
    _subscription = channel.stream.listen(
      (frame) => unawaited(_frame(channel, generation, frame)),
      onError: (Object error) => unawaited(_closed(channel, generation)),
      onDone: () => unawaited(_closed(channel, generation)),
      cancelOnError: true,
    );
    try {
      await channel.ready.timeout(const Duration(seconds: 10));
      if (generation != _generation || _stopped || _background) return;
      channel.sink.add(
          jsonEncode({'type': 'authenticate', 'access_token': accessToken}));
      _readyTimeout = Timer(const Duration(seconds: 10),
          () => unawaited(_closed(channel, generation)));
    } catch (_) {
      await _closed(channel, generation);
    }
  }

  Future<void> _frame(
      WebSocketChannel channel, int generation, dynamic frame) async {
    if (generation != _generation || _stopped) return;
    try {
      final event = jsonDecode(frame as String) as Map<String, dynamic>;
      _staleTimeout?.cancel();
      _staleTimeout = Timer(const Duration(seconds: 65),
          () => unawaited(_closed(channel, generation)));
      switch (event['type']) {
        case 'calls.ready':
          _readyTimeout?.cancel();
          _attempt = 0;
          await _emit('connected');
          await _requestRefresh();
          break;
        case 'calls.changed':
          await _requestRefresh();
          break;
        case 'calls.ping':
          channel.sink.add(jsonEncode({'type': 'ping'}));
          // Safety catch-up if a best-effort Redis hint was lost.
          await _requestRefresh();
          break;
      }
    } catch (_) {
      await _closed(channel, generation);
    }
  }

  Future<void> _closed(WebSocketChannel channel, int generation) async {
    if (generation != _generation || _stopped) return;
    final code = channel.closeCode;
    await _dropConnection();
    if (_stopped || _background || !owner.mounted) return;
    if (code == 4401) {
      _authBlocked = true;
      await _emit(
          'auth_required'); // Refresh via existing login flow, then start again.
      return;
    }
    if (code == 4404) {
      await _emit('unavailable');
      await stop();
      return;
    }
    if (code == 4400 || code == 4403) {
      _authBlocked = true;
      await _emit('configuration_error');
      return;
    }
    await _emit('offline');
    // Some network paths omit the socket close status. The existing HTTP
    // callback can still handle 401/404 using authoritative API responses.
    await _requestRefresh();
    if (_stopped || _background) return;
    final seconds = min(30, pow(2, min(_attempt++, 5)).toInt());
    _reconnect = Timer(
        Duration(milliseconds: seconds * 1000 + Random().nextInt(500)),
        () => unawaited(_connect()));
  }

  Future<void> _dropConnection() async {
    ++_generation;
    _reconnect?.cancel();
    _readyTimeout?.cancel();
    _staleTimeout?.cancel();
    final subscription = _subscription;
    final channel = _channel;
    _subscription = null;
    _channel = null;
    await subscription?.cancel();
    try {
      await channel?.sink.close().timeout(const Duration(seconds: 2));
    } catch (_) {}
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _background = state != AppLifecycleState.resumed;
    if (_background) {
      unawaited(_dropConnection());
    } else {
      unawaited(_connect());
    }
  }

  Future<void> stop() async {
    if (_stopped) return;
    _stopped = true;
    WidgetsBinding.instance.removeObserver(this);
    await _dropConnection();
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!

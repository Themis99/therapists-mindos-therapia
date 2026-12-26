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
import 'package:web_socket_channel/web_socket_channel.dart';

_ChatRealtime? _activeChatRealtime;
int _chatRealtimeRevision = 0;

Future chatRealtime(
  BuildContext context,
  String? operation,
  String? socketUrl,
  String? accessToken,
  Future Function(String eventType)? onEvent,
) async {
  // Add your function code here!
  if (operation == 'stopAll' || operation == 'stop') {
    final active = _activeChatRealtime;

    if (operation == 'stopAll' || identical(active?.owner, context)) {
      ++_chatRealtimeRevision;
      _activeChatRealtime = null;
      await active?.stop();
    }
    return;
  }

  if (operation != 'start') {
    throw ArgumentError('Unknown chat operation');
  }

  final rawUrl = socketUrl?.trim() ?? '';
  final token = accessToken?.trim() ?? '';

  if (rawUrl.isEmpty || token.isEmpty || onEvent == null) {
    throw ArgumentError(
      'Starting chat requires a socket URL, access token, '
      'and event callback',
    );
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
      'Use a WebSocket URL without credentials '
      'or query parameters',
    );
  }

  final previous = _activeChatRealtime;
  final revision = ++_chatRealtimeRevision;

  _activeChatRealtime = null;
  await previous?.stop();

  if (!context.mounted || revision != _chatRealtimeRevision) {
    return;
  }

  final active = _ChatRealtime(
    context,
    uri,
    token,
    onEvent,
  );

  _activeChatRealtime = active;
  active.start();
}

class _ChatRealtime with WidgetsBindingObserver {
  _ChatRealtime(
    this.owner,
    this.uri,
    this.accessToken,
    this.onEvent,
  ) : route = ModalRoute.of(owner);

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

  void start() {
    WidgetsBinding.instance.addObserver(this);

    final state = WidgetsBinding.instance.lifecycleState;
    _background = state != null && state != AppLifecycleState.resumed;

    if (!_background) {
      unawaited(_connect());
    }
  }

  Future<void> _emit(String eventType) async {
    if (!_visible) return;

    try {
      await onEvent(eventType);
    } catch (_) {
      // The calling FlutterFlow flow handles API/UI errors.
    }
  }

  Future<void> _requestRefresh() async {
    if (!_visible || _background) return;

    _refreshRequested = true;
    if (_refreshRunning) return;

    _refreshRunning = true;

    try {
      do {
        _refreshRequested = false;
        await _emit('refresh');
      } while (_refreshRequested && _visible && !_background);
    } finally {
      _refreshRunning = false;
    }
  }

  Future<void> _connect() async {
    if (_stopped ||
        _background ||
        _authBlocked ||
        !owner.mounted ||
        _channel != null) {
      return;
    }

    final generation = ++_generation;
    await _emit('connecting');

    if (_stopped || _background || generation != _generation) {
      return;
    }

    late final WebSocketChannel channel;

    try {
      channel = WebSocketChannel.connect(uri);
    } catch (_) {
      await _emit('offline');

      if (!_stopped && !_background && generation == _generation) {
        _reconnect = Timer(
          const Duration(seconds: 3),
          () => unawaited(_connect()),
        );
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
      await channel.ready.timeout(
        const Duration(seconds: 10),
      );

      if (generation != _generation || _stopped || _background) {
        return;
      }

      channel.sink.add(jsonEncode({
        'type': 'authenticate',
        'access_token': accessToken,
      }));

      _readyTimeout = Timer(
        const Duration(seconds: 10),
        () => unawaited(_closed(channel, generation)),
      );
    } catch (_) {
      await _closed(channel, generation);
    }
  }

  Future<void> _frame(
    WebSocketChannel channel,
    int generation,
    dynamic frame,
  ) async {
    if (generation != _generation || _stopped) return;

    try {
      final event = jsonDecode(frame as String) as Map<String, dynamic>;

      _staleTimeout?.cancel();
      _staleTimeout = Timer(
        const Duration(seconds: 65),
        () => unawaited(_closed(channel, generation)),
      );

      switch (event['type']) {
        case 'chat.ready':
          _readyTimeout?.cancel();
          _attempt = 0;
          await _emit('connected');
          await _requestRefresh();
          break;

        case 'chat.messages_changed':
          await _requestRefresh();
          break;

        case 'chat.ping':
          channel.sink.add(jsonEncode({'type': 'ping'}));
          await _requestRefresh();
          break;
      }
    } catch (_) {
      await _closed(channel, generation);
    }
  }

  Future<void> _closed(
    WebSocketChannel channel,
    int generation,
  ) async {
    if (generation != _generation || _stopped) return;

    final code = channel.closeCode;
    await _dropConnection();

    if (_stopped || _background || !owner.mounted) return;

    if (code == 4401) {
      _authBlocked = true;
      await _emit('auth_required');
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

    // HTTP also detects expired logins and unavailable pairs
    // when a network connection loses the socket close code.
    await _requestRefresh();

    if (_stopped || _background) return;

    final seconds = min(
      30,
      pow(2, min(_attempt++, 5)).toInt(),
    );

    _reconnect = Timer(
      Duration(
        milliseconds: seconds * 1000 + Random().nextInt(500),
      ),
      () => unawaited(_connect()),
    );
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
      await channel?.sink.close().timeout(
            const Duration(seconds: 2),
          );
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

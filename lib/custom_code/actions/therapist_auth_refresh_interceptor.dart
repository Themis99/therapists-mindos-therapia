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
import 'package:http/http.dart' as http;
import '/auth/custom_auth/auth_util.dart';
import 'package:ff_commons/api_requests/api_interceptor.dart';

class TherapistAuthRefreshInterceptor extends FFApiInterceptor {
  // For the Patient app, replace '/api/therapist-auth/token/refresh/' with:
  // '/api/auth/token/refresh/'
  static Uri get _refreshUrl {
    final base = FFDevEnvironmentValues()
        .apiBaseUrl
        .trim()
        .replaceAll(RegExp(r'/+$'), '');
    final resolvedBase =
        base.isNotEmpty ? base : 'https://therapyplatform.onrender.com';
    return Uri.parse('$resolvedBase/api/therapist-auth/token/refresh/');
  }

  static Future<bool>? _refreshFuture;
  static String? _refreshTokenInFlight;
  static DateTime? _lastRefreshSucceededAt;
  static bool _signOutScheduled = false;
  static final Object _retryZoneKey = Object();

  @override
  Future<ApiCallOptions> onRequest({
    required ApiCallOptions options,
  }) async {
    // Clone so options.headers is guaranteed mutable.
    final nextOptions = options.clone();

    final accessToken = _readAccessToken();
    final refreshToken = _readRefreshToken();

    // Refresh proactively before sending an expired token (e.g. after reopening app).
    if (Zone.current[_retryZoneKey] != true &&
        _expiresSoon(accessToken) &&
        refreshToken.isNotEmpty) {
      await _refreshSession();
    }

    // Replace any stale header supplied by an API-group or page variable.
    nextOptions.headers.removeWhere(
      (key, value) => key.toLowerCase() == 'authorization',
    );
    final freshToken = _readAccessToken();
    if (freshToken.isNotEmpty) {
      nextOptions.headers['Authorization'] = 'Bearer $freshToken';
    }
    return nextOptions;
  }

  @override
  Future<ApiCallResponse> onResponse({
    required ApiCallResponse response,
    required Future<ApiCallResponse> Function() retryFn,
  }) async {
    if (response.statusCode != 401 || Zone.current[_retryZoneKey] == true) {
      return response;
    }

    // If a sibling parallel request just refreshed the token moments ago, retry directly.
    final recentlyRefreshed = _lastRefreshSucceededAt != null &&
        DateTime.now().difference(_lastRefreshSucceededAt!) <
            const Duration(seconds: 3) &&
        _readAccessToken().isNotEmpty &&
        !_expiresSoon(_readAccessToken());

    if (!recentlyRefreshed && !await _refreshSession()) {
      return response;
    }

    try {
      // Limit this request to one retry, even if retryFn runs interceptors again.
      return await runZoned<Future<ApiCallResponse>>(
        () => retryFn(),
        zoneValues: {_retryZoneKey: true},
      );
    } catch (_) {
      // A failed retry must not escape as an unhandled widget exception.
      return response;
    }
  }

  static String _readAccessToken() {
    final appToken = FFAppState().accessToken;
    if (appToken.isNotEmpty) {
      return appToken;
    }
    return currentAuthenticationToken ?? '';
  }

  static String _readRefreshToken() {
    final appRefresh = FFAppState().refreshToken;
    if (appRefresh.isNotEmpty) {
      return appRefresh;
    }
    return currentAuthRefreshToken ?? '';
  }

  static Future<bool> _refreshSession() async {
    final refreshToken = _readRefreshToken();
    if (refreshToken.isEmpty) {
      // A 401 with no refresh token anywhere cannot recover -> sign out cleanly.
      _forceSignOut();
      return false;
    }

    final running = _refreshFuture;
    if (running != null && _refreshTokenInFlight == refreshToken) {
      return await running;
    }

    final task = _performRefresh(refreshToken);
    _refreshFuture = task;
    _refreshTokenInFlight = refreshToken;
    try {
      return await task;
    } finally {
      if (identical(_refreshFuture, task)) {
        _refreshFuture = null;
        _refreshTokenInFlight = null;
      }
    }
  }

  static Future<bool> _performRefresh(String refreshToken) async {
    try {
      // Direct HTTP bypasses FlutterFlow interceptors and prevents recursion.
      final result = await http
          .post(
            _refreshUrl,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'refresh': refreshToken}),
          )
          .timeout(const Duration(seconds: 30));

      // Ignore an old response after logout or a login to a different session.
      if (_readRefreshToken() != refreshToken) {
        return false;
      }

      if (result.statusCode == 200) {
        final data = jsonDecode(result.body);
        if (data is! Map) {
          return false;
        }
        final token = data['access'];
        if (token is! String || token.isEmpty) {
          return false;
        }

        final expSeconds = _decodeExpSeconds(token);
        final expiration = expSeconds != null
            ? DateTime.fromMillisecondsSinceEpoch(expSeconds * 1000)
            : DateTime.now().add(const Duration(minutes: 55));

        // Keep FFAppState and FlutterFlow Custom Auth in sync.
        FFAppState().accessToken = token;
        FFAppState().refreshToken = refreshToken;
        if (loggedIn) {
          authManager.updateAuthUserData(
            authenticationToken: token,
            refreshToken: refreshToken,
            tokenExpiration: expiration,
          );
        }
        _lastRefreshSucceededAt = DateTime.now();
        return true;
      }

      if (result.statusCode == 401 || result.statusCode == 403) {
        // Refresh token expired (24h) or account rejected/deleted -> sign out.
        _forceSignOut();
      }
      // Keep the session on server errors (5xx), rate limits (429), or downtime.
      return false;
    } catch (_) {
      // Network, timeout and invalid-JSON errors must not wipe the session.
      return false;
    }
  }

  static void _forceSignOut() {
    FFAppState().accessToken = '';
    FFAppState().refreshToken = '';
    _lastRefreshSucceededAt = null;

    if (_signOutScheduled) {
      return;
    }
    _signOutScheduled = true;

    // Defer until after the current frame so signOut never throws mid-build.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        if (loggedIn) {
          await authManager.signOut();
        }
      } catch (_) {
        // Already signed out or navigator unavailable.
      } finally {
        _signOutScheduled = false;
      }
    });
  }

  static int? _decodeExpSeconds(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) {
        return null;
      }
      final payload = jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      );
      if (payload is! Map) {
        return null;
      }
      final expiry = payload['exp'];
      return expiry is num ? expiry.toInt() : null;
    } catch (_) {
      return null;
    }
  }

  static bool _expiresSoon(String token) {
    final expiry = _decodeExpSeconds(token);
    if (expiry == null) {
      return true;
    }
    final nowSeconds = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    // JWT decoding is only for scheduling; Django validates the signature.
    return expiry <= nowSeconds + 30;
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!

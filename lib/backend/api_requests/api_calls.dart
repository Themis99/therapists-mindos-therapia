import 'dart:convert';
import '../schema/structs/index.dart';
import "package:simple_calendar_i0a8ud/backend/schema/structs/index.dart"
    as simple_calendar_i0a8ud_data_schema;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color, DateTimeRange;
// Redundant when the data-type schema export already re-exports it.
// ignore: unnecessary_import
import 'package:from_css_color/from_css_color.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_commons/api_requests/api_manager.dart';
import 'interceptors.dart';


export 'package:ff_commons/api_requests/api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start therapistAI Group Code

class TherapistAIGroup {
  static String getBaseUrl({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    return '${apiBaseUrl}';
  }

  static Map<String, String> headers = {
    'Authorization': 'Bearer [jwt]',
    'Accept-Language': '[language_code]',
  };
  static GetPastAnalysisCall getPastAnalysisCall = GetPastAnalysisCall();
  static GetBotDirectiveCall getBotDirectiveCall = GetBotDirectiveCall();
  static DeleteAnalysisCall deleteAnalysisCall = DeleteAnalysisCall();
  static RunAIAnalysisCall runAIAnalysisCall = RunAIAnalysisCall();
  static ApproveBotDirectiveCall approveBotDirectiveCall =
      ApproveBotDirectiveCall();

  static final interceptors = [
    TherapistAuthRefreshInterceptor(),
  ];
}

class GetPastAnalysisCall {
  Future<ApiCallResponse> call({
    int? patientId,
    String? transcriptionId = '',
    String? offset = '0',
    String? limit = '20',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistAIGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getPastAnalysis',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/patients/${patientId}/calls/${transcriptionId}/analyses/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'offset': offset,
          'limit': limit,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistAIGroup.interceptors,
    );
  }
}

class GetBotDirectiveCall {
  Future<ApiCallResponse> call({
    int? patientId,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistAIGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getBotDirective',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/patients/${patientId}/bot-directive/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistAIGroup.interceptors,
    );
  }

  dynamic directiveText(dynamic response) => getJsonField(
        response,
        r'''$.data.directive_text''',
      );
}

class DeleteAnalysisCall {
  Future<ApiCallResponse> call({
    int? patientId,
    String? analysisId = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistAIGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'deleteAnalysis',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/patients/${patientId}/analyses/${analysisId}/',
        callType: ApiCallType.DELETE,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistAIGroup.interceptors,
    );
  }
}

class RunAIAnalysisCall {
  Future<ApiCallResponse> call({
    int? patientId,
    String? transcriptionId = '',
    String? customInstructions = '',
    bool? includeTherapistNotes,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistAIGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "custom_instructions": ${customInstructions == null ? 'null' : '"${escapeStringForJson(customInstructions)}"'},
  "include_therapist_notes": ${includeTherapistNotes}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'runAIAnalysis',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/patients/${patientId}/calls/${transcriptionId}/analyses/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistAIGroup.interceptors,
    );
  }
}

class ApproveBotDirectiveCall {
  Future<ApiCallResponse> call({
    int? patientId,
    String? directiveText = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistAIGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "directive_text": ${directiveText == null ? 'null' : '"${escapeStringForJson(directiveText)}"'}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'approveBotDirective',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/patients/${patientId}/bot-directive/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistAIGroup.interceptors,
    );
  }
}

/// End therapistAI Group Code

/// Start main Group Code

class MainGroup {
  static String getBaseUrl({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    return '${apiBaseUrl}';
  }

  static Map<String, String> headers = {
    'Authorization': 'Bearer [jwt]',
    'Accept-Language': '[language_code]',
  };
  static SendTherapistSupportCall sendTherapistSupportCall =
      SendTherapistSupportCall();
  static SendTherapistChatMessageCall sendTherapistChatMessageCall =
      SendTherapistChatMessageCall();
  static GetTherapistChatMessagesCall getTherapistChatMessagesCall =
      GetTherapistChatMessagesCall();
  static MarkPatientChatReadCall markPatientChatReadCall =
      MarkPatientChatReadCall();
}

class SendTherapistSupportCall {
  Future<ApiCallResponse> call({
    String? title = '',
    String? body = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = MainGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "title": ${title == null ? 'null' : '"${escapeStringForJson(title)}"'},
  "body": ${body == null ? 'null' : '"${escapeStringForJson(body)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SendTherapistSupport',
      apiUrl: '${baseUrl}/api/therapist/support/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Accept-Language': '${languageCode}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic succcessMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class SendTherapistChatMessageCall {
  Future<ApiCallResponse> call({
    int? patientId,
    String? text = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = MainGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "text": ${text == null ? 'null' : '"${escapeStringForJson(text)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SendTherapistChatMessage',
      apiUrl: '${baseUrl}/api/chat/therapist/patients/${patientId}/messages/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Accept-Language': '${languageCode}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  dynamic error(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
}

class GetTherapistChatMessagesCall {
  Future<ApiCallResponse> call({
    String? patientId = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = MainGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GetTherapistChatMessages',
      apiUrl: '${baseUrl}/api/chat/therapist/patients/${patientId}/messages/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Accept-Language': '${languageCode}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class MarkPatientChatReadCall {
  Future<ApiCallResponse> call({
    int? patientId,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = MainGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'MarkPatientChatRead',
      apiUrl:
          '${baseUrl}/api/chat/therapist/patients/${patientId}/messages/read/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Accept-Language': '${languageCode}',
      },
      params: {},
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End main Group Code

/// Start schedule Group Code

class ScheduleGroup {
  static String getBaseUrl({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    return '${apiBaseUrl}';
  }

  static Map<String, String> headers = {
    'Authorization': 'Bearer [jwt]',
    'Accept-Language': '[language_code]',
  };
  static GetTherapistNewMatchesCall getTherapistNewMatchesCall =
      GetTherapistNewMatchesCall();
  static GetTherapistVideoTestRoomCall getTherapistVideoTestRoomCall =
      GetTherapistVideoTestRoomCall();
  static GetTherapistSessionsCall getTherapistSessionsCall =
      GetTherapistSessionsCall();
  static GetTherapistSessionDetailCall getTherapistSessionDetailCall =
      GetTherapistSessionDetailCall();
  static GetTherapistCallTokenCall getTherapistCallTokenCall =
      GetTherapistCallTokenCall();
  static GetTherapistAvailabilityCall getTherapistAvailabilityCall =
      GetTherapistAvailabilityCall();
  static SaveTherapistAvailabilityCall saveTherapistAvailabilityCall =
      SaveTherapistAvailabilityCall();
  static GetTherapistClosuresCall getTherapistClosuresCall =
      GetTherapistClosuresCall();
  static PreviewTherapistClosureImpactCall previewTherapistClosureImpactCall =
      PreviewTherapistClosureImpactCall();
  static SaveTherapistClosuresCall saveTherapistClosuresCall =
      SaveTherapistClosuresCall();
  static RevokeTherapistClosureCall revokeTherapistClosureCall =
      RevokeTherapistClosureCall();
  static GetSchedulingConfigCall getSchedulingConfigCall =
      GetSchedulingConfigCall();
  static SaveTherapistMonthlyBreakCall saveTherapistMonthlyBreakCall =
      SaveTherapistMonthlyBreakCall();
  static GetTherapistMonthlyBreaksCall getTherapistMonthlyBreaksCall =
      GetTherapistMonthlyBreaksCall();
  static RevokeTherapistMonthlyBreakCall revokeTherapistMonthlyBreakCall =
      RevokeTherapistMonthlyBreakCall();
  static CancelTherapistSessionCall cancelTherapistSessionCall =
      CancelTherapistSessionCall();
  static GetTherapistRescheduleDatesCall getTherapistRescheduleDatesCall =
      GetTherapistRescheduleDatesCall();
  static GetTherapistRescheduleSlotsCall getTherapistRescheduleSlotsCall =
      GetTherapistRescheduleSlotsCall();
  static CreateTherapistRescheduleProposalCall
      createTherapistRescheduleProposalCall =
      CreateTherapistRescheduleProposalCall();
  static GetTherapistRescheduleProposalsCall
      getTherapistRescheduleProposalsCall =
      GetTherapistRescheduleProposalsCall();
  static GetTherapistRescheduleProposalCall getTherapistRescheduleProposalCall =
      GetTherapistRescheduleProposalCall();
  static WithdrawTherapistRescheduleProposalCall
      withdrawTherapistRescheduleProposalCall =
      WithdrawTherapistRescheduleProposalCall();
  static GetTherapistRecentCancellationsCall
      getTherapistRecentCancellationsCall =
      GetTherapistRecentCancellationsCall();

  static final interceptors = [
    TherapistAuthRefreshInterceptor(),
  ];
}

class GetTherapistNewMatchesCall {
  Future<ApiCallResponse> call({
    int? offset = 0,
    int? limit = 20,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistNewMatches',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/new-matches/?offset=0&limit=30',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'offset': offset,
          'limit': limit,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }
}

class GetTherapistVideoTestRoomCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistVideoTestRoom',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/video-test-room/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }
}

class GetTherapistSessionsCall {
  Future<ApiCallResponse> call({
    String? bucket = 'upcoming',
    int? offset = 0,
    int? limit = 6,
    String? date = '',
    bool? includeRecentCancellations = false,
    String? search = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistSessions',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/sessions/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'bucket': bucket,
          'offset': offset,
          'limit': limit,
          'date': date,
          'include_recent_cancellations': includeRecentCancellations,
          'search': search,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic sessions(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  dynamic nextSession(dynamic response) => getJsonField(
        response,
        r'''$.data[0]''',
      );
  dynamic nextOffset(dynamic response) => getJsonField(
        response,
        r'''$.meta.next_offset''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
}

class GetTherapistSessionDetailCall {
  Future<ApiCallResponse> call({
    String? sessionId = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistSessionDetail',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/sessions/${sessionId}/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }
}

class GetTherapistCallTokenCall {
  Future<ApiCallResponse> call({
    String? sessionId = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistCallToken',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/sessions/${sessionId}/call-token/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }
}

class GetTherapistAvailabilityCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistAvailability',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/availability/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  List? slots(dynamic response) => getJsonField(
        response,
        r'''$.data.slots''',
        true,
      ) as List?;
  dynamic revision(dynamic response) => getJsonField(
        response,
        r'''$.data.revision''',
      );
  dynamic weeklyHours(dynamic response) => getJsonField(
        response,
        r'''$.data.eligibility.declared_weekly_hours''',
      );
  dynamic canReceiveMatches(dynamic response) => getJsonField(
        response,
        r'''$.data.eligibility.available''',
      );
}

class SaveTherapistAvailabilityCall {
  Future<ApiCallResponse> call({
    int? expectedRevision,
    dynamic slotsJson,
    String? idempotencyKey = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final slots = _serializeJson(slotsJson, true);
    final ffApiRequestBody = '''
{
  "expected_revision": ${expectedRevision},
  "slots": ${slots}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'SaveTherapistAvailability',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/availability/',
        callType: ApiCallType.PUT,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
          'Idempotency-Key': '${idempotencyKey}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.errorMessage''',
      );
  dynamic slots(dynamic response) => getJsonField(
        response,
        r'''$.data.slots''',
      );
  dynamic revision(dynamic response) => getJsonField(
        response,
        r'''$.data.revision''',
      );
  dynamic weeklyHours(dynamic response) => getJsonField(
        response,
        r'''$.data.eligibility.declared_weekly_hours''',
      );
  dynamic canReceiveMatches(dynamic response) => getJsonField(
        response,
        r'''$.data.eligibility.available''',
      );
  dynamic matchingReasons(dynamic response) => getJsonField(
        response,
        r'''$.data.eligibility.reasons''',
      );
  dynamic freeSlotsNext14Days(dynamic response) => getJsonField(
        response,
        r'''$.data.eligibility.free_slots_next_14_days''',
      );
  dynamic schedulingReady(dynamic response) => getJsonField(
        response,
        r'''$.data.scheduling_ready''',
      );
}

class GetTherapistClosuresCall {
  Future<ApiCallResponse> call({
    int? offset,
    int? limit,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistClosures',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/emergency-closures/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'offset': offset,
          'limit': limit,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic closures(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  dynamic nextOffset(dynamic response) => getJsonField(
        response,
        r'''$.meta.next_offset''',
      );
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class PreviewTherapistClosureImpactCall {
  Future<ApiCallResponse> call({
    dynamic slotsJson,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final slots = _serializeJson(slotsJson, true);
    final ffApiRequestBody = '''
{
  "slots": ${slots}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'PreviewTherapistClosureImpact',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/availability-impact/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic previewRevision(dynamic response) => getJsonField(
        response,
        r'''$.data.revision''',
      );
  dynamic affectedSessions(dynamic response) => getJsonField(
        response,
        r'''$.data.sessions''',
      );
  dynamic heldProposals(dynamic response) => getJsonField(
        response,
        r'''$.data.held_proposals''',
      );
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class SaveTherapistClosuresCall {
  Future<ApiCallResponse> call({
    int? expectedRevision,
    dynamic slotsJson,
    String? reason = '',
    String? idempotencyKey = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final slots = _serializeJson(slotsJson, true);
    final ffApiRequestBody = '''
{
  "expected_revision": ${expectedRevision},
  "slots": ${slots},
  "reason": ${reason == null ? 'null' : '"${escapeStringForJson(reason)}"'}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'SaveTherapistClosures',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/emergency-closures/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
          'Idempotency-Key': '${idempotencyKey}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic closureIds(dynamic response) => getJsonField(
        response,
        r'''$.data.closure_ids''',
      );
  dynamic cancelledSessionIds(dynamic response) => getJsonField(
        response,
        r'''$.data.cancelled_session_ids''',
      );
  dynamic revision(dynamic response) => getJsonField(
        response,
        r'''$.data.availability.revision''',
      );
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class RevokeTherapistClosureCall {
  Future<ApiCallResponse> call({
    String? closureId = '',
    int? expectedRevision,
    String? idempotencyKey = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "expected_revision": ${expectedRevision}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'RevokeTherapistClosure',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/emergency-closures/${closureId}/revoke/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
          'Idempotency-Key': '${idempotencyKey}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic closureId(dynamic response) => getJsonField(
        response,
        r'''$.data.id''',
      );
  dynamic revokedAt(dynamic response) => getJsonField(
        response,
        r'''$.data.revoked_at''',
      );
  dynamic revision(dynamic response) => getJsonField(
        response,
        r'''$.data.availability.revision''',
      );
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class GetSchedulingConfigCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetSchedulingConfig',
        apiUrl: '${baseUrl}/api/scheduling/v1/config/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic startHours(dynamic response) => getJsonField(
        response,
        r'''$.data.start_hours''',
      );
  dynamic maxHoursPerDay(dynamic response) => getJsonField(
        response,
        r'''$.data.max_hours_per_day''',
      );
  dynamic minimumWeeklyHours(dynamic response) => getJsonField(
        response,
        r'''$.data.matching_weekly_minimum''',
      );
  dynamic clinicalMinutes(dynamic response) => getJsonField(
        response,
        r'''$.data.clinical_minutes''',
      );
  dynamic reservedMinutes(dynamic response) => getJsonField(
        response,
        r'''$.data.reserved_minutes''',
      );
  dynamic timezone(dynamic response) => getJsonField(
        response,
        r'''$.data.timezone''',
      );
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class SaveTherapistMonthlyBreakCall {
  Future<ApiCallResponse> call({
    int? expectedRevision,
    String? idempotencyKey = '',
    String? month = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "month": ${month == null ? 'null' : '"${escapeStringForJson(month)}"'},
  "expected_revision": ${expectedRevision}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'SaveTherapistMonthlyBreak',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/monthly-breaks/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
          'Idempotency-Key': '${idempotencyKey}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic breakId(dynamic response) => getJsonField(
        response,
        r'''$.data.id''',
      );
  dynamic month(dynamic response) => getJsonField(
        response,
        r'''$.data.month''',
      );
  dynamic availability(dynamic response) => getJsonField(
        response,
        r'''$.data.availability''',
      );
  dynamic revision(dynamic response) => getJsonField(
        response,
        r'''$.data.availability.revision''',
      );
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class GetTherapistMonthlyBreaksCall {
  Future<ApiCallResponse> call({
    int? offset,
    int? limit,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistMonthlyBreaks',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/monthly-breaks/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'offset': offset,
          'limit': limit,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic monthlyBreaks(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  dynamic nextOffset(dynamic response) => getJsonField(
        response,
        r'''$.meta.next_offset''',
      );
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class RevokeTherapistMonthlyBreakCall {
  Future<ApiCallResponse> call({
    int? breakId,
    int? expectedRevision,
    String? idempotencyKey = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "expected_revision": ${expectedRevision}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'RevokeTherapistMonthlyBreak',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/monthly-breaks/${breakId}/revoke/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
          'Idempotency-Key': '${idempotencyKey}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic breakId(dynamic response) => getJsonField(
        response,
        r'''$.data.id''',
      );
  dynamic revokedAt(dynamic response) => getJsonField(
        response,
        r'''$.data.revoked_at''',
      );
  dynamic availability(dynamic response) => getJsonField(
        response,
        r'''$.data.availability''',
      );
  dynamic revision(dynamic response) => getJsonField(
        response,
        r'''$.data.availability.revision''',
      );
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class CancelTherapistSessionCall {
  Future<ApiCallResponse> call({
    String? sessionId = '',
    String? expectedRevision = '',
    String? idempotencyKey = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "expected_revision": ${expectedRevision == null ? 'null' : '"${escapeStringForJson(expectedRevision)}"'}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'CancelTherapistSession',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/sessions/${sessionId}/cancel/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
          'Idempotency-Key': '${idempotencyKey}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
}

class GetTherapistRescheduleDatesCall {
  Future<ApiCallResponse> call({
    String? sessionId = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistRescheduleDates',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/sessions/${sessionId}/available-dates/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  List? availableDates(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
}

class GetTherapistRescheduleSlotsCall {
  Future<ApiCallResponse> call({
    String? sessionId = '',
    String? date = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistRescheduleSlots',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/sessions/${sessionId}/available-slots/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'date': date,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic availableSlots(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
}

class CreateTherapistRescheduleProposalCall {
  Future<ApiCallResponse> call({
    String? sessionId = '',
    String? idempotencyKey = '',
    String? slotRef = '',
    int? expectedRevision,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "expected_revision": ${expectedRevision},
  "slot_ref": ${slotRef == null ? 'null' : '"${escapeStringForJson(slotRef)}"'}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'CreateTherapistRescheduleProposal',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/sessions/${sessionId}/reschedule-proposals/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
          'Idempotency-Key': '${idempotencyKey}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic proposalId(dynamic response) => getJsonField(
        response,
        r'''$.data.id''',
      );
  dynamic proposalStatus(dynamic response) => getJsonField(
        response,
        r'''$.data.status''',
      );
  dynamic targetStart(dynamic response) => getJsonField(
        response,
        r'''$.data.target_start''',
      );
  dynamic expiresAt(dynamic response) => getJsonField(
        response,
        r'''$.data.expires_at''',
      );
  dynamic sessionRevision(dynamic response) => getJsonField(
        response,
        r'''$.data.session.revision''',
      );
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
}

class GetTherapistRescheduleProposalsCall {
  Future<ApiCallResponse> call({
    int? offset,
    int? limit,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistRescheduleProposals',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/reschedule-proposals/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'offset': offset,
          'limit': limit,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic proposals(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  dynamic nextOffset(dynamic response) => getJsonField(
        response,
        r'''$.meta.next_offset''',
      );
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
}

class GetTherapistRescheduleProposalCall {
  Future<ApiCallResponse> call({
    String? proposalId = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistRescheduleProposal',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/reschedule-proposals/${proposalId}/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic proposal(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  dynamic proposalStatus(dynamic response) => getJsonField(
        response,
        r'''$.data.status''',
      );
  dynamic targetStart(dynamic response) => getJsonField(
        response,
        r'''$.data.target_start''',
      );
  dynamic expiresAt(dynamic response) => getJsonField(
        response,
        r'''$.data.expires_at''',
      );
  dynamic sessionId(dynamic response) => getJsonField(
        response,
        r'''$.data.session_id''',
      );
  dynamic sessionRevision(dynamic response) => getJsonField(
        response,
        r'''$.data.session.revision''',
      );
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
}

class WithdrawTherapistRescheduleProposalCall {
  Future<ApiCallResponse> call({
    String? proposalId = '',
    String? idempotencyKey = '',
    int? expectedRevision,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "expected_revision": ${expectedRevision}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'WithdrawTherapistRescheduleProposal',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/reschedule-proposals/${proposalId}/withdraw/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
          'Idempotency-Key': '${idempotencyKey}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic proposalId(dynamic response) => getJsonField(
        response,
        r'''$.data.id''',
      );
  dynamic proposalStatus(dynamic response) => getJsonField(
        response,
        r'''$.data.status''',
      );
  dynamic sessionRevision(dynamic response) => getJsonField(
        response,
        r'''$.data.session.revision''',
      );
  dynamic errorCode(dynamic response) => getJsonField(
        response,
        r'''$.code''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
}

class GetTherapistRecentCancellationsCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = ScheduleGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistRecentCancellations',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/sessions/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'bucket': "cancelled",
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      ScheduleGroup.interceptors,
    );
  }

  dynamic cancelledSessions(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
}

/// End schedule Group Code

/// Start patients Group Code

class PatientsGroup {
  static String getBaseUrl({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    return '${apiBaseUrl}';
  }

  static Map<String, String> headers = {
    'Authorization': 'Bearer [jwt]',
    'Accept-Language': '[language_code]',
  };
  static GetMatchedPatientChatbotMessagesCall
      getMatchedPatientChatbotMessagesCall =
      GetMatchedPatientChatbotMessagesCall();
  static GetAllTherapistNotesCall getAllTherapistNotesCall =
      GetAllTherapistNotesCall();
  static GetPatientSessionHistoryCall getPatientSessionHistoryCall =
      GetPatientSessionHistoryCall();
  static GetAllMatchedPatientsCall getAllMatchedPatientsCall =
      GetAllMatchedPatientsCall();
  static DraftPatientBotDirectiveCall draftPatientBotDirectiveCall =
      DraftPatientBotDirectiveCall();
  static GetMatchedPatientChatbotConvCall getMatchedPatientChatbotConvCall =
      GetMatchedPatientChatbotConvCall();
  static GetMatchedPatientDataCall getMatchedPatientDataCall =
      GetMatchedPatientDataCall();
  static GetAllPatientNotesCall getAllPatientNotesCall =
      GetAllPatientNotesCall();
  static GetSessionTranscriptionCall getSessionTranscriptionCall =
      GetSessionTranscriptionCall();
  static GetSummarySessionBotCall getSummarySessionBotCall =
      GetSummarySessionBotCall();
  static DeleteTherapistNotesCall deleteTherapistNotesCall =
      DeleteTherapistNotesCall();
  static DeleteAllNotesCall deleteAllNotesCall = DeleteAllNotesCall();
  static CreateNewNoteCall createNewNoteCall = CreateNewNoteCall();
  static GetTherapistOneNoteCall getTherapistOneNoteCall =
      GetTherapistOneNoteCall();
  static UpdateTherapistOneNoteCall updateTherapistOneNoteCall =
      UpdateTherapistOneNoteCall();
  static GetPatientOneNoteCall getPatientOneNoteCall = GetPatientOneNoteCall();

  static final interceptors = [
    TherapistAuthRefreshInterceptor(),
  ];
}

class GetMatchedPatientChatbotMessagesCall {
  Future<ApiCallResponse> call({
    String? limit = '50',
    String? afterId = '0',
    int? userId,
    String? sessionId = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getMatchedPatientChatbotMessages',
        apiUrl:
            '${baseUrl}/api/therapist/me/patients/${userId}/chatbot-conversations/${sessionId}/messages/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'limit': limit,
          'after_id': afterId,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }
}

class GetAllTherapistNotesCall {
  Future<ApiCallResponse> call({
    int? userId,
    int? offset = 0,
    int? limit = 20,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getAllTherapistNotes',
        apiUrl: '${baseUrl}/api/therapist/me/patients/${userId}/notes/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'offset': offset,
          'limit': limit,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }
}

class GetPatientSessionHistoryCall {
  Future<ApiCallResponse> call({
    int? patientId,
    String? offset = '0',
    String? limit = '30',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getPatientSessionHistory',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/patients/${patientId}/calls/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'offset': offset,
          'limit': limit,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
  dynamic data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
}

class GetAllMatchedPatientsCall {
  Future<ApiCallResponse> call({
    String? searchQuery = '',
    int? page,
    String? unreadFilter = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getAllMatchedPatients',
        apiUrl: '${baseUrl}/api/therapist/me/patients/?page=${page}',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'search': searchQuery,
          'has_unread_messages': unreadFilter,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }
}

class DraftPatientBotDirectiveCall {
  Future<ApiCallResponse> call({
    int? patientId,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'DraftPatientBotDirective',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/patients/${patientId}/bot-directive/draft/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }

  dynamic draftText(dynamic response) => getJsonField(
        response,
        r'''$.data.draft_text''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
}

class GetMatchedPatientChatbotConvCall {
  Future<ApiCallResponse> call({
    int? userId,
    int? offset,
    int? limit,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getMatchedPatientChatbotConv',
        apiUrl:
            '${baseUrl}/api/therapist/me/patients/${userId}/chatbot-conversations/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'offset': offset,
          'limit': limit,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }

  String? title(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].title''',
      ));
  String? dateCreated(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].created_at''',
      ));
  List<String>? role(dynamic response) => (getJsonField(
        response,
        r'''$[:].messages[:].role''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? content(dynamic response) => (getJsonField(
        response,
        r'''$[:].messages[:].content''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetMatchedPatientDataCall {
  Future<ApiCallResponse> call({
    int? userId,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getMatchedPatientData',
        apiUrl: '${baseUrl}/api/therapist/me/patients/${userId}/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'include_notes': false,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }

  String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.email''',
      ));
  int? age(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.age''',
      ));
  String? country(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.country''',
      ));
  String? sex(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.sex''',
      ));
  List<String>? languages(dynamic response) => (getJsonField(
        response,
        r'''$.intake.languages''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  dynamic phone(dynamic response) => getJsonField(
        response,
        r'''$.phone''',
      );
  String? firstName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.first_name''',
      ));
  String? lastName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.last_name''',
      ));
  String? sexualOrientation(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.intake.sexual_orientation''',
      ));
  String? familyStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.intake.family_status''',
      ));
  String? childern(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.intake.children''',
      ));
  String? occupation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.intake.occupation''',
      ));
  String? religion(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.intake.religion''',
      ));
  String? physicalContition(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.intake.physical_condition''',
      ));
  List<String>? substanceUse(dynamic response) => (getJsonField(
        response,
        r'''$.intake.substance_use''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? reasonsForTherapy(dynamic response) => (getJsonField(
        response,
        r'''$.intake.reason_for_therapy''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? issueDuration(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.intake.issue_duration''',
      ));
  String? issueImpact(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.intake.issue_impact''',
      ));
  List<String>? therapyGoal(dynamic response) => (getJsonField(
        response,
        r'''$.intake.therapy_goal''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? previousTherapy(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.intake.previous_therapy''',
      ));
  String? previousTherapyHelp(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.intake.previous_therapy_help''',
      ));
  String? currentMedication(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.intake.current_medication''',
      ));
  List<String>? previousConditions(dynamic response) => (getJsonField(
        response,
        r'''$.intake.previous_conditions''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? sucideThought(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.intake.suicide_thought''',
      ));
  String? therapistPreference(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.intake.therapist_preference''',
      ));
  String? therapyMethod(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.intake.therapy_method''',
      ));
  String? therapyStyle(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.intake.therapy_style''',
      ));
  List<String>? therapyExpectations(dynamic response) => (getJsonField(
        response,
        r'''$.intake.therapist_expectations''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  dynamic phq9Status(dynamic response) => getJsonField(
        response,
        r'''$.phq9''',
      );
  int? phq9TotalScore(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.phq9.total_score''',
      ));
  String? phq9Severity(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phq9.severity''',
      ));
  dynamic gad7Status(dynamic response) => getJsonField(
        response,
        r'''$.gad7''',
      );
  dynamic pcl5Status(dynamic response) => getJsonField(
        response,
        r'''$.pcl5''',
      );
  dynamic ybocsStatus(dynamic response) => getJsonField(
        response,
        r'''$.ybocs''',
      );
  String? phq9DateCreation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phq9.created_at''',
      ));
  String? phqq1Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phq9.q1_text''',
      ));
  String? phqq2Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phq9.q2_text''',
      ));
  String? phqq3Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phq9.q3_text''',
      ));
  String? phqq4Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phq9.q4_text''',
      ));
  String? phqq5Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phq9.q5_text''',
      ));
  String? phqq6Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phq9.q6_text''',
      ));
  String? phqq7Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phq9.q7_text''',
      ));
  String? phqq8Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phq9.q8_text''',
      ));
  String? phqq9Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phq9.q9_text''',
      ));
  String? gad7Severity(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.gad7.severity''',
      ));
  String? gad7CreatedAT(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.gad7.created_at''',
      ));
  int? gad7TotalScore(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.gad7.total_score''',
      ));
  String? gad7q1(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.gad7.q1_text''',
      ));
  String? gad7q2(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.gad7.q2_text''',
      ));
  String? gad7q3(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.gad7.q3_text''',
      ));
  String? gad7q4(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.gad7.q4_text''',
      ));
  String? gad7q5(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.gad7.q5_text''',
      ));
  String? gad7q6(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.gad7.q6_text''',
      ));
  String? gad7q7(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.gad7.q7_text''',
      ));
  String? pcl5Severity(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.severity''',
      ));
  String? pcl5CreatedAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.created_at''',
      ));
  int? pcl5TotalScore(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pcl5.total_score''',
      ));
  String? pcl5q1Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q1_text''',
      ));
  String? pcl5q2Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q2_text''',
      ));
  String? pcl5q3Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q3_text''',
      ));
  String? pcl5q4Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q4_text''',
      ));
  String? pcl5q5Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q5_text''',
      ));
  String? pcl5q6Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q6_text''',
      ));
  String? pcl5q7Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q7_text''',
      ));
  String? pcl5q8Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q8_text''',
      ));
  String? pcl5q9Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q9_text''',
      ));
  String? pcl5q10Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q10_text''',
      ));
  String? pcl5q11Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q11_text''',
      ));
  String? pcl5q12Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q12_text''',
      ));
  String? pcl5q13Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q13_text''',
      ));
  String? pcl5q14Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q14_text''',
      ));
  String? pcl5q15Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q15_text''',
      ));
  String? pcl5q16Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q16_text''',
      ));
  String? pcl5q17Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q17_text''',
      ));
  String? pcl5q18Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q18_text''',
      ));
  String? pcl5q19Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q19_text''',
      ));
  String? pcl5q20Reply(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.pcl5.q20_text''',
      ));
  List? notes(dynamic response) => getJsonField(
        response,
        r'''$.notes''',
        true,
      ) as List?;
  bool? hasCompletedAnyAssessment(dynamic response) =>
      castToType<bool>(getJsonField(
        response,
        r'''$.has_completed_any_assessment''',
      ));
}

class GetAllPatientNotesCall {
  Future<ApiCallResponse> call({
    int? offset = 0,
    int? limit = 20,
    int? userId,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getAllPatientNotes',
        apiUrl: '${baseUrl}/api/therapist/me/patients/${userId}/patient-notes/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'offset': offset,
          'limit': limit,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }
}

class GetSessionTranscriptionCall {
  Future<ApiCallResponse> call({
    int? patientId,
    String? transcriptionId = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getSessionTranscription',
        apiUrl:
            '${baseUrl}/api/scheduling/v1/therapist/patients/${patientId}/calls/${transcriptionId}/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
  dynamic segments(dynamic response) => getJsonField(
        response,
        r'''$.data.segments''',
      );
}

class GetSummarySessionBotCall {
  Future<ApiCallResponse> call({
    String? sessionId = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getSummarySessionBot',
        apiUrl:
            '${baseUrl}/api/therapist/me/chatbot-conversations/${sessionId}/summary/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }

  String? summary(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.summary''',
      ));
}

class DeleteTherapistNotesCall {
  Future<ApiCallResponse> call({
    String? noteId = '',
    int? userId,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'deleteTherapistNotes',
        apiUrl:
            '${baseUrl}/api/therapist/me/patients/${userId}/notes/${noteId}/',
        callType: ApiCallType.DELETE,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class DeleteAllNotesCall {
  Future<ApiCallResponse> call({
    int? userId,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'deleteAllNotes',
        apiUrl:
            '${baseUrl}/api/therapist/me/patients/${userId}/notes/delete-all/',
        callType: ApiCallType.DELETE,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class CreateNewNoteCall {
  Future<ApiCallResponse> call({
    String? title = '',
    String? body = '',
    int? userId,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "title": ${title == null ? 'null' : '"${escapeStringForJson(title)}"'},
  "body": ${body == null ? 'null' : '"${escapeStringForJson(body)}"'}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'createNewNote',
        apiUrl: '${baseUrl}/api/therapist/me/patients/${userId}/notes/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class GetTherapistOneNoteCall {
  Future<ApiCallResponse> call({
    int? userId,
    String? noteId = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getTherapistOneNote',
        apiUrl:
            '${baseUrl}/api/therapist/me/patients/${userId}/notes/${noteId}/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }

  dynamic title(dynamic response) => getJsonField(
        response,
        r'''$.title''',
      );
  dynamic body(dynamic response) => getJsonField(
        response,
        r'''$.body''',
      );
}

class UpdateTherapistOneNoteCall {
  Future<ApiCallResponse> call({
    String? title = '',
    String? body = '',
    int? userId,
    String? noteId = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "title": ${title == null ? 'null' : '"${escapeStringForJson(title)}"'},
  "body": ${body == null ? 'null' : '"${escapeStringForJson(body)}"'}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'updateTherapistOneNote',
        apiUrl:
            '${baseUrl}/api/therapist/me/patients/${userId}/notes/${noteId}/',
        callType: ApiCallType.PATCH,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class GetPatientOneNoteCall {
  Future<ApiCallResponse> call({
    int? userId,
    String? noteId = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = PatientsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getPatientOneNote',
        apiUrl:
            '${baseUrl}/api/therapist/me/patients/${userId}/patient-notes/${noteId}/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      PatientsGroup.interceptors,
    );
  }

  dynamic title(dynamic response) => getJsonField(
        response,
        r'''$.title''',
      );
  dynamic body(dynamic response) => getJsonField(
        response,
        r'''$.body''',
      );
  dynamic createdAt(dynamic response) => getJsonField(
        response,
        r'''$.created_at''',
      );
  dynamic updatedAt(dynamic response) => getJsonField(
        response,
        r'''$.updated_at''',
      );
}

/// End patients Group Code

/// Start historyAndStatistics Group Code

class HistoryAndStatisticsGroup {
  static String getBaseUrl({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    return '${apiBaseUrl}';
  }

  static Map<String, String> headers = {
    'Authorization': 'Bearer [jwt]',
    'Accept-Language': '[language_code]',
  };
  static GetTherapistStatisticsCall getTherapistStatisticsCall =
      GetTherapistStatisticsCall();
  static GetTherapistHistoryCall getTherapistHistoryCall =
      GetTherapistHistoryCall();

  static final interceptors = [
    TherapistAuthRefreshInterceptor(),
  ];
}

class GetTherapistStatisticsCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = HistoryAndStatisticsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistStatistics',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/statistics/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      HistoryAndStatisticsGroup.interceptors,
    );
  }

  dynamic matchedPatients(dynamic response) => getJsonField(
        response,
        r'''$.data.matched_patients''',
      );
  dynamic completedSessions(dynamic response) => getJsonField(
        response,
        r'''$.data.completed_sessions''',
      );
  dynamic therapistRetention(dynamic response) => getJsonField(
        response,
        r'''$.data.therapist_change_percentage''',
      );
  dynamic inactivePatients(dynamic response) => getJsonField(
        response,
        r'''$.data.inactive_patients''',
      );
}

class GetTherapistHistoryCall {
  Future<ApiCallResponse> call({
    int? offset = 0,
    int? limit = 30,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = HistoryAndStatisticsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'GetTherapistHistory',
        apiUrl: '${baseUrl}/api/scheduling/v1/therapist/history/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'offset': offset,
          'limit': limit,
        },

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      HistoryAndStatisticsGroup.interceptors,
    );
  }

  List? historyItems(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? nextOffset(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.meta.next_offset''',
      ));
}

/// End historyAndStatistics Group Code

/// Start therapistAccountSettings Group Code

class TherapistAccountSettingsGroup {
  static String getBaseUrl({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    return '${apiBaseUrl}';
  }

  static Map<String, String> headers = {
    'Authorization': 'Bearer [jwt]',
    'Accept-Language': '[language_code]',
  };
  static ChangePasswordCall changePasswordCall = ChangePasswordCall();
  static ChangeEmailCall changeEmailCall = ChangeEmailCall();
  static RequestDeletionCall requestDeletionCall = RequestDeletionCall();

  static final interceptors = [
    TherapistAuthRefreshInterceptor(),
  ];
}

class ChangePasswordCall {
  Future<ApiCallResponse> call({
    String? yourCurrentPassword = '',
    String? newSecurePassword = '',
    String? newSecurePasswordAgain = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistAccountSettingsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "old_password": ${yourCurrentPassword == null ? 'null' : '"${escapeStringForJson(yourCurrentPassword)}"'},
  "new_password": ${newSecurePassword == null ? 'null' : '"${escapeStringForJson(newSecurePassword)}"'},
  "confirm_password": ${newSecurePasswordAgain == null ? 'null' : '"${escapeStringForJson(newSecurePasswordAgain)}"'}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'changePassword',
        apiUrl: '${baseUrl}/api/therapist-auth/change-password/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistAccountSettingsGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class ChangeEmailCall {
  Future<ApiCallResponse> call({
    String? newEmail = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistAccountSettingsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "new_email": ${newEmail == null ? 'null' : '"${escapeStringForJson(newEmail)}"'}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'changeEmail',
        apiUrl: '${baseUrl}/api/therapist-auth/change-email/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistAccountSettingsGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class RequestDeletionCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistAccountSettingsGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'requestDeletion',
        apiUrl: '${baseUrl}/api/therapist/auth/request-deletion/',
        callType: ApiCallType.POST,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistAccountSettingsGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  String? successMessage(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

/// End therapistAccountSettings Group Code

/// Start therapistProfileAndBio Group Code

class TherapistProfileAndBioGroup {
  static String getBaseUrl({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    return '${apiBaseUrl}';
  }

  static Map<String, String> headers = {
    'Authorization': 'Bearer [jwt]',
    'Accept-Language': '[language_code]',
  };
  static TherapistProfileDataCall therapistProfileDataCall =
      TherapistProfileDataCall();
  static GetProfileCall getProfileCall = GetProfileCall();
  static ChangeProfileCall changeProfileCall = ChangeProfileCall();
  static GetProfessionCall getProfessionCall = GetProfessionCall();
  static ChangeProfessionCall changeProfessionCall = ChangeProfessionCall();
  static GetEducationCall getEducationCall = GetEducationCall();
  static ChangeEducationCall changeEducationCall = ChangeEducationCall();
  static GetLicenceCall getLicenceCall = GetLicenceCall();
  static ChangeLicenceCall changeLicenceCall = ChangeLicenceCall();
  static GetTherapeuticApproachCall getTherapeuticApproachCall =
      GetTherapeuticApproachCall();
  static ChangeTherapeuticApproachCall changeTherapeuticApproachCall =
      ChangeTherapeuticApproachCall();
  static GetTherapeuticFieldsCall getTherapeuticFieldsCall =
      GetTherapeuticFieldsCall();
  static ChangeTherapeuticFieldsCall changeTherapeuticFieldsCall =
      ChangeTherapeuticFieldsCall();
  static GetTeamsCall getTeamsCall = GetTeamsCall();
  static ChangeTeamsCall changeTeamsCall = ChangeTeamsCall();
  static GetShortNoteCall getShortNoteCall = GetShortNoteCall();
  static ChangeShortNoteCall changeShortNoteCall = ChangeShortNoteCall();
  static GetExpectationsNoteCall getExpectationsNoteCall =
      GetExpectationsNoteCall();
  static ChangeExpectationsNoteCall changeExpectationsNoteCall =
      ChangeExpectationsNoteCall();
  static ChangeImageCall changeImageCall = ChangeImageCall();
  static GetTherapistImageCall getTherapistImageCall = GetTherapistImageCall();
  static GetTherapyStyleCall getTherapyStyleCall = GetTherapyStyleCall();
  static ChangeTherapyStyleCall changeTherapyStyleCall =
      ChangeTherapyStyleCall();

  static final interceptors = [
    TherapistAuthRefreshInterceptor(),
  ];
}

class TherapistProfileDataCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'therapistProfileData',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.name''',
      ));
  String? surname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.surname''',
      ));
  String? country(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.country''',
      ));
  List<String>? languages(dynamic response) => (getJsonField(
        response,
        r'''$.languages''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? profession(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.profession''',
      ));
  String? licenceNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.licence_number''',
      ));
  String? licenceCountry(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.licence_country''',
      ));
  int? licenceYear(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.licence_year''',
      ));
  String? phdTitle(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phd''',
      ));
  List<String>? certifications(dynamic response) => (getJsonField(
        response,
        r'''$.certifications''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? univercity(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.university''',
      ));
  String? mastersDegree(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.master_degree''',
      ));
  List<String>? therapeuticApproaches(dynamic response) => (getJsonField(
        response,
        r'''$.therapeutic_approaches''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? fieldsOfSpecialization(dynamic response) => (getJsonField(
        response,
        r'''$.specialties''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? agesWorkedWith(dynamic response) => (getJsonField(
        response,
        r'''$.ages_worked_with''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? therapyTeams(dynamic response) => (getJsonField(
        response,
        r'''$.therapy_provided_to''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? shortPresentation(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.short_presentation''',
      ));
  String? whatToExpect(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.what_to_expect''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  bool? isPublished(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.is_published''',
      ));
  bool? eligibilityAvailable(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.eligibility.available''',
      ));
  List? eligibilityReason(dynamic response) => getJsonField(
        response,
        r'''$.eligibility.reasons''',
        true,
      ) as List?;
  String? phone(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phone''',
      ));
}

class GetProfileCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getProfile',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.name''',
      ));
  String? suranme(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.surname''',
      ));
  int? age(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.age''',
      ));
  String? sex(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.sex''',
      ));
  String? country(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.country''',
      ));
  List<String>? language(dynamic response) => (getJsonField(
        response,
        r'''$.languages''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? phone(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phone''',
      ));
  String? profileStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  dynamic boolEligibility(dynamic response) => getJsonField(
        response,
        r'''$.eligibility.available''',
      );
  dynamic eligibilityReason(dynamic response) => getJsonField(
        response,
        r'''$.eligibility.reasons''',
      );
  dynamic weeklyEligibility(dynamic response) => getJsonField(
        response,
        r'''$.eligibility.weekly_assessments''',
      );
}

class ChangeProfileCall {
  Future<ApiCallResponse> call({
    String? name = '',
    String? surname = '',
    int? age,
    String? sex = '',
    String? country = '',
    List<String>? languagesList,
    String? phone = '',
    bool? submitForReview,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );
    final languages = _serializeList(languagesList);

    final ffApiRequestBody = '''
{
  "name": ${name == null ? 'null' : '"${escapeStringForJson(name)}"'},
  "surname": ${surname == null ? 'null' : '"${escapeStringForJson(surname)}"'},
  "age": ${age},
  "sex": ${sex == null ? 'null' : '"${escapeStringForJson(sex)}"'},
  "country": ${country == null ? 'null' : '"${escapeStringForJson(country)}"'},
  "languages": ${languages},
  "phone": ${phone == null ? 'null' : '"${escapeStringForJson(phone)}"'},
  "submit_for_review": ${submitForReview}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'changeProfile',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.PATCH,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class GetProfessionCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getProfession',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  String? profession(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.profession''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class ChangeProfessionCall {
  Future<ApiCallResponse> call({
    String? profession = '',
    bool? submitForReview,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "profession": ${profession == null ? 'null' : '"${escapeStringForJson(profession)}"'},
  "submit_for_review": ${submitForReview}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'changeProfession',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.PATCH,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class GetEducationCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getEducation',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  String? univercity(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.university''',
      ));
  String? masterDegree(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.master_degree''',
      ));
  String? phd(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.phd''',
      ));
  String? certification1(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$..certifications[0]''',
      ));
  String? certification2(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.certifications[1]''',
      ));
  String? certification3(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.certifications[2]''',
      ));
  String? certification4(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.certifications[3]''',
      ));
  String? certification5(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.certifications[4]''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class ChangeEducationCall {
  Future<ApiCallResponse> call({
    String? university = '',
    String? master = '',
    String? phd = '',
    String? cert1 = '',
    String? cert2 = '',
    String? cert3 = '',
    String? cert4 = '',
    String? cert5 = '',
    bool? submitForReview,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "university": ${university == null ? 'null' : '"${escapeStringForJson(university)}"'},
  "master_degree": ${master == null ? 'null' : '"${escapeStringForJson(master)}"'},
  "phd": ${phd == null ? 'null' : '"${escapeStringForJson(phd)}"'},
  "certifications": [
    ${cert1 == null ? 'null' : '"${escapeStringForJson(cert1)}"'},
    ${cert2 == null ? 'null' : '"${escapeStringForJson(cert2)}"'},
    ${cert3 == null ? 'null' : '"${escapeStringForJson(cert3)}"'},
    ${cert4 == null ? 'null' : '"${escapeStringForJson(cert4)}"'},
    ${cert5 == null ? 'null' : '"${escapeStringForJson(cert5)}"'}
  ],
  "submit_for_review": ${submitForReview}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'changeEducation',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.PATCH,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class GetLicenceCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getLicence',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  String? licenceNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.licence_number''',
      ));
  String? licenceCountry(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.licence_country''',
      ));
  int? licenceYear(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.licence_year''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class ChangeLicenceCall {
  Future<ApiCallResponse> call({
    String? licenceNumber = '',
    String? licenceCountry = '',
    int? licenceYear,
    bool? submitForReview,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "licence_number": ${licenceNumber == null ? 'null' : '"${escapeStringForJson(licenceNumber)}"'},
  "licence_country": ${licenceCountry == null ? 'null' : '"${escapeStringForJson(licenceCountry)}"'},
  "licence_year": ${licenceYear},
  "submit_for_review": ${submitForReview}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'changeLicence',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.PATCH,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class GetTherapeuticApproachCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getTherapeuticApproach',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  List<String>? selectedTherapeuticApproach(dynamic response) => (getJsonField(
        response,
        r'''$.therapeutic_approaches''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class ChangeTherapeuticApproachCall {
  Future<ApiCallResponse> call({
    List<String>? approachesList,
    bool? submitForReview,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );
    final approaches = _serializeList(approachesList);

    final ffApiRequestBody = '''
{
  "therapeutic_approaches": ${approaches},
  "submit_for_review": ${submitForReview}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'changeTherapeuticApproach',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.PATCH,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class GetTherapeuticFieldsCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getTherapeuticFields',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  List<String>? selectedSpecialties(dynamic response) => (getJsonField(
        response,
        r'''$.specialties''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class ChangeTherapeuticFieldsCall {
  Future<ApiCallResponse> call({
    List<String>? specialtiesList,
    bool? submitForReview,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );
    final specialties = _serializeList(specialtiesList);

    final ffApiRequestBody = '''
{
  "specialties": ${specialties},
  "submit_for_review": ${submitForReview}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'changeTherapeuticFields',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.PATCH,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class GetTeamsCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getTeams',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  List<String>? ageWorkedWith(dynamic response) => (getJsonField(
        response,
        r'''$.ages_worked_with''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? therapyProvidedTo(dynamic response) => (getJsonField(
        response,
        r'''$.therapy_provided_to''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class ChangeTeamsCall {
  Future<ApiCallResponse> call({
    List<String>? agesList,
    List<String>? therapyToList,
    bool? submitForReview,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );
    final ages = _serializeList(agesList);
    final therapyTo = _serializeList(therapyToList);

    final ffApiRequestBody = '''
{
  "ages_worked_with": ${ages},
  "therapy_provided_to": ${therapyTo},
  "submit_for_review": ${submitForReview}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'changeTeams',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.PATCH,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class GetShortNoteCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getShortNote',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  String? shortPresentation(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.short_presentation''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class ChangeShortNoteCall {
  Future<ApiCallResponse> call({
    String? shortPresentation = '',
    bool? submitForReview,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "short_presentation": ${shortPresentation == null ? 'null' : '"${escapeStringForJson(shortPresentation)}"'},
  "submit_for_review": ${submitForReview}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'changeShortNote',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.PATCH,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class GetExpectationsNoteCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getExpectationsNote',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  String? whatToExpect(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.what_to_expect''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class ChangeExpectationsNoteCall {
  Future<ApiCallResponse> call({
    String? whatToExpect = '',
    bool? submitForReview,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "what_to_expect": ${whatToExpect == null ? 'null' : '"${escapeStringForJson(whatToExpect)}"'},
  "submit_for_review": ${submitForReview}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'changeExpectationsNote',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.PATCH,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class ChangeImageCall {
  Future<ApiCallResponse> call({
    FFUploadedFile? uploadedImage,
    bool? submitForReview = false,
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'changeImage',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.PATCH,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {
          'profile_picture': uploadedImage,
          'submit_for_review': submitForReview,
        },

        bodyType: BodyType.MULTIPART,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class GetTherapistImageCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getTherapistImage',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  String? userImage(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.profile_picture''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class GetTherapyStyleCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'getTherapyStyle',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.GET,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},

        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  dynamic therapyStyle(dynamic response) => getJsonField(
        response,
        r'''$.therapy_style''',
      );
}

class ChangeTherapyStyleCall {
  Future<ApiCallResponse> call({
    String? therapyStyle = '',
    String? jwt = '',
    String? languageCode = 'el',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = TherapistProfileAndBioGroup.getBaseUrl(
      jwt: jwt,
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "therapy_style": ${therapyStyle == null ? 'null' : '"${escapeStringForJson(therapyStyle)}"'}
}''';
    return FFApiInterceptor.makeApiCall(
      // ignore: prefer_const_constructors - can be mutated by interceptors
      ApiCallOptions(
        callName: 'changeTherapyStyle',
        apiUrl: '${baseUrl}/api/therapist/profile/',
        callType: ApiCallType.PATCH,
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        headers: {
          'Authorization': 'Bearer ${jwt}',
          'Accept-Language': '${languageCode}',
        },
        // ignore: prefer_const_literals_to_create_immutables - can be mutated by interceptors
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
      ),

      TherapistProfileAndBioGroup.interceptors,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

/// End therapistProfileAndBio Group Code

/// Start Authedication Group Code

class AuthedicationGroup {
  static String getBaseUrl({
    String? languageCode = '',
    String? apiBaseUrl,
  }) {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    return '${apiBaseUrl}';
  }

  static Map<String, String> headers = {
    'Accept-Language': '[language_code]',
  };
  static LoginCall loginCall = LoginCall();
  static VerifyEmailCall verifyEmailCall = VerifyEmailCall();
  static ForgotPasswordRequestCall forgotPasswordRequestCall =
      ForgotPasswordRequestCall();
  static ForgotPasswordVerifyotpCall forgotPasswordVerifyotpCall =
      ForgotPasswordVerifyotpCall();
  static ForgotPassowordCall forgotPassowordCall = ForgotPassowordCall();
  static ForgotPasswordResendOTPCall forgotPasswordResendOTPCall =
      ForgotPasswordResendOTPCall();
  static ResendEmailVerificationCall resendEmailVerificationCall =
      ResendEmailVerificationCall();
}

class LoginCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? password = '',
    String? languageCode = '',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = AuthedicationGroup.getBaseUrl(
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'},
  "password": ${password == null ? 'null' : '"${escapeStringForJson(password)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'login',
      apiUrl: '${baseUrl}/api/therapist-auth/login/',
      callType: ApiCallType.POST,
      headers: {
        'Accept-Language': '${languageCode}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? errorMessage(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.error''',
      ));
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
  String? refreshToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.refresh''',
      ));
  String? accessToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.access''',
      ));
  String? userID(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user_id''',
      ));
  int? accessExpriryTime(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.access_expiration_ms''',
      ));
  bool? isEmailVerified(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.email_verified''',
      ));
}

class VerifyEmailCall {
  Future<ApiCallResponse> call({
    String? otp = '',
    String? email = '',
    String? languageCode = '',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = AuthedicationGroup.getBaseUrl(
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'},
  "otp": ${otp == null ? 'null' : '"${escapeStringForJson(otp)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'verifyEmail',
      apiUrl: '${baseUrl}/api/therapist-auth/change-email/confirm/',
      callType: ApiCallType.POST,
      headers: {
        'Accept-Language': '${languageCode}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? errorMessage(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.error''',
      ));
}

class ForgotPasswordRequestCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? languageCode = '',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = AuthedicationGroup.getBaseUrl(
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'forgotPasswordRequest',
      apiUrl: '${baseUrl}/api/therapist-auth/password-reset/',
      callType: ApiCallType.POST,
      headers: {
        'Accept-Language': '${languageCode}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class ForgotPasswordVerifyotpCall {
  Future<ApiCallResponse> call({
    String? otp = '',
    String? email = '',
    String? languageCode = '',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = AuthedicationGroup.getBaseUrl(
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'},
  "otp": ${otp == null ? 'null' : '"${escapeStringForJson(otp)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'forgotPasswordVerifyotp',
      apiUrl: '${baseUrl}/api/therapist-auth/password-reset/verify-otp/',
      callType: ApiCallType.POST,
      headers: {
        'Accept-Language': '${languageCode}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
  dynamic resetToken(dynamic response) => getJsonField(
        response,
        r'''$.token''',
      );
  dynamic userID(dynamic response) => getJsonField(
        response,
        r'''$.uidb64''',
      );
}

class ForgotPassowordCall {
  Future<ApiCallResponse> call({
    String? userId = '',
    String? token = '',
    String? newPassword = '',
    String? newPasswordAgain = '',
    String? languageCode = '',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = AuthedicationGroup.getBaseUrl(
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "uidb64": ${userId == null ? 'null' : '"${escapeStringForJson(userId)}"'},
  "token": ${token == null ? 'null' : '"${escapeStringForJson(token)}"'},
  "new_password": ${newPassword == null ? 'null' : '"${escapeStringForJson(newPassword)}"'},
  "confirm_password": ${newPasswordAgain == null ? 'null' : '"${escapeStringForJson(newPasswordAgain)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'forgotPassoword',
      apiUrl: '${baseUrl}/api/therapist-auth/password-reset/set-password/',
      callType: ApiCallType.POST,
      headers: {
        'Accept-Language': '${languageCode}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class ForgotPasswordResendOTPCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? languageCode = '',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = AuthedicationGroup.getBaseUrl(
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'forgotPasswordResendOTP',
      apiUrl: '${baseUrl}/api/therapist-auth/password-reset/resend-otp/',
      callType: ApiCallType.POST,
      headers: {
        'Accept-Language': '${languageCode}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class ResendEmailVerificationCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? languageCode = '',
    String? apiBaseUrl,
  }) async {
    apiBaseUrl ??= FFDevEnvironmentValues().apiBaseUrl;
    final baseUrl = AuthedicationGroup.getBaseUrl(
      languageCode: languageCode,
      apiBaseUrl: apiBaseUrl,
    );

    final ffApiRequestBody = '''
{
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'resendEmailVerification',
      apiUrl: '${baseUrl}/api/therapist-auth/change-email/resend-otp/',
      callType: ApiCallType.POST,
      headers: {
        'Accept-Language': '${languageCode}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic successMessage(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
  dynamic errorMessage(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
}

/// End Authedication Group Code

String _toEncodable(dynamic item) {
  if (item is DateTime) {
    return item.toIso8601String();
  }
  if (item is Color) {
    return item.toCssString();
  }
  if (item is LatLng) {
    return item.serialize();
  }
  if (item is DateTimeRange) {
    String millis(DateTime d) =>
        '${d.isUtc ? 'u' : 'l'}${d.millisecondsSinceEpoch}';
    return '${millis(item.start)}|${millis(item.end)}';
  }
  if (item is FFPlace) {
    return jsonEncode({
      'latLng': item.latLng.serialize(),
      'name': item.name,
      'address': item.address,
      'city': item.city,
      'state': item.state,
      'country': item.country,
      'zipCode': item.zipCode,
    });
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  final encoded = jsonEncode(input);
  return encoded.substring(1, encoded.length - 1);
}

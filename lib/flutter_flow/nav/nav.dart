import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/backend/schema/structs/index.dart';

import '/auth/custom_auth/custom_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';
import 'package:simple_calendar_i0a8ud/index.dart' as $simple_calendar_i0a8ud;

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  TherapistsMindOsTherapiaAuthUser? initialUser;
  TherapistsMindOsTherapiaAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(TherapistsMindOsTherapiaAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) {
  $simple_calendar_i0a8ud.initializeRoutes(
    homePointWidgetName: 'simple_calendar_i0a8ud.HomePoint',
    homePointWidgetPath: '/simpleCalendar',
  );

  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    refreshListenable: appStateNotifier,
    navigatorKey: appNavigatorKey,
    errorBuilder: (context, state) =>
        appStateNotifier.loggedIn ? MainPageWidget() : LoginWidget(),
    routes: [
      FFRoute(
        name: '_initialize',
        path: '/',
        builder: (context, _) =>
            appStateNotifier.loggedIn ? MainPageWidget() : LoginWidget(),
      ),
      FFRoute(
        name: ProfilePageWidget.routeName,
        path: ProfilePageWidget.routePath,
        requireAuth: true,
        builder: (context, params) => ProfilePageWidget(),
      ),
      FFRoute(
        name: LoginWidget.routeName,
        path: LoginWidget.routePath,
        builder: (context, params) => LoginWidget(),
      ),
      FFRoute(
        name: VerifyEmailWidget.routeName,
        path: VerifyEmailWidget.routePath,
        builder: (context, params) => VerifyEmailWidget(
          email: params.getParam(
            'email',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: ForgotPasswordRequestWidget.routeName,
        path: ForgotPasswordRequestWidget.routePath,
        builder: (context, params) => ForgotPasswordRequestWidget(),
      ),
      FFRoute(
        name: ForgotPasswordVerifyOTPWidget.routeName,
        path: ForgotPasswordVerifyOTPWidget.routePath,
        builder: (context, params) => ForgotPasswordVerifyOTPWidget(
          email: params.getParam(
            'email',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: ForgotPasswordWidget.routeName,
        path: ForgotPasswordWidget.routePath,
        builder: (context, params) => ForgotPasswordWidget(
          userId: params.getParam(
            'userId',
            ParamType.String,
          ),
          token: params.getParam(
            'token',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: ProfessionWidget.routeName,
        path: ProfessionWidget.routePath,
        requireAuth: true,
        builder: (context, params) => ProfessionWidget(),
      ),
      FFRoute(
        name: LicenceNumberWidget.routeName,
        path: LicenceNumberWidget.routePath,
        requireAuth: true,
        builder: (context, params) => LicenceNumberWidget(),
      ),
      FFRoute(
        name: EducationWidget.routeName,
        path: EducationWidget.routePath,
        requireAuth: true,
        builder: (context, params) => EducationWidget(),
      ),
      FFRoute(
        name: TherapeuticApproachWidget.routeName,
        path: TherapeuticApproachWidget.routePath,
        requireAuth: true,
        builder: (context, params) => TherapeuticApproachWidget(),
      ),
      FFRoute(
        name: TherapyFieldsWidget.routeName,
        path: TherapyFieldsWidget.routePath,
        requireAuth: true,
        builder: (context, params) => TherapyFieldsWidget(),
      ),
      FFRoute(
        name: TeamsWidget.routeName,
        path: TeamsWidget.routePath,
        requireAuth: true,
        builder: (context, params) => TeamsWidget(),
      ),
      FFRoute(
        name: PersonalDataWidget.routeName,
        path: PersonalDataWidget.routePath,
        requireAuth: true,
        builder: (context, params) => PersonalDataWidget(),
      ),
      FFRoute(
        name: BioNoteWidget.routeName,
        path: BioNoteWidget.routePath,
        requireAuth: true,
        builder: (context, params) => BioNoteWidget(),
      ),
      FFRoute(
        name: ExpectationNoteWidget.routeName,
        path: ExpectationNoteWidget.routePath,
        requireAuth: true,
        builder: (context, params) => ExpectationNoteWidget(),
      ),
      FFRoute(
        name: AccountSettingsPageWidget.routeName,
        path: AccountSettingsPageWidget.routePath,
        requireAuth: true,
        builder: (context, params) => AccountSettingsPageWidget(),
      ),
      FFRoute(
        name: PatientsPageWidget.routeName,
        path: PatientsPageWidget.routePath,
        requireAuth: true,
        builder: (context, params) => PatientsPageWidget(),
      ),
      FFRoute(
        name: EditScheduleWidget.routeName,
        path: EditScheduleWidget.routePath,
        requireAuth: true,
        builder: (context, params) => EditScheduleWidget(),
      ),
      FFRoute(
        name: HistoryPageWidget.routeName,
        path: HistoryPageWidget.routePath,
        requireAuth: true,
        builder: (context, params) => HistoryPageWidget(),
      ),
      FFRoute(
        name: StatisticsPageWidget.routeName,
        path: StatisticsPageWidget.routePath,
        requireAuth: true,
        builder: (context, params) => StatisticsPageWidget(),
      ),
      FFRoute(
        name: SupportPageWidget.routeName,
        path: SupportPageWidget.routePath,
        requireAuth: true,
        builder: (context, params) => SupportPageWidget(),
      ),
      FFRoute(
        name: PersonalDataUpdateWidget.routeName,
        path: PersonalDataUpdateWidget.routePath,
        requireAuth: true,
        builder: (context, params) => PersonalDataUpdateWidget(),
      ),
      FFRoute(
        name: LicenceNumberUpdateWidget.routeName,
        path: LicenceNumberUpdateWidget.routePath,
        requireAuth: true,
        builder: (context, params) => LicenceNumberUpdateWidget(),
      ),
      FFRoute(
        name: BioNoteUpdateWidget.routeName,
        path: BioNoteUpdateWidget.routePath,
        requireAuth: true,
        builder: (context, params) => BioNoteUpdateWidget(),
      ),
      FFRoute(
        name: EducationUpdateWidget.routeName,
        path: EducationUpdateWidget.routePath,
        requireAuth: true,
        builder: (context, params) => EducationUpdateWidget(),
      ),
      FFRoute(
        name: TherapyFieldsUpdateWidget.routeName,
        path: TherapyFieldsUpdateWidget.routePath,
        requireAuth: true,
        builder: (context, params) => TherapyFieldsUpdateWidget(),
      ),
      FFRoute(
        name: TherapeuticApproachUpdateWidget.routeName,
        path: TherapeuticApproachUpdateWidget.routePath,
        requireAuth: true,
        builder: (context, params) => TherapeuticApproachUpdateWidget(),
      ),
      FFRoute(
        name: TeamsUpdateWidget.routeName,
        path: TeamsUpdateWidget.routePath,
        requireAuth: true,
        builder: (context, params) => TeamsUpdateWidget(),
      ),
      FFRoute(
        name: ProfessionUpdateWidget.routeName,
        path: ProfessionUpdateWidget.routePath,
        requireAuth: true,
        builder: (context, params) => ProfessionUpdateWidget(),
      ),
      FFRoute(
        name: ExpectationUpdateWidget.routeName,
        path: ExpectationUpdateWidget.routePath,
        requireAuth: true,
        builder: (context, params) => ExpectationUpdateWidget(),
      ),
      FFRoute(
        name: UploadImageWidget.routeName,
        path: UploadImageWidget.routePath,
        requireAuth: true,
        builder: (context, params) => UploadImageWidget(),
      ),
      FFRoute(
        name: UploadImageUpdateWidget.routeName,
        path: UploadImageUpdateWidget.routePath,
        requireAuth: true,
        builder: (context, params) => UploadImageUpdateWidget(),
      ),
      FFRoute(
        name: TherapyStyleWidget.routeName,
        path: TherapyStyleWidget.routePath,
        requireAuth: true,
        builder: (context, params) => TherapyStyleWidget(),
      ),
      FFRoute(
        name: TherapyStyleUpdateWidget.routeName,
        path: TherapyStyleUpdateWidget.routePath,
        requireAuth: true,
        builder: (context, params) => TherapyStyleUpdateWidget(),
      ),
      FFRoute(
        name: UniquePatientDataWidget.routeName,
        path: UniquePatientDataWidget.routePath,
        requireAuth: true,
        builder: (context, params) => UniquePatientDataWidget(
          patientID: params.getParam(
            'patientID',
            ParamType.int,
          ),
          patientName: params.getParam(
            'patientName',
            ParamType.String,
          ),
          patientSurname: params.getParam(
            'patientSurname',
            ParamType.String,
          ),
          patientEmail: params.getParam(
            'patientEmail',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: Phq9AllquestionsWidget.routeName,
        path: Phq9AllquestionsWidget.routePath,
        requireAuth: true,
        builder: (context, params) => Phq9AllquestionsWidget(
          patientID: params.getParam(
            'patientID',
            ParamType.int,
          ),
        ),
      ),
      FFRoute(
        name: Gad7AllquestionsWidget.routeName,
        path: Gad7AllquestionsWidget.routePath,
        requireAuth: true,
        builder: (context, params) => Gad7AllquestionsWidget(
          patientID: params.getParam(
            'patientID',
            ParamType.int,
          ),
        ),
      ),
      FFRoute(
        name: Pcl9AllquestionsWidget.routeName,
        path: Pcl9AllquestionsWidget.routePath,
        requireAuth: true,
        builder: (context, params) => Pcl9AllquestionsWidget(
          patientID: params.getParam(
            'patientID',
            ParamType.int,
          ),
        ),
      ),
      FFRoute(
        name: ConversationThreadWidget.routeName,
        path: ConversationThreadWidget.routePath,
        builder: (context, params) => ConversationThreadWidget(
          sessionID: params.getParam(
            'sessionID',
            ParamType.String,
          ),
          userID: params.getParam(
            'userID',
            ParamType.int,
          ),
        ),
      ),
      FFRoute(
        name: TherapistUniqueNoteWidget.routeName,
        path: TherapistUniqueNoteWidget.routePath,
        requireAuth: true,
        builder: (context, params) => TherapistUniqueNoteWidget(
          useId: params.getParam(
            'useId',
            ParamType.int,
          ),
          noteId: params.getParam(
            'noteId',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: TherapistNotesWidget.routeName,
        path: TherapistNotesWidget.routePath,
        requireAuth: true,
        builder: (context, params) => TherapistNotesWidget(
          patientId: params.getParam(
            'patientId',
            ParamType.int,
          ),
        ),
      ),
      FFRoute(
        name: PatientUniqueNoteWidget.routeName,
        path: PatientUniqueNoteWidget.routePath,
        requireAuth: true,
        builder: (context, params) => PatientUniqueNoteWidget(
          noteId: params.getParam(
            'noteId',
            ParamType.String,
          ),
          patientId: params.getParam(
            'patientId',
            ParamType.int,
          ),
        ),
      ),
      FFRoute(
        name: MainPageWidget.routeName,
        path: MainPageWidget.routePath,
        requireAuth: true,
        builder: (context, params) => MainPageWidget(),
      ),
      FFRoute(
        name: SchedulePageWidget.routeName,
        path: SchedulePageWidget.routePath,
        requireAuth: true,
        builder: (context, params) => SchedulePageWidget(),
      ),
      FFRoute(
        name: PatientChatPageWidget.routeName,
        path: PatientChatPageWidget.routePath,
        requireAuth: true,
        builder: (context, params) => PatientChatPageWidget(
          patientId: params.getParam(
            'patientId',
            ParamType.int,
          ),
          name: params.getParam(
            'name',
            ParamType.String,
          ),
          surname: params.getParam(
            'surname',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: PatientSessionHistoryWidget.routeName,
        path: PatientSessionHistoryWidget.routePath,
        requireAuth: true,
        builder: (context, params) => PatientSessionHistoryWidget(
          patientName: params.getParam(
            'patientName',
            ParamType.String,
          ),
          patientLastName: params.getParam(
            'patientLastName',
            ParamType.String,
          ),
          patientid: params.getParam(
            'patientid',
            ParamType.int,
          ),
        ),
      ),
      FFRoute(
        name: TransciptionPageWidget.routeName,
        path: TransciptionPageWidget.routePath,
        builder: (context, params) => TransciptionPageWidget(
          pantientId: params.getParam(
            'pantientId',
            ParamType.int,
          ),
          transcriptionid: params.getParam(
            'transcriptionid',
            ParamType.String,
          ),
          patientName: params.getParam(
            'patientName',
            ParamType.String,
          ),
          patientLastName: params.getParam(
            'patientLastName',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: TranscriptionAIAnalysisWidget.routeName,
        path: TranscriptionAIAnalysisWidget.routePath,
        builder: (context, params) => TranscriptionAIAnalysisWidget(
          patientid: params.getParam(
            'patientid',
            ParamType.int,
          ),
          transcriptionid: params.getParam(
            'transcriptionid',
            ParamType.String,
          ),
          selectedAnalysis: params.getParam(
            'selectedAnalysis',
            ParamType.JSON,
          ),
          patientName: params.getParam(
            'patientName',
            ParamType.String,
          ),
          patientLastName: params.getParam(
            'patientLastName',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: ChatboInstructionsPageWidget.routeName,
        path: ChatboInstructionsPageWidget.routePath,
        builder: (context, params) => ChatboInstructionsPageWidget(
          patientid: params.getParam(
            'patientid',
            ParamType.int,
          ),
        ),
      ),
      FFRoute(
        name: PreviousAIAnalysesWidget.routeName,
        path: PreviousAIAnalysesWidget.routePath,
        builder: (context, params) => PreviousAIAnalysesWidget(
          patientid: params.getParam(
            'patientid',
            ParamType.int,
          ),
          transcriptionid: params.getParam(
            'transcriptionid',
            ParamType.String,
          ),
          patientName: params.getParam(
            'patientName',
            ParamType.String,
          ),
          patientLastName: params.getParam(
            'patientLastName',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: $simple_calendar_i0a8ud.HomePointWidget.routeName,
        path: $simple_calendar_i0a8ud.HomePointWidget.routePath,
        builder: (context, params) => $simple_calendar_i0a8ud.HomePointWidget(),
      )
    ].map((r) => r.toRoute(appStateNotifier)).toList(),
  );
}

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo {
    final possibleKeys = [
      '__transition_info__',
      '__transition_info__simple_calendar_i0a8ud'
    ];
    for (final key in possibleKeys) {
      if (extraMap.containsKey(key)) {
        return extraMap[key] as TransitionInfo;
      }
    }
    return TransitionInfo.appDefault();
  }
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/login';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.white,
                  child: Image.asset(
                    'assets/images/best.png',
                    fit: BoxFit.contain,
                  ),
                )
              : SelectionArea(child: page);

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    curve: transitionInfo.transitionType ==
                            PageTransitionType.scale
                        ? const Interval(0.0, 0.5)
                        : Curves.linear,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}

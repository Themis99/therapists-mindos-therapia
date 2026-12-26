import 'package:flutter/material.dart';

import 'package:therapists_mind_os_therapia/main.dart' show MyApp;

void setAppLanguage(BuildContext context, String language) =>
    MyApp.of(context).setLocale(language);

void setDarkModeSetting(BuildContext context, ThemeMode themeMode) =>
    MyApp.of(context).setThemeMode(themeMode);

void setTextScaleFactorSetting(BuildContext context, double textScaleFactor) =>
    MyApp.of(context).setTextScaleFactor(textScaleFactor);

void incrementTextScaleFactorSetting(BuildContext context, double incrementValue) =>
    MyApp.of(context).incrementTextScaleFactor(incrementValue);

String getCurrentRoute(BuildContext context) =>
    context.mounted ? MyApp.of(context).getRoute() : '';

List<String> getCurrentRouteStack(BuildContext context) =>
    context.mounted ? MyApp.of(context).getRouteStack() : [];

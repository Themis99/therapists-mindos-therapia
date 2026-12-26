import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import 'package:ff_commons/flutter_flow/lat_lng.dart';
import 'package:ff_commons/flutter_flow/place.dart';
import 'package:ff_commons/flutter_flow/uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';

bool isPastCalendarDay(
  DateTime? day,
  DateTime today,
) {
  if (day == null) return true;

  final date = DateTime(day.year, day.month, day.day);
  final currentDate = DateTime(today.year, today.month, today.day);

  return date.isBefore(currentDate);
}

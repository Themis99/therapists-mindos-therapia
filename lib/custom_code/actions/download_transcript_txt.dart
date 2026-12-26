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

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:universal_html/html.dart' as html;

Future downloadTranscriptTxt(
  String? fullText,
  String? sessionDate,
  String? sessionTime,
  String? patientName,
  String? therapistName,
  String? languageCode,
) async {
  final body = (fullText ?? '').trim();
  if (body.isEmpty || !kIsWeb) return;

  final lang = (languageCode ?? 'el').trim().toLowerCase();
  final isEn = lang.startsWith('en');

  final dateStr = (sessionDate ?? '').trim();
  final timeStr = (sessionTime ?? '').trim();
  final patientStr = (patientName ?? '').trim();
  final therapistStr = (therapistName ?? '').trim();

  final buffer = StringBuffer('\uFEFF');
  buffer.writeln(
    isEn
        ? 'MindOs-Therapia - Session Transcript'
        : 'MindOs-Therapia - Απομαγνητοφώνηση Συνεδρίας',
  );
  if (dateStr.isNotEmpty) {
    buffer.writeln(isEn ? 'Date: $dateStr' : 'Ημερομηνία: $dateStr');
  }
  if (timeStr.isNotEmpty) {
    buffer.writeln(isEn ? 'Time: $timeStr' : 'Ώρα: $timeStr');
  }
  if (patientStr.isNotEmpty) {
    buffer
        .writeln(isEn ? 'Patient: $patientStr' : 'Θεραπευόμενος: $patientStr');
  }
  if (therapistStr.isNotEmpty) {
    buffer.writeln(
        isEn ? 'Therapist: $therapistStr' : 'Θεραπευτής: $therapistStr');
  }
  buffer.writeln('==================================================');
  buffer.writeln();
  buffer.writeln(body);

  final safeDate = dateStr.replaceAll(RegExp(r'[^0-9A-Za-z_-]'), '');
  final safeTime =
      timeStr.replaceAll(':', '-').replaceAll(RegExp(r'[^0-9A-Za-z_-]'), '');
  final parts = <String>['MindOs_Transcript'];
  if (safeDate.isNotEmpty) parts.add(safeDate);
  if (safeTime.isNotEmpty) parts.add(safeTime);
  final fileName = '${parts.join('_')}.txt';

  try {
    final bytes = utf8.encode(buffer.toString());
    final blob = html.Blob([bytes], 'text/plain;charset=utf-8');
    final objectUrl = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: objectUrl)
      ..style.display = 'none'
      ..download = fileName;

    html.document.body?.children.add(anchor);
    anchor.click();
    html.document.body?.children.remove(anchor);

    Future<void>.delayed(const Duration(seconds: 2), () {
      try {
        html.Url.revokeObjectUrl(objectUrl);
      } catch (_) {}
    });
  } catch (e) {
    debugPrint('[downloadTranscriptTxt] Failed: $e');
  }
}

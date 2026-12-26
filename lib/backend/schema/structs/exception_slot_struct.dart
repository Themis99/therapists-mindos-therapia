// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// One Athens calendar date and hourly closure start.
class ExceptionSlotStruct extends BaseStruct {
  ExceptionSlotStruct({
    /// ExceptionSlot.date
    String? date,

    /// ExceptionSlot.hour
    int? hour,
  })  : _date = date,
        _hour = hour;

  // "date" field.
  String? _date;
  String get date => _date ?? '';
  set date(String? val) => _date = val;

  bool hasDate() => _date != null;

  // "hour" field.
  int? _hour;
  int get hour => _hour ?? 0;
  set hour(int? val) => _hour = val;

  void incrementHour(int amount) => hour = hour + amount;

  bool hasHour() => _hour != null;

  static ExceptionSlotStruct fromMap(Map<String, dynamic> data) =>
      ExceptionSlotStruct(
        date: data['date'] as String?,
        hour: castToType<int>(data['hour']),
      );

  static ExceptionSlotStruct? maybeFromMap(dynamic data) => data is Map
      ? ExceptionSlotStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'date': _date,
        'hour': _hour,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'date': serializeParam(
          _date,
          ParamType.String,
        ),
        'hour': serializeParam(
          _hour,
          ParamType.int,
        ),
      }.withoutNulls;

  static ExceptionSlotStruct fromSerializableMap(Map<String, dynamic> data) =>
      ExceptionSlotStruct(
        date: deserializeParam(
          data['date'],
          ParamType.String,
          false,
        ),
        hour: deserializeParam(
          data['hour'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ExceptionSlotStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ExceptionSlotStruct &&
        date == other.date &&
        hour == other.hour;
  }

  @override
  int get hashCode => const ListEquality().hash([date, hour]);
}

ExceptionSlotStruct createExceptionSlotStruct({
  String? date,
  int? hour,
}) =>
    ExceptionSlotStruct(
      date: date,
      hour: hour,
    );

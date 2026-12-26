// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// One recurring therapist start hour using ISO weekday numbering.
class WeeklySlotStruct extends BaseStruct {
  WeeklySlotStruct({
    /// WeeklySlot.weekday
    int? weekday,

    /// WeeklySlot.hour
    int? hour,
  })  : _weekday = weekday,
        _hour = hour;

  // "weekday" field.
  int? _weekday;
  int get weekday => _weekday ?? 0;
  set weekday(int? val) => _weekday = val;

  void incrementWeekday(int amount) => weekday = weekday + amount;

  bool hasWeekday() => _weekday != null;

  // "hour" field.
  int? _hour;
  int get hour => _hour ?? 0;
  set hour(int? val) => _hour = val;

  void incrementHour(int amount) => hour = hour + amount;

  bool hasHour() => _hour != null;

  static WeeklySlotStruct fromMap(Map<String, dynamic> data) =>
      WeeklySlotStruct(
        weekday: castToType<int>(data['weekday']),
        hour: castToType<int>(data['hour']),
      );

  static WeeklySlotStruct? maybeFromMap(dynamic data) => data is Map
      ? WeeklySlotStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'weekday': _weekday,
        'hour': _hour,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'weekday': serializeParam(
          _weekday,
          ParamType.int,
        ),
        'hour': serializeParam(
          _hour,
          ParamType.int,
        ),
      }.withoutNulls;

  static WeeklySlotStruct fromSerializableMap(Map<String, dynamic> data) =>
      WeeklySlotStruct(
        weekday: deserializeParam(
          data['weekday'],
          ParamType.int,
          false,
        ),
        hour: deserializeParam(
          data['hour'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'WeeklySlotStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is WeeklySlotStruct &&
        weekday == other.weekday &&
        hour == other.hour;
  }

  @override
  int get hashCode => const ListEquality().hash([weekday, hour]);
}

WeeklySlotStruct createWeeklySlotStruct({
  int? weekday,
  int? hour,
}) =>
    WeeklySlotStruct(
      weekday: weekday,
      hour: hour,
    );

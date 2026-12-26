// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Persisted therapist hourly closure retaining its integer id.
class TherapistClosureStruct extends BaseStruct {
  TherapistClosureStruct({
    /// TherapistClosure.id
    int? id,

    /// TherapistClosure.date
    String? date,

    /// TherapistClosure.hour
    int? hour,

    /// TherapistClosure.reason
    String? reason,

    /// TherapistClosure.revokedAt
    String? revokedAt,
  })  : _id = id,
        _date = date,
        _hour = hour,
        _reason = reason,
        _revokedAt = revokedAt;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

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

  // "reason" field.
  String? _reason;
  String get reason => _reason ?? '';
  set reason(String? val) => _reason = val;

  bool hasReason() => _reason != null;

  // "revokedAt" field.
  String? _revokedAt;
  String get revokedAt => _revokedAt ?? '';
  set revokedAt(String? val) => _revokedAt = val;

  bool hasRevokedAt() => _revokedAt != null;

  static TherapistClosureStruct fromMap(Map<String, dynamic> data) =>
      TherapistClosureStruct(
        id: castToType<int>(data['id']),
        date: data['date'] as String?,
        hour: castToType<int>(data['hour']),
        reason: data['reason'] as String?,
        revokedAt: data['revokedAt'] as String?,
      );

  static TherapistClosureStruct? maybeFromMap(dynamic data) => data is Map
      ? TherapistClosureStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'date': _date,
        'hour': _hour,
        'reason': _reason,
        'revokedAt': _revokedAt,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'date': serializeParam(
          _date,
          ParamType.String,
        ),
        'hour': serializeParam(
          _hour,
          ParamType.int,
        ),
        'reason': serializeParam(
          _reason,
          ParamType.String,
        ),
        'revokedAt': serializeParam(
          _revokedAt,
          ParamType.String,
        ),
      }.withoutNulls;

  static TherapistClosureStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      TherapistClosureStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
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
        reason: deserializeParam(
          data['reason'],
          ParamType.String,
          false,
        ),
        revokedAt: deserializeParam(
          data['revokedAt'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'TherapistClosureStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TherapistClosureStruct &&
        id == other.id &&
        date == other.date &&
        hour == other.hour &&
        reason == other.reason &&
        revokedAt == other.revokedAt;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, date, hour, reason, revokedAt]);
}

TherapistClosureStruct createTherapistClosureStruct({
  int? id,
  String? date,
  int? hour,
  String? reason,
  String? revokedAt,
}) =>
    TherapistClosureStruct(
      id: id,
      date: date,
      hour: hour,
      reason: reason,
      revokedAt: revokedAt,
    );

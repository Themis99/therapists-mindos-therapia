// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Session returned by closure impact preview.
class AffectedSessionStruct extends BaseStruct {
  AffectedSessionStruct({
    /// AffectedSession.id
    String? id,

    /// AffectedSession.startsAt
    String? startsAt,

    /// AffectedSession.canCancel
    bool? canCancel,
  })  : _id = id,
        _startsAt = startsAt,
        _canCancel = canCancel;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "startsAt" field.
  String? _startsAt;
  String get startsAt => _startsAt ?? '';
  set startsAt(String? val) => _startsAt = val;

  bool hasStartsAt() => _startsAt != null;

  // "canCancel" field.
  bool? _canCancel;
  bool get canCancel => _canCancel ?? false;
  set canCancel(bool? val) => _canCancel = val;

  bool hasCanCancel() => _canCancel != null;

  static AffectedSessionStruct fromMap(Map<String, dynamic> data) =>
      AffectedSessionStruct(
        id: data['id'] as String?,
        startsAt: data['startsAt'] as String?,
        canCancel: data['canCancel'] as bool?,
      );

  static AffectedSessionStruct? maybeFromMap(dynamic data) => data is Map
      ? AffectedSessionStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'startsAt': _startsAt,
        'canCancel': _canCancel,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'startsAt': serializeParam(
          _startsAt,
          ParamType.String,
        ),
        'canCancel': serializeParam(
          _canCancel,
          ParamType.bool,
        ),
      }.withoutNulls;

  static AffectedSessionStruct fromSerializableMap(Map<String, dynamic> data) =>
      AffectedSessionStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        startsAt: deserializeParam(
          data['startsAt'],
          ParamType.String,
          false,
        ),
        canCancel: deserializeParam(
          data['canCancel'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'AffectedSessionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is AffectedSessionStruct &&
        id == other.id &&
        startsAt == other.startsAt &&
        canCancel == other.canCancel;
  }

  @override
  int get hashCode => const ListEquality().hash([id, startsAt, canCancel]);
}

AffectedSessionStruct createAffectedSessionStruct({
  String? id,
  String? startsAt,
  bool? canCancel,
}) =>
    AffectedSessionStruct(
      id: id,
      startsAt: startsAt,
      canCancel: canCancel,
    );

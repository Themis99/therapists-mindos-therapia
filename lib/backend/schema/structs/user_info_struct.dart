// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserInfoStruct extends BaseStruct {
  UserInfoStruct({
    String? therapistName,
    String? therapistLastName,
    String? email,
    String? phone,
  })  : _therapistName = therapistName,
        _therapistLastName = therapistLastName,
        _email = email,
        _phone = phone;

  // "therapistName" field.
  String? _therapistName;
  String get therapistName => _therapistName ?? '';
  set therapistName(String? val) => _therapistName = val;

  bool hasTherapistName() => _therapistName != null;

  // "therapistLastName" field.
  String? _therapistLastName;
  String get therapistLastName => _therapistLastName ?? '';
  set therapistLastName(String? val) => _therapistLastName = val;

  bool hasTherapistLastName() => _therapistLastName != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  // "phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  set phone(String? val) => _phone = val;

  bool hasPhone() => _phone != null;

  static UserInfoStruct fromMap(Map<String, dynamic> data) => UserInfoStruct(
        therapistName: data['therapistName'] as String?,
        therapistLastName: data['therapistLastName'] as String?,
        email: data['email'] as String?,
        phone: data['phone'] as String?,
      );

  static UserInfoStruct? maybeFromMap(dynamic data) =>
      data is Map ? UserInfoStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'therapistName': _therapistName,
        'therapistLastName': _therapistLastName,
        'email': _email,
        'phone': _phone,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'therapistName': serializeParam(
          _therapistName,
          ParamType.String,
        ),
        'therapistLastName': serializeParam(
          _therapistLastName,
          ParamType.String,
        ),
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
        'phone': serializeParam(
          _phone,
          ParamType.String,
        ),
      }.withoutNulls;

  static UserInfoStruct fromSerializableMap(Map<String, dynamic> data) =>
      UserInfoStruct(
        therapistName: deserializeParam(
          data['therapistName'],
          ParamType.String,
          false,
        ),
        therapistLastName: deserializeParam(
          data['therapistLastName'],
          ParamType.String,
          false,
        ),
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
        phone: deserializeParam(
          data['phone'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'UserInfoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is UserInfoStruct &&
        therapistName == other.therapistName &&
        therapistLastName == other.therapistLastName &&
        email == other.email &&
        phone == other.phone;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([therapistName, therapistLastName, email, phone]);
}

UserInfoStruct createUserInfoStruct({
  String? therapistName,
  String? therapistLastName,
  String? email,
  String? phone,
}) =>
    UserInfoStruct(
      therapistName: therapistName,
      therapistLastName: therapistLastName,
      email: email,
      phone: phone,
    );

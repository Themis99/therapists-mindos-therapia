import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _accessToken = prefs.getString('ff_accessToken') ?? _accessToken;
    });
    _safeInit(() {
      _refreshToken = prefs.getString('ff_refreshToken') ?? _refreshToken;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_userInfoTherapist')) {
        try {
          final serializedData =
              prefs.getString('ff_userInfoTherapist') ?? '{}';
          _userInfoTherapist =
              UserInfoStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _therapistImage = prefs.getString('ff_therapistImage') ?? _therapistImage;
    });
    _safeInit(() {
      _patientProfileView =
          prefs.getString('ff_patientProfileView') ?? _patientProfileView;
    });
    _safeInit(() {
      _languageSelected =
          prefs.getString('ff_languageSelected') ?? _languageSelected;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _accessToken = '';
  String get accessToken => _accessToken;
  set accessToken(String value) {
    _accessToken = value;
    prefs.setString('ff_accessToken', value);
  }

  String _refreshToken = '';
  String get refreshToken => _refreshToken;
  set refreshToken(String value) {
    _refreshToken = value;
    prefs.setString('ff_refreshToken', value);
  }

  List<bool> _pagesSelected = [
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false
  ];
  List<bool> get pagesSelected => _pagesSelected;
  set pagesSelected(List<bool> value) {
    _pagesSelected = value;
  }

  void addToPagesSelected(bool value) {
    pagesSelected.add(value);
  }

  void removeFromPagesSelected(bool value) {
    pagesSelected.remove(value);
  }

  void removeAtIndexFromPagesSelected(int index) {
    pagesSelected.removeAt(index);
  }

  void updatePagesSelectedAtIndex(
    int index,
    bool Function(bool) updateFn,
  ) {
    pagesSelected[index] = updateFn(_pagesSelected[index]);
  }

  void insertAtIndexInPagesSelected(int index, bool value) {
    pagesSelected.insert(index, value);
  }

  UserInfoStruct _userInfoTherapist = UserInfoStruct();
  UserInfoStruct get userInfoTherapist => _userInfoTherapist;
  set userInfoTherapist(UserInfoStruct value) {
    _userInfoTherapist = value;
    prefs.setString('ff_userInfoTherapist', value.serialize());
  }

  void updateUserInfoTherapistStruct(Function(UserInfoStruct) updateFn) {
    updateFn(_userInfoTherapist);
    prefs.setString('ff_userInfoTherapist', _userInfoTherapist.serialize());
  }

  String _therapistImage = '';
  String get therapistImage => _therapistImage;
  set therapistImage(String value) {
    _therapistImage = value;
    prefs.setString('ff_therapistImage', value);
  }

  String _patientProfileView = 'Προφίλ';
  String get patientProfileView => _patientProfileView;
  set patientProfileView(String value) {
    _patientProfileView = value;
    prefs.setString('ff_patientProfileView', value);
  }

  bool _isPendingDeletion = false;
  bool get isPendingDeletion => _isPendingDeletion;
  set isPendingDeletion(bool value) {
    _isPendingDeletion = value;
  }

  String _languageSelected = 'el';
  String get languageSelected => _languageSelected;
  set languageSelected(String value) {
    _languageSelected = value;
    prefs.setString('ff_languageSelected', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

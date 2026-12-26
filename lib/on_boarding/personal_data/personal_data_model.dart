import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'personal_data_widget.dart' show PersonalDataWidget;
import 'package:flutter/material.dart';

class PersonalDataModel extends FlutterFlowModel<PersonalDataWidget> {
  ///  Local state fields for this page.

  String? selectSex;

  String? selectCounty;

  List<String> selectLanguages = [];
  void addToSelectLanguages(String item) => selectLanguages.add(item);
  void removeFromSelectLanguages(String item) => selectLanguages.remove(item);
  void removeAtIndexFromSelectLanguages(int index) =>
      selectLanguages.removeAt(index);
  void insertAtIndexInSelectLanguages(int index, String item) =>
      selectLanguages.insert(index, item);
  void updateSelectLanguagesAtIndex(int index, Function(String) updateFn) =>
      selectLanguages[index] = updateFn(selectLanguages[index]);

  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  final formKey4 = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (getProfile)] action in PersonalData widget.
  ApiCallResponse? apiResultqm8;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'w9s2nay7' /* Το όνομα είναι απαραίτητο */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  String? _textController2Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'jh54l3dv' /* Το επίθετο είναι απαραίτητο */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  String? _textController3Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'w0b2nfua' /* Η ηλικία είναι απαραίτητη */,
      );
    }

    if (!RegExp('^(1[8-9]|[2-5][0-9]|6[0-5])\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '6kv0lbud' /* Η ηλικία πρέπει να είναι από 1... */,
      );
    }
    return null;
  }

  // State field(s) for sexChips widget.
  FormFieldController<List<String>>? sexChipsValueController;
  String? get sexChipsValue => sexChipsValueController?.value?.firstOrNull;
  set sexChipsValue(String? val) =>
      sexChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for countryChips widget.
  FormFieldController<List<String>>? countryChipsValueController;
  String? get countryChipsValue =>
      countryChipsValueController?.value?.firstOrNull;
  set countryChipsValue(String? val) =>
      countryChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for languagesChips widget.
  FormFieldController<List<String>>? languagesChipsValueController;
  List<String>? get languagesChipsValues =>
      languagesChipsValueController?.value;
  set languagesChipsValues(List<String>? val) =>
      languagesChipsValueController?.value = val;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  // Stores action output result for [Backend Call - API (changeProfile)] action in Button widget.
  ApiCallResponse? patchOutput;

  @override
  void initState(BuildContext context) {
    textController1Validator = _textController1Validator;
    textController2Validator = _textController2Validator;
    textController3Validator = _textController3Validator;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    textFieldFocusNode3?.dispose();
    textController3?.dispose();

    textFieldFocusNode4?.dispose();
    textController4?.dispose();
  }
}

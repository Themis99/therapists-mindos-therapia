import '/drawer/drawer_buttons/account_settings/account_settings_widget.dart';
import '/drawer/drawer_buttons/history/history_widget.dart';
import '/drawer/drawer_buttons/main_page_button/main_page_button_widget.dart';
import '/drawer/drawer_buttons/patients/patients_widget.dart';
import '/drawer/drawer_buttons/profile/profile_widget.dart';
import '/drawer/drawer_buttons/schedule/schedule_widget.dart';
import '/drawer/drawer_buttons/statistics/statistics_widget.dart';
import '/drawer/drawer_buttons/support/support_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'therapists_drawer_widget.dart' show TherapistsDrawerWidget;
import 'package:flutter/material.dart';

class TherapistsDrawerModel extends FlutterFlowModel<TherapistsDrawerWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for MouseRegion widget.
  bool mouseRegionHovered1 = false;
  // Model for MainPageButton component.
  late MainPageButtonModel mainPageButtonModel;
  // State field(s) for MouseRegion widget.
  bool mouseRegionHovered2 = false;
  // Model for AccountSettings component.
  late AccountSettingsModel accountSettingsModel;
  // State field(s) for MouseRegion widget.
  bool mouseRegionHovered3 = false;
  // Model for Profile component.
  late ProfileModel profileModel;
  // State field(s) for MouseRegion widget.
  bool mouseRegionHovered4 = false;
  // Model for Patients component.
  late PatientsModel patientsModel;
  // State field(s) for MouseRegion widget.
  bool mouseRegionHovered5 = false;
  // Model for Schedule component.
  late ScheduleModel scheduleModel;
  // State field(s) for MouseRegion widget.
  bool mouseRegionHovered6 = false;
  // Model for History component.
  late HistoryModel historyModel;
  // State field(s) for MouseRegion widget.
  bool mouseRegionHovered7 = false;
  // Model for Statistics component.
  late StatisticsModel statisticsModel;
  // State field(s) for MouseRegion widget.
  bool mouseRegionHovered8 = false;
  // Model for Support component.
  late SupportModel supportModel;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;

  @override
  void initState(BuildContext context) {
    mainPageButtonModel = createModel(context, () => MainPageButtonModel());
    accountSettingsModel = createModel(context, () => AccountSettingsModel());
    profileModel = createModel(context, () => ProfileModel());
    patientsModel = createModel(context, () => PatientsModel());
    scheduleModel = createModel(context, () => ScheduleModel());
    historyModel = createModel(context, () => HistoryModel());
    statisticsModel = createModel(context, () => StatisticsModel());
    supportModel = createModel(context, () => SupportModel());
  }

  @override
  void dispose() {
    mainPageButtonModel.dispose();
    accountSettingsModel.dispose();
    profileModel.dispose();
    patientsModel.dispose();
    scheduleModel.dispose();
    historyModel.dispose();
    statisticsModel.dispose();
    supportModel.dispose();
  }
}

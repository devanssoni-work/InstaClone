import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/profile/createdialog/createdialog_widget.dart';
import '/profile/profiledp/profiledp_widget.dart';
import '/profile/profileswitch/profileswitch_widget.dart';
import '/profile/storyhighlightsingle/storyhighlightsingle_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'profile_widget.dart' show ProfileWidget;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfileModel extends FlutterFlowModel<ProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for profiledp component.
  late ProfiledpModel profiledpModel;
  // Models for storyhighlightsingle dynamic component.
  late FlutterFlowDynamicModels<StoryhighlightsingleModel>
      storyhighlightsingleModels;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  @override
  void initState(BuildContext context) {
    profiledpModel = createModel(context, () => ProfiledpModel());
    storyhighlightsingleModels =
        FlutterFlowDynamicModels(() => StoryhighlightsingleModel());
  }

  @override
  void dispose() {
    profiledpModel.dispose();
    storyhighlightsingleModels.dispose();
    tabBarController?.dispose();
  }
}

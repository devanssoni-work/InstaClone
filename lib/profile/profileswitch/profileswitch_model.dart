import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/profile/profileswitchsingle/profileswitchsingle_widget.dart';
import 'dart:ui';
import 'profileswitch_widget.dart' show ProfileswitchWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfileswitchModel extends FlutterFlowModel<ProfileswitchWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for profileswitchsingle component.
  late ProfileswitchsingleModel profileswitchsingleModel1;
  // Model for profileswitchsingle component.
  late ProfileswitchsingleModel profileswitchsingleModel2;
  // Model for profileswitchsingle component.
  late ProfileswitchsingleModel profileswitchsingleModel3;

  @override
  void initState(BuildContext context) {
    profileswitchsingleModel1 =
        createModel(context, () => ProfileswitchsingleModel());
    profileswitchsingleModel2 =
        createModel(context, () => ProfileswitchsingleModel());
    profileswitchsingleModel3 =
        createModel(context, () => ProfileswitchsingleModel());
  }

  @override
  void dispose() {
    profileswitchsingleModel1.dispose();
    profileswitchsingleModel2.dispose();
    profileswitchsingleModel3.dispose();
  }
}

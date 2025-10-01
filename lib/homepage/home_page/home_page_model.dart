import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/homepage/newpost/newpost_widget.dart';
import '/homepage/storysectionhomepage/storysectionhomepage_widget.dart';
import 'dart:ui';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for storysectionhomepage component.
  late StorysectionhomepageModel storysectionhomepageModel;
  // Models for newpost dynamic component.
  late FlutterFlowDynamicModels<NewpostModel> newpostModels;

  @override
  void initState(BuildContext context) {
    storysectionhomepageModel =
        createModel(context, () => StorysectionhomepageModel());
    newpostModels = FlutterFlowDynamicModels(() => NewpostModel());
  }

  @override
  void dispose() {
    storysectionhomepageModel.dispose();
    newpostModels.dispose();
  }
}

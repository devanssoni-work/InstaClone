import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/homepage/mystorycompo/mystorycompo_widget.dart';
import '/homepage/storycompo/storycompo_widget.dart';
import 'dart:ui';
import 'storysectionhomepage_widget.dart' show StorysectionhomepageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StorysectionhomepageModel
    extends FlutterFlowModel<StorysectionhomepageWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for mystorycompo component.
  late MystorycompoModel mystorycompoModel;
  // Models for storycompo dynamic component.
  late FlutterFlowDynamicModels<StorycompoModel> storycompoModels;

  @override
  void initState(BuildContext context) {
    mystorycompoModel = createModel(context, () => MystorycompoModel());
    storycompoModels = FlutterFlowDynamicModels(() => StorycompoModel());
  }

  @override
  void dispose() {
    mystorycompoModel.dispose();
    storycompoModels.dispose();
  }
}

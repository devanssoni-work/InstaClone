import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/homepage/mystorycompo/mystorycompo_widget.dart';
import '/homepage/storycompo/storycompo_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'storysectionhomepage_model.dart';
export 'storysectionhomepage_model.dart';

class StorysectionhomepageWidget extends StatefulWidget {
  const StorysectionhomepageWidget({super.key});

  @override
  State<StorysectionhomepageWidget> createState() =>
      _StorysectionhomepageWidgetState();
}

class _StorysectionhomepageWidgetState
    extends State<StorysectionhomepageWidget> {
  late StorysectionhomepageModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StorysectionhomepageModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      width: MediaQuery.sizeOf(context).width * 1.0,
      decoration: BoxDecoration(),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 100.0,
              height: 120.0,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).primaryBackground,
              ),
              child: Align(
                alignment: AlignmentDirectional(0.0, -1.0),
                child: wrapWithModel(
                  model: _model.mystorycompoModel,
                  updateCallback: () => safeSetState(() {}),
                  child: MystorycompoWidget(),
                ),
              ),
            ),
            Container(
              width: MediaQuery.sizeOf(context).width * 0.8,
              height: 120.0,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).primaryBackground,
              ),
              child: Builder(
                builder: (context) {
                  final storys = FFAppState().storys.toList();

                  return ListView.separated(
                    padding: EdgeInsets.zero,
                    scrollDirection: Axis.horizontal,
                    itemCount: storys.length,
                    separatorBuilder: (_, __) => SizedBox(width: 5.0),
                    itemBuilder: (context, storysIndex) {
                      final storysItem = storys[storysIndex];
                      return Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 3.0, 0.0, 0.0),
                        child: wrapWithModel(
                          model: _model.storycompoModels.getModel(
                            storysItem.username,
                            storysIndex,
                          ),
                          updateCallback: () => safeSetState(() {}),
                          child: StorycompoWidget(
                            key: Key(
                              'Keyjug_${storysItem.username}',
                            ),
                            username: valueOrDefault<String>(
                              storysItem.username,
                              'username',
                            ),
                            dp: valueOrDefault<String>(
                              storysItem.dp,
                              'dp',
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

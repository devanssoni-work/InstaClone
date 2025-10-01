import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/profile/createsinglecompo/createsinglecompo_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'createdialog_model.dart';
export 'createdialog_model.dart';

class CreatedialogWidget extends StatefulWidget {
  const CreatedialogWidget({super.key});

  @override
  State<CreatedialogWidget> createState() => _CreatedialogWidgetState();
}

class _CreatedialogWidgetState extends State<CreatedialogWidget> {
  late CreatedialogModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CreatedialogModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(0.0),
          bottomRight: Radius.circular(0.0),
          topLeft: Radius.circular(24.0),
          topRight: Radius.circular(24.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(15.0, 5.0, 15.0, 5.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            SizedBox(
              width: 40.0,
              child: Divider(
                thickness: 3.0,
                color: FlutterFlowTheme.of(context).secondaryText,
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
              child: Text(
                'Create',
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).titleMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight:
                            FlutterFlowTheme.of(context).titleMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).primaryText,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).titleMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleMedium.fontStyle,
                    ),
              ),
            ),
            Flexible(
              child: wrapWithModel(
                model: _model.createsinglecompoModel1,
                updateCallback: () => safeSetState(() {}),
                updateOnChange: true,
                child: CreatesinglecompoWidget(
                  icon: FaIcon(
                    FontAwesomeIcons.film,
                    color: FlutterFlowTheme.of(context).primaryText,
                  ),
                  title: 'Reel',
                ),
              ),
            ),
            Flexible(
              child: wrapWithModel(
                model: _model.createsinglecompoModel2,
                updateCallback: () => safeSetState(() {}),
                child: CreatesinglecompoWidget(
                  icon: Icon(
                    Icons.grid_on_rounded,
                    color: FlutterFlowTheme.of(context).primaryText,
                  ),
                  title: 'Post',
                ),
              ),
            ),
            Flexible(
              child: wrapWithModel(
                model: _model.createsinglecompoModel3,
                updateCallback: () => safeSetState(() {}),
                child: CreatesinglecompoWidget(
                  icon: Icon(
                    Icons.history_toggle_off_sharp,
                    color: FlutterFlowTheme.of(context).primaryText,
                  ),
                  title: 'Story',
                ),
              ),
            ),
            Flexible(
              child: wrapWithModel(
                model: _model.createsinglecompoModel4,
                updateCallback: () => safeSetState(() {}),
                child: CreatesinglecompoWidget(
                  icon: FaIcon(
                    FontAwesomeIcons.history,
                    color: FlutterFlowTheme.of(context).primaryText,
                  ),
                  title: 'Story Highlight',
                ),
              ),
            ),
            Flexible(
              child: wrapWithModel(
                model: _model.createsinglecompoModel5,
                updateCallback: () => safeSetState(() {}),
                child: CreatesinglecompoWidget(
                  icon: Icon(
                    Icons.live_tv,
                    color: FlutterFlowTheme.of(context).primaryText,
                  ),
                  title: 'Live',
                ),
              ),
            ),
            Flexible(
              child: wrapWithModel(
                model: _model.createsinglecompoModel6,
                updateCallback: () => safeSetState(() {}),
                child: CreatesinglecompoWidget(
                  icon: Icon(
                    Icons.photo_filter_rounded,
                    color: FlutterFlowTheme.of(context).primaryText,
                  ),
                  title: 'AI',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

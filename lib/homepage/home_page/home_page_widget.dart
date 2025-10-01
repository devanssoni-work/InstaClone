import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/homepage/newpost/newpost_widget.dart';
import '/homepage/storysectionhomepage/storysectionhomepage_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'home_page_model.dart';
export 'home_page_model.dart';

class HomePageWidget extends StatefulWidget {
  const HomePageWidget({super.key});

  static String routeName = 'HomePage';
  static String routePath = '/homePage';

  @override
  State<HomePageWidget> createState() => _HomePageWidgetState();
}

class _HomePageWidgetState extends State<HomePageWidget> {
  late HomePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomePageModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          automaticallyImplyLeading: false,
          title: Text(
            'Instagram',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  font: GoogleFonts.lobster(
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                  ),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                ),
          ),
          actions: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 0.0),
              child: FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 40.0,
                fillColor: FlutterFlowTheme.of(context).primaryBackground,
                icon: Icon(
                  Icons.favorite_border_outlined,
                  color: FlutterFlowTheme.of(context).primaryText,
                  size: 24.0,
                ),
                onPressed: () {
                  print('Notification pressed ...');
                },
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 0.0),
              child: FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 40.0,
                fillColor: FlutterFlowTheme.of(context).primaryBackground,
                icon: Icon(
                  Icons.sms,
                  color: FlutterFlowTheme.of(context).primaryText,
                  size: 24.0,
                ),
                onPressed: () {
                  print('DM pressed ...');
                },
              ),
            ),
          ],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            primary: false,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                wrapWithModel(
                  model: _model.storysectionhomepageModel,
                  updateCallback: () => safeSetState(() {}),
                  child: StorysectionhomepageWidget(),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 4.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      final postss = FFAppState().posts.toList();

                      return ListView.separated(
                        padding: EdgeInsets.fromLTRB(
                          0,
                          6.0,
                          0,
                          0,
                        ),
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount: postss.length,
                        separatorBuilder: (_, __) => SizedBox(height: 10.0),
                        itemBuilder: (context, postssIndex) {
                          final postssItem = postss[postssIndex];
                          return Container(
                            child: wrapWithModel(
                              model: _model.newpostModels.getModel(
                                postssItem.username,
                                postssIndex,
                              ),
                              updateCallback: () => safeSetState(() {}),
                              child: NewpostWidget(
                                key: Key(
                                  'Keyiay_${postssItem.username}',
                                ),
                                username: postssItem.username,
                                image: postssItem.image,
                                likes: postssItem.likes,
                                comments: postssItem.comments,
                                shares: postssItem.shares,
                                postdescription: valueOrDefault<String>(
                                  postssItem.postdescription,
                                  'description',
                                ),
                                likpluscallback: () async {
                                  FFAppState().updatePostsAtIndex(
                                    postssIndex,
                                    (e) => e..incrementLikes(1),
                                  );
                                  safeSetState(() {});
                                },
                                commentpluscallback: () async {
                                  FFAppState().updatePostsAtIndex(
                                    postssIndex,
                                    (e) => e..incrementComments(1),
                                  );
                                  safeSetState(() {});
                                },
                                sharepluscallback: () async {
                                  FFAppState().updatePostsAtIndex(
                                    postssIndex,
                                    (e) => e..incrementShares(1),
                                  );
                                  safeSetState(() {});
                                },
                                likeminuscallback: () async {
                                  FFAppState().updatePostsAtIndex(
                                    postssIndex,
                                    (e) => e..incrementLikes(-1),
                                  );
                                  safeSetState(() {});
                                },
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
        ),
      ),
    );
  }
}

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'quizoption_model.dart';
export 'quizoption_model.dart';

class QuizoptionWidget extends StatefulWidget {
  const QuizoptionWidget({
    super.key,
    this.questionNum,
    this.questionName,
    this.isTrue,
  });

  final String? questionNum;
  final String? questionName;
  final bool? isTrue;

  @override
  State<QuizoptionWidget> createState() => _QuizoptionWidgetState();
}

class _QuizoptionWidgetState extends State<QuizoptionWidget> {
  late QuizoptionModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => QuizoptionModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        if (widget.isTrue!) {
          if (_model.isAnswered != null) {
            _model.isAnswered = null;
            safeSetState(() {});
            FFAppState().completedQuestions =
                FFAppState().completedQuestions + -1;
            safeSetState(() {});
            FFAppState().score = FFAppState().score + -1;
            safeSetState(() {});
          } else {
            _model.isAnswered = true;
            safeSetState(() {});
            FFAppState().completedQuestions =
                FFAppState().completedQuestions + 1;
            safeSetState(() {});
            FFAppState().score = FFAppState().score + 1;
            safeSetState(() {});
          }
        } else {
          if (_model.isAnswered != null) {
            _model.isAnswered = null;
            safeSetState(() {});
            FFAppState().completedQuestions =
                FFAppState().completedQuestions + -1;
            safeSetState(() {});
          } else {
            _model.isAnswered = false;
            safeSetState(() {});
            FFAppState().completedQuestions =
                FFAppState().completedQuestions + 1;
            safeSetState(() {});
          }
        }
      },
      child: Container(
        width: double.infinity,
        height: 60.0,
        decoration: BoxDecoration(
          color: valueOrDefault<Color>(
            () {
              if (_model.isAnswered == true) {
                return Color(0x557240FF);
              } else if (_model.isAnswered == false) {
                return Color(0x6CE81515);
              } else {
                return FlutterFlowTheme.of(context).primaryBackground;
              }
            }(),
            FlutterFlowTheme.of(context).secondaryBackground,
          ),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(0.0),
            bottomRight: Radius.circular(0.0),
            topLeft: Radius.circular(0.0),
            topRight: Radius.circular(0.0),
          ),
          border: Border.all(
            color: valueOrDefault<Color>(
              () {
                if (_model.isAnswered == true) {
                  return Color(0x937240FF);
                } else if (_model.isAnswered == false) {
                  return Color(0x98E81515);
                } else {
                  return Color(0xFFCDD6E2);
                }
              }(),
              FlutterFlowTheme.of(context).alternate,
            ),
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                width: 36.0,
                height: 36.0,
                decoration: BoxDecoration(
                  color: valueOrDefault<Color>(
                    () {
                      if (_model.isAnswered == true) {
                        return Color(0x937240FF);
                      } else if (_model.isAnswered == false) {
                        return Color(0x98E81515);
                      } else {
                        return Color(0x3ACDD6E2);
                      }
                    }(),
                    Color(0x00E0E3E7),
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: valueOrDefault<Color>(
                      () {
                        if (_model.isAnswered == true) {
                          return Color(0x937240FF);
                        } else if (_model.isAnswered == false) {
                          return Color(0x98E81515);
                        } else {
                          return Color(0x3ACDD6E2);
                        }
                      }(),
                      Color(0x00E0E3E7),
                    ),
                  ),
                ),
                child: Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Text(
                    valueOrDefault<String>(
                      widget.questionNum,
                      'a',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.lato(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).alternate,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 0.0, 0.0),
                child: Text(
                  valueOrDefault<String>(
                    widget.questionName,
                    'option a',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.lato(
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

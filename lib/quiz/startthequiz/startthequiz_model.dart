import '/components/quizoption_widget.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import '/index.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'startthequiz_widget.dart' show StartthequizWidget;
import 'package:flutter/material.dart';

class StartthequizModel extends FlutterFlowModel<StartthequizWidget> {
  ///  Local state fields for this page.

  int pageNavigation = 0;

  ///  State fields for stateful widgets in this page.

  InstantTimer? instantTimer;
  // State field(s) for Timer widget.
  final timerInitialTimeMs = 0;
  int timerMilliseconds = 0;
  String timerValue = StopWatchTimer.getDisplayTime(
    0,
    hours: false,
    milliSecond: false,
  );
  FlutterFlowTimerController timerController =
      FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countDown));

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Models for quizoption dynamic component.
  late FlutterFlowDynamicModels<QuizoptionModel> quizoptionModels1;
  // Models for quizoption dynamic component.
  late FlutterFlowDynamicModels<QuizoptionModel> quizoptionModels2;
  // Models for quizoption dynamic component.
  late FlutterFlowDynamicModels<QuizoptionModel> quizoptionModels3;
  // Models for quizoption dynamic component.
  late FlutterFlowDynamicModels<QuizoptionModel> quizoptionModels4;

  @override
  void initState(BuildContext context) {
    quizoptionModels1 = FlutterFlowDynamicModels(() => QuizoptionModel());
    quizoptionModels2 = FlutterFlowDynamicModels(() => QuizoptionModel());
    quizoptionModels3 = FlutterFlowDynamicModels(() => QuizoptionModel());
    quizoptionModels4 = FlutterFlowDynamicModels(() => QuizoptionModel());
  }

  @override
  void dispose() {
    instantTimer?.cancel();
    timerController.dispose();
    quizoptionModels1.dispose();
    quizoptionModels2.dispose();
    quizoptionModels3.dispose();
    quizoptionModels4.dispose();
  }
}

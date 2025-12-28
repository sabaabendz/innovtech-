import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'quizupdate_copy2_widget.dart' show QuizupdateCopy2Widget;
import 'package:flutter/material.dart';

class QuizupdateCopy2Model extends FlutterFlowModel<QuizupdateCopy2Widget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - Read Document] action in quizupdateCopy2 widget.
  QuizRecord? getQuestions;
  // Stores action output result for [Backend Call - Read Document] action in quizupdateCopy2 widget.
  QuestionARecord? getoptionA;
  // Stores action output result for [Backend Call - Read Document] action in quizupdateCopy2 widget.
  QuestionBRecord? getoptionb;
  // Stores action output result for [Backend Call - Read Document] action in quizupdateCopy2 widget.
  QuestionCRecord? getoptionC;
  // Stores action output result for [Backend Call - Read Document] action in quizupdateCopy2 widget.
  QuestionDRecord? getoptionD;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode5;
  TextEditingController? textController5;
  String? Function(BuildContext, String?)? textController5Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    textFieldFocusNode3?.dispose();
    textController3?.dispose();

    textFieldFocusNode4?.dispose();
    textController4?.dispose();

    textFieldFocusNode5?.dispose();
    textController5?.dispose();
  }
}

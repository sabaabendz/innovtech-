import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'test_chat_widget.dart' show TestChatWidget;
import 'package:flutter/material.dart';

class TestChatModel extends FlutterFlowModel<TestChatWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (gemini)] action in IconButton widget.
  ApiCallResponse? apiResult268;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (gemini)] action in Button widget.
  ApiCallResponse? apiResultrz9;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}

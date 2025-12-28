import '/flutter_flow/flutter_flow_util.dart';
import 'sign_up_verify_widget.dart' show SignUpVerifyWidget;
import 'package:flutter/material.dart';

class SignUpVerifyModel extends FlutterFlowModel<SignUpVerifyWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;

  @override
  void initState(BuildContext context) {
    pinCodeController = TextEditingController();
  }

  @override
  void dispose() {
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();
  }
}

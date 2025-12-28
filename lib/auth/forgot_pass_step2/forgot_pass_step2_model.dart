import '/flutter_flow/flutter_flow_util.dart';
import 'forgot_pass_step2_widget.dart' show ForgotPassStep2Widget;
import 'package:flutter/material.dart';

class ForgotPassStep2Model extends FlutterFlowModel<ForgotPassStep2Widget> {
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

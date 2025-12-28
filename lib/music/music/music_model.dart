import '/components/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'music_widget.dart' show MusicWidget;
import 'package:flutter/material.dart';

class MusicModel extends FlutterFlowModel<MusicWidget> {
  ///  Local state fields for this page.

  String choosenAccess = 'All';

  ///  State fields for stateful widgets in this page.

  // Model for navBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    navBarModel.dispose();
  }
}

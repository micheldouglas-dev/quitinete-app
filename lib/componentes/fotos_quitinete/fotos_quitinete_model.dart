import '/flutter_flow/flutter_flow_util.dart';
import 'fotos_quitinete_widget.dart' show FotosQuitineteWidget;
import 'package:flutter/material.dart';

class FotosQuitineteModel extends FlutterFlowModel<FotosQuitineteWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Slide_Imagens_Quitinete widget.
  PageController? slideImagensQuitineteController;

  int get slideImagensQuitineteCurrentIndex =>
      slideImagensQuitineteController != null &&
              slideImagensQuitineteController!.hasClients &&
              slideImagensQuitineteController!.page != null
          ? slideImagensQuitineteController!.page!.round()
          : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

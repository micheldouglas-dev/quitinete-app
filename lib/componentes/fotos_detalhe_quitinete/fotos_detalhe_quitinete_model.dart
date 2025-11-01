import '/flutter_flow/flutter_flow_util.dart';
import 'fotos_detalhe_quitinete_widget.dart' show FotosDetalheQuitineteWidget;
import 'package:flutter/material.dart';

class FotosDetalheQuitineteModel
    extends FlutterFlowModel<FotosDetalheQuitineteWidget> {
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

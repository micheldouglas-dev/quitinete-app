import '/componentes/barra_navegacao/barra_navegacao_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pagina_chat_widget.dart' show PaginaChatWidget;
import 'package:flutter/material.dart';

class PaginaChatModel extends FlutterFlowModel<PaginaChatWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for BarraAbas widget.
  TabController? barraAbasController;
  int get barraAbasCurrentIndex =>
      barraAbasController != null ? barraAbasController!.index : 0;
  int get barraAbasPreviousIndex =>
      barraAbasController != null ? barraAbasController!.previousIndex : 0;

  // Model for BarraNavegacao component.
  late BarraNavegacaoModel barraNavegacaoModel;

  @override
  void initState(BuildContext context) {
    barraNavegacaoModel = createModel(context, () => BarraNavegacaoModel());
  }

  @override
  void dispose() {
    barraAbasController?.dispose();
    barraNavegacaoModel.dispose();
  }
}

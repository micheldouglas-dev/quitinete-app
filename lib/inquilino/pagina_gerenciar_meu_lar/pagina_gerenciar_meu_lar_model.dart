import '/componentes/barra_navegacao/barra_navegacao_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pagina_gerenciar_meu_lar_widget.dart' show PaginaGerenciarMeuLarWidget;
import 'package:flutter/material.dart';

class PaginaGerenciarMeuLarModel
    extends FlutterFlowModel<PaginaGerenciarMeuLarWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for BarraNavegacao component.
  late BarraNavegacaoModel barraNavegacaoModel;

  @override
  void initState(BuildContext context) {
    barraNavegacaoModel = createModel(context, () => BarraNavegacaoModel());
  }

  @override
  void dispose() {
    barraNavegacaoModel.dispose();
  }
}

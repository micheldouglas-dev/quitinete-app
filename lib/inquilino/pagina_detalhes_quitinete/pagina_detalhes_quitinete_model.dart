import '/backend/supabase/supabase.dart';
import '/componentes/fotos_detalhe_quitinete/fotos_detalhe_quitinete_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pagina_detalhes_quitinete_widget.dart'
    show PaginaDetalhesQuitineteWidget;
import 'package:flutter/material.dart';

class PaginaDetalhesQuitineteModel
    extends FlutterFlowModel<PaginaDetalhesQuitineteWidget> {
  ///  Local state fields for this page.

  double offsetX = 0.0;

  List<FavoritosRow> favoritos = [];
  void addToFavoritos(FavoritosRow item) => favoritos.add(item);
  void removeFromFavoritos(FavoritosRow item) => favoritos.remove(item);
  void removeAtIndexFromFavoritos(int index) => favoritos.removeAt(index);
  void insertAtIndexInFavoritos(int index, FavoritosRow item) =>
      favoritos.insert(index, item);
  void updateFavoritosAtIndex(int index, Function(FavoritosRow) updateFn) =>
      favoritos[index] = updateFn(favoritos[index]);

  ///  State fields for stateful widgets in this page.

  // Model for FotosDetalheQuitinete component.
  late FotosDetalheQuitineteModel fotosDetalheQuitineteModel;

  @override
  void initState(BuildContext context) {
    fotosDetalheQuitineteModel =
        createModel(context, () => FotosDetalheQuitineteModel());
  }

  @override
  void dispose() {
    fotosDetalheQuitineteModel.dispose();
  }
}

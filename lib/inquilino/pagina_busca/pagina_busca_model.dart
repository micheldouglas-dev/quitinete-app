import '/backend/supabase/supabase.dart';
import '/componentes/barra_navegacao/barra_navegacao_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'pagina_busca_widget.dart' show PaginaBuscaWidget;
import 'package:flutter/material.dart';

class PaginaBuscaModel extends FlutterFlowModel<PaginaBuscaWidget> {
  ///  Local state fields for this page.

  bool showMap = false;

  List<QuitinetesComFotoRow> listarQuitinetes = [];
  void addToListarQuitinetes(QuitinetesComFotoRow item) =>
      listarQuitinetes.add(item);
  void removeFromListarQuitinetes(QuitinetesComFotoRow item) =>
      listarQuitinetes.remove(item);
  void removeAtIndexFromListarQuitinetes(int index) =>
      listarQuitinetes.removeAt(index);
  void insertAtIndexInListarQuitinetes(int index, QuitinetesComFotoRow item) =>
      listarQuitinetes.insert(index, item);
  void updateListarQuitinetesAtIndex(
          int index, Function(QuitinetesComFotoRow) updateFn) =>
      listarQuitinetes[index] = updateFn(listarQuitinetes[index]);

  String? pinString;

  List<FavoritosRow> favoritos = [];
  void addToFavoritos(FavoritosRow item) => favoritos.add(item);
  void removeFromFavoritos(FavoritosRow item) => favoritos.remove(item);
  void removeAtIndexFromFavoritos(int index) => favoritos.removeAt(index);
  void insertAtIndexInFavoritos(int index, FavoritosRow item) =>
      favoritos.insert(index, item);
  void updateFavoritosAtIndex(int index, Function(FavoritosRow) updateFn) =>
      favoritos[index] = updateFn(favoritos[index]);

  bool isBottomSheetOpen = false;

  List<QuitinetesComFotoRow> clusterSelecionado = [];
  void addToClusterSelecionado(QuitinetesComFotoRow item) =>
      clusterSelecionado.add(item);
  void removeFromClusterSelecionado(QuitinetesComFotoRow item) =>
      clusterSelecionado.remove(item);
  void removeAtIndexFromClusterSelecionado(int index) =>
      clusterSelecionado.removeAt(index);
  void insertAtIndexInClusterSelecionado(
          int index, QuitinetesComFotoRow item) =>
      clusterSelecionado.insert(index, item);
  void updateClusterSelecionadoAtIndex(
          int index, Function(QuitinetesComFotoRow) updateFn) =>
      clusterSelecionado[index] = updateFn(clusterSelecionado[index]);

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - Query Rows] action in PaginaBusca widget.
  List<QuitinetesComFotoRow>? outGeoMaisRecentes;
  // Stores action output result for [Backend Call - Query Rows] action in PaginaBusca widget.
  List<QuitinetesComFotoRow>? outGeoMenorValor;
  // Stores action output result for [Backend Call - Query Rows] action in PaginaBusca widget.
  List<QuitinetesComFotoRow>? outGeoMaiorValor;
  // Stores action output result for [Backend Call - Query Rows] action in PaginaBusca widget.
  List<QuitinetesComFotoRow>? outGeoMaisRelevantes;
  // Stores action output result for [Backend Call - Query Rows] action in PaginaBusca widget.
  List<FavoritosRow>? favoritosAtualizados;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // Stores action output result for [Backend Call - Query Rows] action in DropDown widget.
  List<QuitinetesComFotoRow>? dropdownMaisRecentes;
  // Stores action output result for [Backend Call - Query Rows] action in DropDown widget.
  List<QuitinetesComFotoRow>? dropdownMenorValor;
  // Stores action output result for [Backend Call - Query Rows] action in DropDown widget.
  List<QuitinetesComFotoRow>? dropdownMaiorValor;
  // Stores action output result for [Backend Call - Query Rows] action in DropDown widget.
  List<QuitinetesComFotoRow>? dropdownMaisRelevantes;
  // Stores action output result for [Backend Call - Query Rows] action in ibtn_FavoritoOn widget.
  List<FavoritosRow>? desfavoritarNovos;
  // Stores action output result for [Backend Call - Query Rows] action in ibtn_FavoritoOff widget.
  List<FavoritosRow>? favoritarNovos;
  // State field(s) for txtf_EmailCadastro widget.
  FocusNode? txtfEmailCadastroFocusNode;
  TextEditingController? txtfEmailCadastroTextController;
  String? Function(BuildContext, String?)?
      txtfEmailCadastroTextControllerValidator;
  String? _txtfEmailCadastroTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ops! Precisamos do seu email para continuar';
    }

    if (val.length < 5) {
      return 'Ops! Email muito curto precisa ter pelo menos 5 caracteres';
    }
    if (val.length > 100) {
      return 'Ops! Este email é muito extenso';
    }
    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Ops! Formato de email invalido';
    }
    return null;
  }

  // Model for BarraNavegacao component.
  late BarraNavegacaoModel barraNavegacaoModel;

  @override
  void initState(BuildContext context) {
    txtfEmailCadastroTextControllerValidator =
        _txtfEmailCadastroTextControllerValidator;
    barraNavegacaoModel = createModel(context, () => BarraNavegacaoModel());
  }

  @override
  void dispose() {
    txtfEmailCadastroFocusNode?.dispose();
    txtfEmailCadastroTextController?.dispose();

    barraNavegacaoModel.dispose();
  }
}

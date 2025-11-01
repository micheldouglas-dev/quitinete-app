import '/backend/supabase/supabase.dart';
import '/componentes/barra_navegacao/barra_navegacao_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'pagina_inicio_inquilino_widget.dart' show PaginaInicioInquilinoWidget;
import 'package:flutter/material.dart';

class PaginaInicioInquilinoModel
    extends FlutterFlowModel<PaginaInicioInquilinoWidget> {
  ///  Local state fields for this page.

  String? btnPgv;

  String? categoriaSelecionada;

  List<FavoritosRow> favoritos = [];
  void addToFavoritos(FavoritosRow item) => favoritos.add(item);
  void removeFromFavoritos(FavoritosRow item) => favoritos.remove(item);
  void removeAtIndexFromFavoritos(int index) => favoritos.removeAt(index);
  void insertAtIndexInFavoritos(int index, FavoritosRow item) =>
      favoritos.insert(index, item);
  void updateFavoritosAtIndex(int index, Function(FavoritosRow) updateFn) =>
      favoritos[index] = updateFn(favoritos[index]);

  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - Query Rows] action in PaginaInicioInquilino widget.
  List<FaqCategoriasRow>? categoriaFaq;
  // Stores action output result for [Backend Call - Query Rows] action in PaginaInicioInquilino widget.
  List<FavoritosRow>? favoritosAtualizados;
  // State field(s) for drop_SelecaoCidade widget.
  int? dropSelecaoCidadeValue;
  FormFieldController<int>? dropSelecaoCidadeValueController;
  // State field(s) for crsl_QuitinetesDestaque widget.
  CarouselSliderController? crslQuitinetesDestaqueController1;
  int crslQuitinetesDestaqueCurrentIndex1 = 0;

  // Stores action output result for [Backend Call - Query Rows] action in ibtn_FavoritoOn widget.
  List<FavoritosRow>? desfavoritarNovos;
  // Stores action output result for [Backend Call - Query Rows] action in ibtn_FavoritoOff widget.
  List<FavoritosRow>? favoritarNovos;
  // State field(s) for crsl_QuitinetesDestaque widget.
  CarouselSliderController? crslQuitinetesDestaqueController2;
  int crslQuitinetesDestaqueCurrentIndex2 = 0;

  // Stores action output result for [Backend Call - Query Rows] action in ibtn_FavoritoOn widget.
  List<FavoritosRow>? desfavoritarDestaques;
  // Stores action output result for [Backend Call - Query Rows] action in ibtn_FavoritoOff widget.
  List<FavoritosRow>? favoritarDestaques;
  // State field(s) for crsl_BairrosDisponiveis widget.
  CarouselSliderController? crslBairrosDisponiveisController1;
  int crslBairrosDisponiveisCurrentIndex1 = 0;

  // State field(s) for crsl_QuitinetesBadgePromocoes widget.
  CarouselSliderController? crslQuitinetesBadgePromocoesController1;
  int crslQuitinetesBadgePromocoesCurrentIndex1 = 0;

  // Stores action output result for [Backend Call - Query Rows] action in ibtn_FavoritoOn widget.
  List<FavoritosRow>? desfavoritarPromos;
  // Stores action output result for [Backend Call - Query Rows] action in ibtn_FavoritoOff widget.
  List<FavoritosRow>? favoritarPromo;
  // State field(s) for crsl_QuitinetesBadgePromocoes widget.
  CarouselSliderController? crslQuitinetesBadgePromocoesController2;
  int crslQuitinetesBadgePromocoesCurrentIndex2 = 0;

  // State field(s) for crsl_QuitinetesFavoritos widget.
  CarouselSliderController? crslQuitinetesFavoritosController;
  int crslQuitinetesFavoritosCurrentIndex = 0;

  // Stores action output result for [Backend Call - Query Rows] action in ibtn_FavoritoOn widget.
  List<FavoritosRow>? desfavoritarFavorito;
  // Stores action output result for [Backend Call - Query Rows] action in ibtn_FavoritoOff widget.
  List<FavoritosRow>? favoritarFavorito;
  // State field(s) for txtf_EmailCadastro widget.
  FocusNode? txtfEmailCadastroFocusNode1;
  TextEditingController? txtfEmailCadastroTextController1;
  String? Function(BuildContext, String?)?
      txtfEmailCadastroTextController1Validator;
  String? _txtfEmailCadastroTextController1Validator(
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

  // State field(s) for crsl_QuitinetesDestaque widget.
  CarouselSliderController? crslQuitinetesDestaqueController3;
  int crslQuitinetesDestaqueCurrentIndex3 = 0;

  // State field(s) for crsl_QuitinetesDestaque widget.
  CarouselSliderController? crslQuitinetesDestaqueController4;
  int crslQuitinetesDestaqueCurrentIndex4 = 0;

  // State field(s) for crsl_BairrosDisponiveis widget.
  CarouselSliderController? crslBairrosDisponiveisController2;
  int crslBairrosDisponiveisCurrentIndex2 = 0;

  // State field(s) for crsl_PassosProcesso widget.
  CarouselSliderController? crslPassosProcessoController;
  int crslPassosProcessoCurrentIndex = 0;

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for txtf_EmailCadastro widget.
  FocusNode? txtfEmailCadastroFocusNode2;
  TextEditingController? txtfEmailCadastroTextController2;
  String? Function(BuildContext, String?)?
      txtfEmailCadastroTextController2Validator;
  String? _txtfEmailCadastroTextController2Validator(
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
    txtfEmailCadastroTextController1Validator =
        _txtfEmailCadastroTextController1Validator;
    txtfEmailCadastroTextController2Validator =
        _txtfEmailCadastroTextController2Validator;
    barraNavegacaoModel = createModel(context, () => BarraNavegacaoModel());
  }

  @override
  void dispose() {
    txtfEmailCadastroFocusNode1?.dispose();
    txtfEmailCadastroTextController1?.dispose();

    txtfEmailCadastroFocusNode2?.dispose();
    txtfEmailCadastroTextController2?.dispose();

    barraNavegacaoModel.dispose();
  }
}

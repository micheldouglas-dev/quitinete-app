import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'componete_filtro_widget.dart' show ComponeteFiltroWidget;
import 'package:flutter/material.dart';

class ComponeteFiltroModel extends FlutterFlowModel<ComponeteFiltroWidget> {
  ///  Local state fields for this component.

  List<QuitinetesComFotoRow> filtro = [];
  void addToFiltro(QuitinetesComFotoRow item) => filtro.add(item);
  void removeFromFiltro(QuitinetesComFotoRow item) => filtro.remove(item);
  void removeAtIndexFromFiltro(int index) => filtro.removeAt(index);
  void insertAtIndexInFiltro(int index, QuitinetesComFotoRow item) =>
      filtro.insert(index, item);
  void updateFiltroAtIndex(
          int index, Function(QuitinetesComFotoRow) updateFn) =>
      filtro[index] = updateFn(filtro[index]);

  String switchValor = 'Valor total';

  double filtroPrecoMinimo = 300.0;

  double filtroPrecoMaximo = 5000.0;

  double? limiteMaximo = 5000.0;

  double? limiteMinimo = 300.0;

  double filtroMetragemMinimo = 20.0;

  double filtroMetragemMaxima = 1000.0;

  double limiteMetragemMinimo = 20.0;

  double limiteMetragemMaxima = 1000.0;

  List<String> tiposDisponiveis = ['Apartamento', 'Casa', 'Quitinete'];
  void addToTiposDisponiveis(String item) => tiposDisponiveis.add(item);
  void removeFromTiposDisponiveis(String item) => tiposDisponiveis.remove(item);
  void removeAtIndexFromTiposDisponiveis(int index) =>
      tiposDisponiveis.removeAt(index);
  void insertAtIndexInTiposDisponiveis(int index, String item) =>
      tiposDisponiveis.insert(index, item);
  void updateTiposDisponiveisAtIndex(int index, Function(String) updateFn) =>
      tiposDisponiveis[index] = updateFn(tiposDisponiveis[index]);

  List<String> filtroTipos = [];
  void addToFiltroTipos(String item) => filtroTipos.add(item);
  void removeFromFiltroTipos(String item) => filtroTipos.remove(item);
  void removeAtIndexFromFiltroTipos(int index) => filtroTipos.removeAt(index);
  void insertAtIndexInFiltroTipos(int index, String item) =>
      filtroTipos.insert(index, item);
  void updateFiltroTiposAtIndex(int index, Function(String) updateFn) =>
      filtroTipos[index] = updateFn(filtroTipos[index]);

  String tipoValor = 'Valor total';

  List<BairrosStatsRow> listaBairros = [];
  void addToListaBairros(BairrosStatsRow item) => listaBairros.add(item);
  void removeFromListaBairros(BairrosStatsRow item) =>
      listaBairros.remove(item);
  void removeAtIndexFromListaBairros(int index) => listaBairros.removeAt(index);
  void insertAtIndexInListaBairros(int index, BairrosStatsRow item) =>
      listaBairros.insert(index, item);
  void updateListaBairrosAtIndex(
          int index, Function(BairrosStatsRow) updateFn) =>
      listaBairros[index] = updateFn(listaBairros[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Query Rows] action in ComponeteFiltro widget.
  List<BairrosStatsRow>? outFiltroBairro;
  // Stores action output result for [Backend Call - Query Rows] action in limpar_Filtros widget.
  List<QuitinetesComFotoRow>? outFiltroLimpar;
  // State field(s) for txf_ValorMin widget.
  FocusNode? txfValorMinFocusNode;
  TextEditingController? txfValorMinTextController;
  String? Function(BuildContext, String?)? txfValorMinTextControllerValidator;
  // State field(s) for txf_ValorMax widget.
  FocusNode? txfValorMaxFocusNode;
  TextEditingController? txfValorMaxTextController;
  String? Function(BuildContext, String?)? txfValorMaxTextControllerValidator;
  // State field(s) for cbox_Tipo widget.
  FormFieldController<List<String>>? cboxTipoValueController;
  List<String>? get cboxTipoValues => cboxTipoValueController?.value;
  set cboxTipoValues(List<String>? v) => cboxTipoValueController?.value = v;

  // State field(s) for DropDown widget.
  List<int>? dropDownValue;
  FormFieldController<List<int>>? dropDownValueController;
  // State field(s) for choi_Quartos widget.
  FormFieldController<List<String>>? choiQuartosValueController;
  String? get choiQuartosValue =>
      choiQuartosValueController?.value?.firstOrNull;
  set choiQuartosValue(String? val) =>
      choiQuartosValueController?.value = val != null ? [val] : [];
  // State field(s) for choi_Suites widget.
  FormFieldController<List<String>>? choiSuitesValueController;
  String? get choiSuitesValue => choiSuitesValueController?.value?.firstOrNull;
  set choiSuitesValue(String? val) =>
      choiSuitesValueController?.value = val != null ? [val] : [];
  // State field(s) for choi_Banheiros widget.
  FormFieldController<List<String>>? choiBanheirosValueController;
  String? get choiBanheirosValue =>
      choiBanheirosValueController?.value?.firstOrNull;
  set choiBanheirosValue(String? val) =>
      choiBanheirosValueController?.value = val != null ? [val] : [];
  // State field(s) for choi_Vagas widget.
  FormFieldController<List<String>>? choiVagasValueController;
  String? get choiVagasValue => choiVagasValueController?.value?.firstOrNull;
  set choiVagasValue(String? val) =>
      choiVagasValueController?.value = val != null ? [val] : [];
  // State field(s) for txf_MetragemMin widget.
  FocusNode? txfMetragemMinFocusNode;
  TextEditingController? txfMetragemMinTextController;
  String? Function(BuildContext, String?)?
      txfMetragemMinTextControllerValidator;
  // State field(s) for txf_MetragemMax widget.
  FocusNode? txfMetragemMaxFocusNode;
  TextEditingController? txfMetragemMaxTextController;
  String? Function(BuildContext, String?)?
      txfMetragemMaxTextControllerValidator;
  // State field(s) for sth_Exclusivo widget.
  bool? sthExclusivoValue;
  // State field(s) for cbox_Mobilia widget.
  bool? cboxMobiliaValue;
  // State field(s) for cbox_Pets widget.
  bool? cboxPetsValue;
  // State field(s) for cbox_Quintal widget.
  bool? cboxQuintalValue;
  // State field(s) for cbox_Piscina widget.
  bool? cboxPiscinaValue;
  // State field(s) for cbox_Servico widget.
  bool? cboxServicoValue;
  // State field(s) for cbox_Churrasqueira widget.
  bool? cboxChurrasqueiraValue;
  // State field(s) for cbox_Internet widget.
  bool? cboxInternetValue;
  // State field(s) for cbox_Energia widget.
  bool? cboxEnergiaValue;
  // State field(s) for cbox_Agua widget.
  bool? cboxAguaValue;
  // Stores action output result for [Backend Call - Query Rows] action in Aplicar widget.
  List<QuitinetesComFotoRow>? outFiltroTotal;
  // Stores action output result for [Custom Action - ordenarResultadosImoveis] action in Aplicar widget.
  List<QuitinetesComFotoRow>? resultadosOrdenadosTotal;
  // Stores action output result for [Backend Call - Query Rows] action in Aplicar widget.
  List<QuitinetesComFotoRow>? outFiltroAluguel;
  // Stores action output result for [Custom Action - ordenarResultadosImoveis] action in Aplicar widget.
  List<QuitinetesComFotoRow>? resultadosOrdenadosAluguel;
  // Stores action output result for [Backend Call - Query Rows] action in Aplicar widget.
  List<QuitinetesComFotoRow>? outFiltroGeral;
  // Stores action output result for [Custom Action - ordenarResultadosImoveis] action in Aplicar widget.
  List<QuitinetesComFotoRow>? resultadosOrdenadosGeral;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txfValorMinFocusNode?.dispose();
    txfValorMinTextController?.dispose();

    txfValorMaxFocusNode?.dispose();
    txfValorMaxTextController?.dispose();

    txfMetragemMinFocusNode?.dispose();
    txfMetragemMinTextController?.dispose();

    txfMetragemMaxFocusNode?.dispose();
    txfMetragemMaxTextController?.dispose();
  }
}

import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'widget_ordenar_widget.dart' show WidgetOrdenarWidget;
import 'package:flutter/material.dart';

class WidgetOrdenarModel extends FlutterFlowModel<WidgetOrdenarWidget> {
  ///  Local state fields for this component.

  List<QuitinetesRow> filtro = [];
  void addToFiltro(QuitinetesRow item) => filtro.add(item);
  void removeFromFiltro(QuitinetesRow item) => filtro.remove(item);
  void removeAtIndexFromFiltro(int index) => filtro.removeAt(index);
  void insertAtIndexInFiltro(int index, QuitinetesRow item) =>
      filtro.insert(index, item);
  void updateFiltroAtIndex(int index, Function(QuitinetesRow) updateFn) =>
      filtro[index] = updateFn(filtro[index]);

  ///  State fields for stateful widgets in this component.

  // State field(s) for ChoiceChips_Tipos widget.
  FormFieldController<List<String>>? choiceChipsTiposValueController;
  String? get choiceChipsTiposValue =>
      choiceChipsTiposValueController?.value?.firstOrNull;
  set choiceChipsTiposValue(String? val) =>
      choiceChipsTiposValueController?.value = val != null ? [val] : [];
  // Stores action output result for [Backend Call - Query Rows] action in Confirmar widget.
  List<QuitinetesComFotoRow>? outGeoMaisRecentes;
  // Stores action output result for [Backend Call - Query Rows] action in Confirmar widget.
  List<QuitinetesComFotoRow>? outGeoMenorValor;
  // Stores action output result for [Backend Call - Query Rows] action in Confirmar widget.
  List<QuitinetesComFotoRow>? outGeoMaiorValor;
  // Stores action output result for [Backend Call - Query Rows] action in Confirmar widget.
  List<QuitinetesComFotoRow>? outGeoMaisRelevantes;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'widget_drop_box_widget.dart' show WidgetDropBoxWidget;
import 'package:flutter/material.dart';

class WidgetDropBoxModel extends FlutterFlowModel<WidgetDropBoxWidget> {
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

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

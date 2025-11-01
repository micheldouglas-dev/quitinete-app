import '/flutter_flow/flutter_flow_util.dart';
import 'pagina_login_telefone_widget.dart' show PaginaLoginTelefoneWidget;
import 'package:flutter/material.dart';

class PaginaLoginTelefoneModel
    extends FlutterFlowModel<PaginaLoginTelefoneWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for emailAddress widget.
  FocusNode? emailAddressFocusNode;
  TextEditingController? emailAddressTextController;
  String? Function(BuildContext, String?)? emailAddressTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    emailAddressFocusNode?.dispose();
    emailAddressTextController?.dispose();
  }
}

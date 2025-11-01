import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pagina_login_widget.dart' show PaginaLoginWidget;
import 'package:flutter/material.dart';

class PaginaLoginModel extends FlutterFlowModel<PaginaLoginWidget> {
  ///  Local state fields for this page.

  bool estaDigitandoEmail = false;

  bool? emailExiste;

  String? emailDigitado;

  bool carregando = false;

  bool emailValido = false;

  bool estaDigitandoNome = false;

  bool estaDigitandoSenha = false;

  bool estaDigitandoSenhaConf = false;

  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  // State field(s) for txt_Email widget.
  FocusNode? txtEmailFocusNode;
  TextEditingController? txtEmailTextController;
  String? Function(BuildContext, String?)? txtEmailTextControllerValidator;
  String? _txtEmailTextControllerValidator(BuildContext context, String? val) {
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

  // State field(s) for TextFieldverificar widget.
  FocusNode? textFieldverificarFocusNode;
  TextEditingController? textFieldverificarTextController;
  String? Function(BuildContext, String?)?
      textFieldverificarTextControllerValidator;
  // Stores action output result for [Backend Call - API (CheckEmailExists)] action in IconButton widget.
  ApiCallResponse? apiEmailExiste;
  // State field(s) for txt_Senha widget.
  FocusNode? txtSenhaFocusNode;
  TextEditingController? txtSenhaTextController;
  late bool txtSenhaVisibility;
  String? Function(BuildContext, String?)? txtSenhaTextControllerValidator;
  String? _txtSenhaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Digite a sua senha is required';
    }

    if (val.length < 3) {
      return 'Ops! Senha muito curta';
    }
    if (val.length > 100) {
      return 'Ops! Senha muito extensa';
    }

    return null;
  }

  // State field(s) for txt_EmailCad widget.
  FocusNode? txtEmailCadFocusNode;
  TextEditingController? txtEmailCadTextController;
  String? Function(BuildContext, String?)? txtEmailCadTextControllerValidator;
  String? _txtEmailCadTextControllerValidator(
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

  // State field(s) for txt_NomeCad widget.
  FocusNode? txtNomeCadFocusNode;
  TextEditingController? txtNomeCadTextController;
  String? Function(BuildContext, String?)? txtNomeCadTextControllerValidator;
  // State field(s) for txt_SenhaCad widget.
  FocusNode? txtSenhaCadFocusNode;
  TextEditingController? txtSenhaCadTextController;
  late bool txtSenhaCadVisibility;
  String? Function(BuildContext, String?)? txtSenhaCadTextControllerValidator;
  String? _txtSenhaCadTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Digite a sua senha is required';
    }

    if (val.length < 3) {
      return 'Ops! Senha muito curta';
    }
    if (val.length > 100) {
      return 'Ops! Senha muito extensa';
    }

    return null;
  }

  // State field(s) for Checkbox widget.
  bool? checkboxValue;

  @override
  void initState(BuildContext context) {
    txtEmailTextControllerValidator = _txtEmailTextControllerValidator;
    txtSenhaVisibility = false;
    txtSenhaTextControllerValidator = _txtSenhaTextControllerValidator;
    txtEmailCadTextControllerValidator = _txtEmailCadTextControllerValidator;
    txtSenhaCadVisibility = false;
    txtSenhaCadTextControllerValidator = _txtSenhaCadTextControllerValidator;
  }

  @override
  void dispose() {
    txtEmailFocusNode?.dispose();
    txtEmailTextController?.dispose();

    textFieldverificarFocusNode?.dispose();
    textFieldverificarTextController?.dispose();

    txtSenhaFocusNode?.dispose();
    txtSenhaTextController?.dispose();

    txtEmailCadFocusNode?.dispose();
    txtEmailCadTextController?.dispose();

    txtNomeCadFocusNode?.dispose();
    txtNomeCadTextController?.dispose();

    txtSenhaCadFocusNode?.dispose();
    txtSenhaCadTextController?.dispose();
  }
}

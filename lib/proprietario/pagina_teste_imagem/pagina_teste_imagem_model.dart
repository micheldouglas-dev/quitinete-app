import '/flutter_flow/flutter_flow_util.dart';
import 'pagina_teste_imagem_widget.dart' show PaginaTesteImagemWidget;
import 'package:flutter/material.dart';

class PaginaTesteImagemModel extends FlutterFlowModel<PaginaTesteImagemWidget> {
  ///  Local state fields for this page.

  List<FFUploadedFile> listaImagem = [];
  void addToListaImagem(FFUploadedFile item) => listaImagem.add(item);
  void removeFromListaImagem(FFUploadedFile item) => listaImagem.remove(item);
  void removeAtIndexFromListaImagem(int index) => listaImagem.removeAt(index);
  void insertAtIndexInListaImagem(int index, FFUploadedFile item) =>
      listaImagem.insert(index, item);
  void updateListaImagemAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      listaImagem[index] = updateFn(listaImagem[index]);

  int? contador = 0;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  bool isDataUploading_uploadDataGh6 = false;
  FFUploadedFile uploadedLocalFile_uploadDataGh6 =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  bool isDataUploading_uploadDataDwi = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadDataDwi = [];
  List<String> uploadedFileUrls_uploadDataDwi = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}

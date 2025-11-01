import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pagina_boas_vindas_widget.dart' show PaginaBoasVindasWidget;
import 'package:flutter/material.dart';

class PaginaBoasVindasModel extends FlutterFlowModel<PaginaBoasVindasWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for pgv_Onboarding widget.
  PageController? pgvOnboardingController;

  int get pgvOnboardingCurrentIndex => pgvOnboardingController != null &&
          pgvOnboardingController!.hasClients &&
          pgvOnboardingController!.page != null
      ? pgvOnboardingController!.page!.round()
      : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

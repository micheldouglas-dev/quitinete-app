import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'pagina_carregar_cadastro_model.dart';
export 'pagina_carregar_cadastro_model.dart';

class PaginaCarregarCadastroWidget extends StatefulWidget {
  const PaginaCarregarCadastroWidget({
    super.key,
    this.nome,
  });

  final String? nome;

  static String routeName = 'PaginaCarregarCadastro';
  static String routePath = '/paginaCarregarCadastro';

  @override
  State<PaginaCarregarCadastroWidget> createState() =>
      _PaginaCarregarCadastroWidgetState();
}

class _PaginaCarregarCadastroWidgetState
    extends State<PaginaCarregarCadastroWidget> {
  late PaginaCarregarCadastroModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaCarregarCadastroModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primary,
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 32.0),
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  await Future.delayed(
                    Duration(
                      milliseconds: 1000,
                    ),
                  );

                  context.pushNamed(PaginaInicioInquilinoWidget.routeName);
                },
                child: LinearPercentIndicator(
                  percent: 1.0,
                  lineHeight: 8.0,
                  animation: true,
                  animateFromLastPercent: true,
                  progressColor: FlutterFlowTheme.of(context).primaryBackground,
                  backgroundColor: Color(0xA4F7D4DC),
                  padding: EdgeInsets.zero,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

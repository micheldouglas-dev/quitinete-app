import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'barra_navegacao_model.dart';
export 'barra_navegacao_model.dart';

class BarraNavegacaoWidget extends StatefulWidget {
  const BarraNavegacaoWidget({
    super.key,
    required this.nomePagina,
  });

  final String? nomePagina;

  @override
  State<BarraNavegacaoWidget> createState() => _BarraNavegacaoWidgetState();
}

class _BarraNavegacaoWidgetState extends State<BarraNavegacaoWidget> {
  late BarraNavegacaoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BarraNavegacaoModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Stack(
      children: [
        Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Material(
              color: Colors.transparent,
              elevation: 0.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(0.0),
                  bottomRight: Radius.circular(0.0),
                  topLeft: Radius.circular(0.0),
                  topRight: Radius.circular(0.0),
                ),
              ),
              child: Container(
                width: double.infinity,
                height: 61.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).primaryBackground,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10.0,
                      color: Color(0x1A57636C),
                      offset: Offset(
                        0.0,
                        -10.0,
                      ),
                      spreadRadius: 0.1,
                    )
                  ],
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(0.0),
                    bottomRight: Radius.circular(0.0),
                    topLeft: Radius.circular(0.0),
                    topRight: Radius.circular(0.0),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (!FFAppState().sProprietario)
                      FlutterFlowIconButton(
                        borderColor: Colors.transparent,
                        borderRadius: 30.0,
                        borderWidth: 1.0,
                        buttonSize: 50.0,
                        icon: Icon(
                          FFIcons.khomeSmile2Line,
                          color: valueOrDefault<Color>(
                            widget.nomePagina == 'PaginaInicioInquilino'
                                ? FlutterFlowTheme.of(context).primary
                                : FlutterFlowTheme.of(context).secondaryText,
                            FlutterFlowTheme.of(context).secondaryText,
                          ),
                          size: widget.nomePagina == 'PaginaInicioInquilino'
                              ? 28.0
                              : 24.0,
                        ),
                        onPressed: (widget.nomePagina ==
                                'PaginaInicioInquilino')
                            ? null
                            : () async {
                                context.goNamed(
                                  PaginaInicioInquilinoWidget.routeName,
                                  extra: <String, dynamic>{
                                    kTransitionInfoKey: TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                      duration: Duration(milliseconds: 0),
                                    ),
                                  },
                                );
                              },
                      ),
                    if (FFAppState().sProprietario)
                      FlutterFlowIconButton(
                        borderColor: Colors.transparent,
                        borderRadius: 30.0,
                        borderWidth: 1.0,
                        buttonSize: 58.0,
                        icon: Icon(
                          FFIcons.kstackedView,
                          color: valueOrDefault<Color>(
                            widget.nomePagina == 'PaginaInicioProprietario'
                                ? FlutterFlowTheme.of(context).primary
                                : FlutterFlowTheme.of(context).secondaryText,
                            FlutterFlowTheme.of(context).secondaryText,
                          ),
                          size: widget.nomePagina == 'PaginaInicioProprietario'
                              ? 28.0
                              : 24.0,
                        ),
                        onPressed: (widget.nomePagina ==
                                'PaginaInicioProprietario')
                            ? null
                            : () async {
                                context.goNamed(
                                  PaginaInicioProprietarioWidget.routeName,
                                  extra: <String, dynamic>{
                                    kTransitionInfoKey: TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                      duration: Duration(milliseconds: 0),
                                    ),
                                  },
                                );
                              },
                      ),
                    if (FFAppState().sProprietario)
                      FlutterFlowIconButton(
                        borderColor: Colors.transparent,
                        borderRadius: 30.0,
                        borderWidth: 1.0,
                        buttonSize: 58.0,
                        icon: Icon(
                          FFIcons.kcommunityLine,
                          color: valueOrDefault<Color>(
                            widget.nomePagina == 'PaginaGerenciarQuitinetes'
                                ? FlutterFlowTheme.of(context).primary
                                : FlutterFlowTheme.of(context).secondaryText,
                            FlutterFlowTheme.of(context).secondaryText,
                          ),
                          size:
                              widget.nomePagina == 'PaginaGerenciarQuitinetes'
                                  ? 28.0
                                  : 24.0,
                        ),
                        onPressed: (widget.nomePagina ==
                                'PaginaGerenciarQuitinetes')
                            ? null
                            : () async {
                                context.goNamed(
                                  PaginaGerenciarQuitinetesWidget.routeName,
                                  extra: <String, dynamic>{
                                    kTransitionInfoKey: TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                      duration: Duration(milliseconds: 0),
                                    ),
                                  },
                                );
                              },
                      ),
                    if (!FFAppState().sProprietario)
                      FlutterFlowIconButton(
                        borderColor: Colors.transparent,
                        borderRadius: 30.0,
                        borderWidth: 1.0,
                        buttonSize: 50.0,
                        icon: Icon(
                          FFIcons.ksearchLine,
                          color: valueOrDefault<Color>(
                            widget.nomePagina == 'BuscaSemLogin'
                                ? FlutterFlowTheme.of(context).primary
                                : FlutterFlowTheme.of(context).secondaryText,
                            FlutterFlowTheme.of(context).secondaryText,
                          ),
                          size: widget.nomePagina == 'BuscaSemLogin'
                              ? 28.0
                              : 24.0,
                        ),
                        onPressed: (widget.nomePagina == 'BuscaSemLogin')
                            ? null
                            : () async {
                                context.goNamed(
                                  PaginaBuscaWidget.routeName,
                                  extra: <String, dynamic>{
                                    kTransitionInfoKey: TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                      duration: Duration(milliseconds: 0),
                                    ),
                                  },
                                );
                              },
                      ),
                    if (!FFAppState().sProprietario)
                      Align(
                        alignment: AlignmentDirectional(0.0, -25.0),
                        child: Stack(
                          children: [
                            FlutterFlowIconButton(
                              borderColor: Colors.transparent,
                              borderRadius: 25.0,
                              borderWidth: 2.0,
                              buttonSize: 60.0,
                              fillColor: FlutterFlowTheme.of(context).primary,
                              icon: Icon(
                                FFIcons.kdoorClosedLine,
                                color: Colors.white,
                                size: widget.nomePagina ==
                                        'PaginaGerenciarMeuLar'
                                    ? 35.0
                                    : 30.0,
                              ),
                              onPressed: (widget.nomePagina ==
                                      'PaginaGerenciarMeuLar')
                                  ? null
                                  : () async {
                                      context.goNamed(
                                        PaginaGerenciarMeuLarWidget.routeName,
                                        extra: <String, dynamic>{
                                          kTransitionInfoKey: TransitionInfo(
                                            hasTransition: true,
                                            transitionType:
                                                PageTransitionType.fade,
                                            duration: Duration(milliseconds: 0),
                                          ),
                                        },
                                      );
                                    },
                            ),
                          ],
                        ),
                      ),
                    FlutterFlowIconButton(
                      borderColor: Colors.transparent,
                      borderRadius: 30.0,
                      borderWidth: 1.0,
                      buttonSize: 50.0,
                      icon: Icon(
                        FFIcons.kchat3Line,
                        color: valueOrDefault<Color>(
                          widget.nomePagina == 'PaginaChat'
                              ? FlutterFlowTheme.of(context).primary
                              : FlutterFlowTheme.of(context).secondaryText,
                          FlutterFlowTheme.of(context).secondaryText,
                        ),
                        size: widget.nomePagina == 'PaginaChat' ? 28.0 : 24.0,
                      ),
                      onPressed: (widget.nomePagina == 'PaginaChat')
                          ? null
                          : () async {
                              context.goNamed(
                                PaginaChatWidget.routeName,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 0),
                                  ),
                                },
                              );
                            },
                    ),
                    FlutterFlowIconButton(
                      borderColor: Colors.transparent,
                      borderRadius: 30.0,
                      borderWidth: 1.0,
                      buttonSize: 50.0,
                      icon: Icon(
                        FFIcons.kmenuFill,
                        color: valueOrDefault<Color>(
                          widget.nomePagina == 'PaginaMenu'
                              ? FlutterFlowTheme.of(context).primary
                              : FlutterFlowTheme.of(context).secondaryText,
                          FlutterFlowTheme.of(context).secondaryText,
                        ),
                        size: widget.nomePagina == 'PaginaMenu' ? 28.0 : 24.0,
                      ),
                      onPressed: (widget.nomePagina == 'PaginaMenu')
                          ? null
                          : () async {
                              context.goNamed(
                                PaginaMenuWidget.routeName,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 0),
                                  ),
                                },
                              );
                            },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

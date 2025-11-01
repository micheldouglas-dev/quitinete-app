import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_checkbox_group.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'componete_filtro_model.dart';
export 'componete_filtro_model.dart';

class ComponeteFiltroWidget extends StatefulWidget {
  const ComponeteFiltroWidget({
    super.key,
    required this.atualizarBuscar,
  });

  final Future Function(List<QuitinetesComFotoRow> valorFiltro)?
      atualizarBuscar;

  @override
  State<ComponeteFiltroWidget> createState() => _ComponeteFiltroWidgetState();
}

class _ComponeteFiltroWidgetState extends State<ComponeteFiltroWidget>
    with TickerProviderStateMixin {
  late ComponeteFiltroModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ComponeteFiltroModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (FFAppState().filtroBusca.tipoValor == 'Valor total') {
        _model.filtroPrecoMinimo = FFAppState().filtroBusca.valorTotalMin;
        _model.filtroPrecoMaximo = FFAppState().filtroBusca.valorTotalMax;
        safeSetState(() {});
      } else {
        _model.filtroPrecoMinimo = FFAppState().filtroBusca.valorAluguelMin;
        _model.filtroPrecoMaximo = FFAppState().filtroBusca.valorAluguelMax;
        safeSetState(() {});
      }

      _model.outFiltroBairro = await BairrosStatsTable().queryRows(
        queryFn: (q) => q.order('ordem_exibicao', ascending: true),
      );
      _model.filtroMetragemMinimo = FFAppState().filtroBusca.metrosQuadradosMin;
      _model.filtroMetragemMaxima = FFAppState().filtroBusca.metrosQuadradosMax;
      _model.listaBairros =
          _model.outFiltroBairro!.toList().cast<BairrosStatsRow>();
      safeSetState(() {});
    });

    _model.txfValorMinTextController ??= TextEditingController(
        text: FFAppState().filtroBusca.tipoValor == 'Valor total'
            ? formatNumber(
                FFAppState().filtroBusca.valorTotalMin,
                formatType: FormatType.decimal,
                decimalType: DecimalType.commaDecimal,
                currency: 'R\$ ',
              )
            : formatNumber(
                FFAppState().filtroBusca.valorAluguelMin,
                formatType: FormatType.decimal,
                decimalType: DecimalType.commaDecimal,
                currency: 'R\$ ',
              ));
    _model.txfValorMinFocusNode ??= FocusNode();

    _model.txfValorMaxTextController ??= TextEditingController(
        text: FFAppState().filtroBusca.tipoValor == 'Valor total'
            ? formatNumber(
                FFAppState().filtroBusca.valorTotalMax,
                formatType: FormatType.decimal,
                decimalType: DecimalType.commaDecimal,
                currency: 'R\$ ',
              )
            : formatNumber(
                FFAppState().filtroBusca.valorAluguelMax,
                formatType: FormatType.decimal,
                decimalType: DecimalType.commaDecimal,
                currency: 'R\$ ',
              ));
    _model.txfValorMaxFocusNode ??= FocusNode();

    _model.txfMetragemMinTextController ??= TextEditingController(
        text: formatNumber(
      FFAppState().filtroBusca.metrosQuadradosMin,
      formatType: FormatType.custom,
      format: '#,##0.## m²',
      locale: 'pt_BR',
    ));
    _model.txfMetragemMinFocusNode ??= FocusNode();

    _model.txfMetragemMaxTextController ??= TextEditingController(
        text: formatNumber(
      FFAppState().filtroBusca.metrosQuadradosMax,
      formatType: FormatType.custom,
      format: '#,##0.## m²',
      locale: 'pt_BR',
    ));
    _model.txfMetragemMaxFocusNode ??= FocusNode();

    _model.sthExclusivoValue = FFAppState().filtroBusca.exclusivo;
    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
    });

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

    return Material(
      color: Colors.transparent,
      elevation: 5.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(0.0),
          bottomRight: Radius.circular(0.0),
          topLeft: Radius.circular(24.0),
          topRight: Radius.circular(24.0),
        ),
      ),
      child: Container(
        width: double.infinity,
        height: MediaQuery.sizeOf(context).height * 0.85,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(0.0),
            bottomRight: Radius.circular(0.0),
            topLeft: Radius.circular(24.0),
            topRight: Radius.circular(24.0),
          ),
        ),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(32.0, 0.0, 32.0, 0.0),
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(90.0),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Filtros',
                              style: FlutterFlowTheme.of(context)
                                  .headlineMedium
                                  .override(
                                    fontFamily: 'Host Grotesk',
                                    letterSpacing: 0.0,
                                    lineHeight: 1.2,
                                  ),
                            ),
                          ]
                              .divide(SizedBox(height: 20.0))
                              .addToEnd(SizedBox(height: 20.0)),
                        ),
                      ),
                    ),
                    if (((_model.filtroPrecoMinimo == _model.limiteMinimo) &&
                                    (_model.filtroPrecoMaximo ==
                                        _model.limiteMaximo)
                                ? true
                                : false) &&
                            ((_model.filtroMetragemMinimo ==
                                        _model.limiteMetragemMinimo) &&
                                    (_model.filtroMetragemMaxima ==
                                        _model.limiteMetragemMaxima)
                                ? true
                                : false) &&
                            (_model.choiQuartosValue == 'Todos') &&
                            (_model.choiSuitesValue == 'Todos') &&
                            (_model.choiBanheirosValue == 'Todos') &&
                            (_model.choiVagasValue == 'Todos') &&
                            !((_model.cboxTipoValues?.length == 2) ||
                                (_model.cboxTipoValues?.length == 1)) &&
                            !_model.sthExclusivoValue! &&
                            !_model.cboxMobiliaValue! &&
                            !_model.cboxPetsValue! &&
                            !_model.cboxQuintalValue! &&
                            !_model.cboxPiscinaValue! &&
                            !_model.cboxServicoValue! &&
                            !_model.cboxChurrasqueiraValue! &&
                            !_model.cboxInternetValue! &&
                            !_model.cboxEnergiaValue! &&
                            !_model.cboxAguaValue! &&
                            !(_model.dropBairroValue != null &&
                                (_model.dropBairroValue)!.isNotEmpty)
                        ? true
                        : false)
                      Divider(
                        height: 2.0,
                        thickness: 2.0,
                        color: FlutterFlowTheme.of(context).lineColor,
                      ),
                    if (((_model.filtroPrecoMinimo == _model.limiteMinimo) &&
                                    (_model.filtroPrecoMaximo ==
                                        _model.limiteMaximo)
                                ? true
                                : false) &&
                            ((_model.filtroMetragemMinimo ==
                                        _model.limiteMetragemMinimo) &&
                                    (_model.filtroMetragemMaxima ==
                                        _model.limiteMetragemMaxima)
                                ? true
                                : false) &&
                            (_model.choiQuartosValue == 'Todos') &&
                            (_model.choiSuitesValue == 'Todos') &&
                            (_model.choiBanheirosValue == 'Todos') &&
                            (_model.choiVagasValue == 'Todos') &&
                            !((_model.cboxTipoValues?.length == 2) ||
                                (_model.cboxTipoValues?.length == 1)) &&
                            !_model.sthExclusivoValue! &&
                            !_model.cboxMobiliaValue! &&
                            !_model.cboxPetsValue! &&
                            !_model.cboxQuintalValue! &&
                            !_model.cboxPiscinaValue! &&
                            !_model.cboxServicoValue! &&
                            !_model.cboxChurrasqueiraValue! &&
                            !_model.cboxInternetValue! &&
                            !_model.cboxEnergiaValue! &&
                            !_model.cboxAguaValue! &&
                            !(_model.dropBairroValue != null &&
                                (_model.dropBairroValue)!.isNotEmpty)
                        ? false
                        : true)
                      Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        constraints: BoxConstraints(
                          maxHeight: 230.0,
                        ),
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).cinzaMedio,
                        ),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              32.0, 0.0, 32.0, 0.0),
                          child: SingleChildScrollView(
                            primary: false,
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'FIltros escolhidos',
                                      style: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .override(
                                            fontFamily: 'Host Grotesk',
                                            letterSpacing: 0.0,
                                            lineHeight: 1.2,
                                          ),
                                    ),
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        _model.filtroPrecoMinimo =
                                            _model.limiteMinimo!;
                                        _model.filtroPrecoMaximo =
                                            _model.limiteMaximo!;
                                        _model.filtroMetragemMinimo =
                                            _model.limiteMetragemMinimo;
                                        _model.filtroMetragemMaxima =
                                            _model.limiteMetragemMaxima;
                                        safeSetState(() {});
                                        safeSetState(() {
                                          _model.txfValorMinTextController
                                              ?.text = FFAppState()
                                                      .filtroBusca
                                                      .tipoValor ==
                                                  'Valor total'
                                              ? formatNumber(
                                                  FFAppState()
                                                      .filtroBusca
                                                      .valorTotalMin,
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.commaDecimal,
                                                  currency: 'R\$ ',
                                                )
                                              : formatNumber(
                                                  FFAppState()
                                                      .filtroBusca
                                                      .valorAluguelMin,
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.commaDecimal,
                                                  currency: 'R\$ ',
                                                );

                                          _model.txfValorMaxTextController
                                              ?.text = FFAppState()
                                                      .filtroBusca
                                                      .tipoValor ==
                                                  'Valor total'
                                              ? formatNumber(
                                                  FFAppState()
                                                      .filtroBusca
                                                      .valorTotalMax,
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.commaDecimal,
                                                  currency: 'R\$ ',
                                                )
                                              : formatNumber(
                                                  FFAppState()
                                                      .filtroBusca
                                                      .valorAluguelMax,
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.commaDecimal,
                                                  currency: 'R\$ ',
                                                );

                                          _model.txfMetragemMinTextController
                                              ?.text = formatNumber(
                                            FFAppState()
                                                .filtroBusca
                                                .metrosQuadradosMin,
                                            formatType: FormatType.custom,
                                            format: '#,##0.## m²',
                                            locale: 'pt_BR',
                                          );

                                          _model.txfMetragemMaxTextController
                                              ?.text = formatNumber(
                                            FFAppState()
                                                .filtroBusca
                                                .metrosQuadradosMax,
                                            formatType: FormatType.custom,
                                            format: '#,##0.## m²',
                                            locale: 'pt_BR',
                                          );
                                        });
                                        safeSetState(() {
                                          _model.dropBairroValueController
                                              ?.reset();
                                        });
                                        safeSetState(() {
                                          _model.sthExclusivoValue =
                                              FFAppState()
                                                  .filtroBusca
                                                  .exclusivo;
                                        });
                                        safeSetState(() {
                                          _model.cboxMobiliaValue = FFAppState()
                                              .filtroBusca
                                              .temMobilia;
                                          _model.cboxPetsValue = FFAppState()
                                              .filtroBusca
                                              .aceitaPet;
                                          _model.cboxQuintalValue = FFAppState()
                                              .filtroBusca
                                              .temAreaVerde;
                                          _model.cboxPiscinaValue = FFAppState()
                                              .filtroBusca
                                              .temPiscina;
                                          _model.cboxServicoValue = FFAppState()
                                              .filtroBusca
                                              .temAreaServico;
                                          _model.cboxChurrasqueiraValue =
                                              FFAppState()
                                                  .filtroBusca
                                                  .temChurrasqueira;
                                          _model.cboxInternetValue =
                                              FFAppState()
                                                  .filtroBusca
                                                  .internetInclusa;
                                          _model.cboxEnergiaValue = FFAppState()
                                              .filtroBusca
                                              .energiaInclusa;
                                          _model.cboxAguaValue = FFAppState()
                                              .filtroBusca
                                              .aguaInclusa;
                                        });
                                        safeSetState(() {
                                          _model.cboxTipoValueController
                                              ?.value = _model.tiposDisponiveis;
                                        });
                                        safeSetState(() {
                                          _model.choiQuartosValueController
                                              ?.value = ['Todos'];
                                        });
                                        safeSetState(() {
                                          _model.choiSuitesValueController
                                              ?.value = ['Todos'];
                                        });
                                        safeSetState(() {
                                          _model.choiBanheirosValueController
                                              ?.value = ['Todos'];
                                        });
                                        safeSetState(() {
                                          _model.choiVagasValueController
                                              ?.value = ['Todos'];
                                        });
                                        FFAppState().filtroBusca =
                                            FiltroBuscaStruct(
                                          tipoValor: 'Valor total',
                                          valorAluguelMax: _model.limiteMaximo,
                                          valorAluguelMin: _model.limiteMinimo,
                                          valorTotalMax: _model.limiteMaximo,
                                          valorTotalMin: _model.limiteMinimo,
                                          metrosQuadradosMax:
                                              _model.limiteMetragemMaxima,
                                          metrosQuadradosMin:
                                              _model.limiteMetragemMinimo,
                                          tipo: _model.tiposDisponiveis,
                                          quartosMax: 10,
                                          quartosMin: 0,
                                          suitesMax: 10,
                                          suitesMin: 0,
                                          banheirosMax: 10,
                                          banheirosMin: 0,
                                          vagasMax: 10,
                                          vagasMin: 0,
                                          aceitaPet: false,
                                          temMobilia: false,
                                          temPiscina: false,
                                          temChurrasqueira: false,
                                          temAreaServico: false,
                                          temAreaVerde: false,
                                          internetInclusa: false,
                                          aguaInclusa: false,
                                          energiaInclusa: false,
                                          exclusivo: false,
                                          bairrosSelecionados: [],
                                        );
                                        safeSetState(() {});
                                      },
                                      child: Container(
                                        height: 32.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(24.0),
                                          border: Border.all(
                                            color: FlutterFlowTheme.of(context)
                                                .cinzaMedio,
                                            width: 1.0,
                                          ),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  6.0, 0.0, 12.0, 0.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Icon(
                                                FFIcons.kcloseCircleFill,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                size: 18.0,
                                              ),
                                              Text(
                                                'Redefinir filtro',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                            ].divide(SizedBox(width: 6.0)),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 12.0)),
                                ),
                                SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Wrap(
                                        spacing: 8.0,
                                        runSpacing: 8.0,
                                        alignment: WrapAlignment.start,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        direction: Axis.horizontal,
                                        runAlignment: WrapAlignment.center,
                                        verticalDirection:
                                            VerticalDirection.down,
                                        clipBehavior: Clip.none,
                                        children: [
                                          if ((_model.filtroPrecoMinimo ==
                                                      _model.limiteMinimo) &&
                                                  (_model.filtroPrecoMaximo ==
                                                      _model.limiteMaximo)
                                              ? false
                                              : true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      () {
                                                        if ((_model.filtroPrecoMinimo !=
                                                                _model
                                                                    .limiteMinimo) &&
                                                            (_model.filtroPrecoMaximo !=
                                                                _model
                                                                    .limiteMaximo)) {
                                                          return '${formatNumber(
                                                            _model
                                                                .filtroPrecoMinimo,
                                                            formatType:
                                                                FormatType
                                                                    .decimal,
                                                            decimalType:
                                                                DecimalType
                                                                    .commaDecimal,
                                                            currency: 'R\$ ',
                                                          )} a ${formatNumber(
                                                            _model
                                                                .filtroPrecoMaximo,
                                                            formatType:
                                                                FormatType
                                                                    .decimal,
                                                            decimalType:
                                                                DecimalType
                                                                    .commaDecimal,
                                                            currency: 'R\$ ',
                                                          )}';
                                                        } else if (_model
                                                                .filtroPrecoMinimo !=
                                                            _model
                                                                .limiteMinimo) {
                                                          return 'A partir de ${formatNumber(
                                                            _model
                                                                .filtroPrecoMinimo,
                                                            formatType:
                                                                FormatType
                                                                    .decimal,
                                                            decimalType:
                                                                DecimalType
                                                                    .commaDecimal,
                                                            currency: 'R\$ ',
                                                          )}';
                                                        } else if (_model
                                                                .filtroPrecoMaximo !=
                                                            _model
                                                                .limiteMaximo) {
                                                          return 'Até ${formatNumber(
                                                            _model
                                                                .filtroPrecoMaximo,
                                                            formatType:
                                                                FormatType
                                                                    .decimal,
                                                            decimalType:
                                                                DecimalType
                                                                    .commaDecimal,
                                                            currency: 'R\$ ',
                                                          )}';
                                                        } else if (_model
                                                                .filtroPrecoMinimo ==
                                                            _model
                                                                .filtroPrecoMaximo) {
                                                          return formatNumber(
                                                            _model
                                                                .filtroPrecoMinimo,
                                                            formatType:
                                                                FormatType
                                                                    .decimal,
                                                            decimalType:
                                                                DecimalType
                                                                    .commaDecimal,
                                                            currency: 'R\$ ',
                                                          );
                                                        } else {
                                                          return '';
                                                        }
                                                      }(),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        _model.filtroPrecoMinimo =
                                                            _model
                                                                .limiteMinimo!;
                                                        _model.filtroPrecoMaximo =
                                                            _model
                                                                .limiteMaximo!;
                                                        safeSetState(() {});
                                                        safeSetState(() {
                                                          _model
                                                              .txfValorMinTextController
                                                              ?.text = FFAppState()
                                                                      .filtroBusca
                                                                      .tipoValor ==
                                                                  'Valor total'
                                                              ? formatNumber(
                                                                  FFAppState()
                                                                      .filtroBusca
                                                                      .valorTotalMin,
                                                                  formatType:
                                                                      FormatType
                                                                          .decimal,
                                                                  decimalType:
                                                                      DecimalType
                                                                          .commaDecimal,
                                                                  currency:
                                                                      'R\$ ',
                                                                )
                                                              : formatNumber(
                                                                  FFAppState()
                                                                      .filtroBusca
                                                                      .valorAluguelMin,
                                                                  formatType:
                                                                      FormatType
                                                                          .decimal,
                                                                  decimalType:
                                                                      DecimalType
                                                                          .commaDecimal,
                                                                  currency:
                                                                      'R\$ ',
                                                                );

                                                          _model
                                                              .txfValorMaxTextController
                                                              ?.text = FFAppState()
                                                                      .filtroBusca
                                                                      .tipoValor ==
                                                                  'Valor total'
                                                              ? formatNumber(
                                                                  FFAppState()
                                                                      .filtroBusca
                                                                      .valorTotalMax,
                                                                  formatType:
                                                                      FormatType
                                                                          .decimal,
                                                                  decimalType:
                                                                      DecimalType
                                                                          .commaDecimal,
                                                                  currency:
                                                                      'R\$ ',
                                                                )
                                                              : formatNumber(
                                                                  FFAppState()
                                                                      .filtroBusca
                                                                      .valorAluguelMax,
                                                                  formatType:
                                                                      FormatType
                                                                          .decimal,
                                                                  decimalType:
                                                                      DecimalType
                                                                          .commaDecimal,
                                                                  currency:
                                                                      'R\$ ',
                                                                );
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if ((_model.cboxTipoValues?.length ==
                                                      2) ||
                                                  (_model.cboxTipoValues
                                                          ?.length ==
                                                      1)
                                              ? true
                                              : false)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      () {
                                                        if (_model
                                                                .cboxTipoValues
                                                                ?.length ==
                                                            1) {
                                                          return 'Apenas ${_model.cboxTipoValues?.firstOrNull}s';
                                                        } else if (_model
                                                                .cboxTipoValues
                                                                ?.length ==
                                                            2) {
                                                          return 'Apenas ${_model.cboxTipoValues?.firstOrNull}s e ${_model.cboxTipoValues?.lastOrNull}s';
                                                        } else {
                                                          return 'Todos os tipos';
                                                        }
                                                      }(),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model.cboxTipoValueController
                                                                  ?.value =
                                                              FFAppState()
                                                                  .filtroBusca
                                                                  .tipo;
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.dropBairroValue != null &&
                                              (_model.dropBairroValue)!
                                                  .isNotEmpty)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      _model.listaBairros
                                                              .isNotEmpty
                                                          ? functions.formatarNomesBairros(
                                                              _model
                                                                  .dropBairroValue!
                                                                  .toList(),
                                                              _model
                                                                  .listaBairros
                                                                  .toList())
                                                          : 'Nenhum selecionado',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model
                                                              .dropBairroValueController
                                                              ?.reset();
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.choiQuartosValue == 'Todos'
                                              ? false
                                              : true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      '${_model.choiQuartosValue}${_model.choiQuartosValue == '  1  ' ? 'quarto' : 'quartos'}',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model
                                                              .choiQuartosValueController
                                                              ?.value = [
                                                            'Todos'
                                                          ];
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.choiSuitesValue == 'Todos'
                                              ? false
                                              : true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      '${_model.choiSuitesValue}${_model.choiSuitesValue == '1+' ? 'suite' : 'suites'}',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model
                                                              .choiSuitesValueController
                                                              ?.value = [
                                                            'Todos'
                                                          ];
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.choiBanheirosValue ==
                                                  'Todos'
                                              ? false
                                              : true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      '${_model.choiBanheirosValue}${_model.choiBanheirosValue == '  1  ' ? ' banheiro' : ' banheiros'}',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model
                                                              .choiBanheirosValueController
                                                              ?.value = [
                                                            'Todos'
                                                          ];
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.choiVagasValue == 'Todos'
                                              ? false
                                              : true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      '${_model.choiVagasValue}${_model.choiVagasValue == '  1  ' ? 'vaga' : 'vagas'}',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model
                                                              .choiVagasValueController
                                                              ?.value = [
                                                            'Todos'
                                                          ];
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if ((_model.filtroMetragemMinimo ==
                                                      _model
                                                          .limiteMetragemMinimo) &&
                                                  (_model.filtroMetragemMaxima ==
                                                      _model
                                                          .limiteMetragemMaxima)
                                              ? false
                                              : true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      () {
                                                        if ((_model.filtroMetragemMinimo !=
                                                                _model
                                                                    .limiteMetragemMinimo) &&
                                                            (_model.filtroMetragemMaxima !=
                                                                _model
                                                                    .limiteMetragemMaxima)) {
                                                          return '${formatNumber(
                                                            _model
                                                                .filtroMetragemMinimo,
                                                            formatType:
                                                                FormatType
                                                                    .custom,
                                                            format:
                                                                '#,##0.## m²',
                                                            locale: 'pt_BR',
                                                          )} a ${formatNumber(
                                                            _model
                                                                .filtroMetragemMaxima,
                                                            formatType:
                                                                FormatType
                                                                    .custom,
                                                            format:
                                                                '#,##0.## m²',
                                                            locale: 'pt_BR',
                                                          )}';
                                                        } else if (_model
                                                                .filtroMetragemMinimo !=
                                                            _model
                                                                .limiteMetragemMinimo) {
                                                          return 'A partir de ${formatNumber(
                                                            _model
                                                                .filtroMetragemMinimo,
                                                            formatType:
                                                                FormatType
                                                                    .custom,
                                                            format:
                                                                '#,##0.## m²',
                                                            locale: 'pt_BR',
                                                          )}';
                                                        } else if (_model
                                                                .filtroMetragemMaxima !=
                                                            _model
                                                                .limiteMetragemMaxima) {
                                                          return 'Até ${formatNumber(
                                                            _model
                                                                .filtroMetragemMaxima,
                                                            formatType:
                                                                FormatType
                                                                    .custom,
                                                            format:
                                                                '#,##0.## m²',
                                                            locale: 'pt_BR',
                                                          )}';
                                                        } else if (_model
                                                                .filtroMetragemMinimo ==
                                                            _model
                                                                .filtroMetragemMaxima) {
                                                          return formatNumber(
                                                            _model
                                                                .filtroMetragemMinimo,
                                                            formatType:
                                                                FormatType
                                                                    .custom,
                                                            format:
                                                                '#,##0.## m²',
                                                            locale: 'pt_BR',
                                                          );
                                                        } else {
                                                          return '';
                                                        }
                                                      }(),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        _model.filtroMetragemMinimo =
                                                            _model
                                                                .limiteMetragemMinimo;
                                                        _model.filtroMetragemMaxima =
                                                            _model
                                                                .limiteMetragemMaxima;
                                                        safeSetState(() {});
                                                        safeSetState(() {
                                                          _model.txfMetragemMinTextController
                                                                  ?.text =
                                                              formatNumber(
                                                            FFAppState()
                                                                .filtroBusca
                                                                .metrosQuadradosMin,
                                                            formatType:
                                                                FormatType
                                                                    .custom,
                                                            format:
                                                                '#,##0.## m²',
                                                            locale: 'pt_BR',
                                                          );

                                                          _model.txfMetragemMaxTextController
                                                                  ?.text =
                                                              formatNumber(
                                                            FFAppState()
                                                                .filtroBusca
                                                                .metrosQuadradosMax,
                                                            formatType:
                                                                FormatType
                                                                    .custom,
                                                            format:
                                                                '#,##0.## m²',
                                                            locale: 'pt_BR',
                                                          );
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.sthExclusivoValue ?? true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'Exclusivo',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model.sthExclusivoValue =
                                                              FFAppState()
                                                                  .filtroBusca
                                                                  .exclusivo;
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.cboxMobiliaValue ?? true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'Mobiliado',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model.cboxMobiliaValue =
                                                              FFAppState()
                                                                  .filtroBusca
                                                                  .temMobilia;
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.cboxPetsValue ?? true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'Aceita Pets',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model.cboxPetsValue =
                                                              FFAppState()
                                                                  .filtroBusca
                                                                  .aceitaPet;
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.cboxQuintalValue ?? true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'Tem Área verde/quintal',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model.cboxQuintalValue =
                                                              FFAppState()
                                                                  .filtroBusca
                                                                  .temAreaVerde;
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.cboxPiscinaValue ?? true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'TemPiscina',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model.cboxPiscinaValue =
                                                              FFAppState()
                                                                  .filtroBusca
                                                                  .temPiscina;
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.cboxServicoValue ?? true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'Tem Área de serviço',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model.cboxServicoValue =
                                                              FFAppState()
                                                                  .filtroBusca
                                                                  .temAreaServico;
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.cboxChurrasqueiraValue ??
                                              true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'Tem piscina',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model.cboxChurrasqueiraValue =
                                                              FFAppState()
                                                                  .filtroBusca
                                                                  .temChurrasqueira;
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.cboxInternetValue ?? true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'Tem Internet inclusa',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model.cboxInternetValue =
                                                              FFAppState()
                                                                  .filtroBusca
                                                                  .internetInclusa;
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.cboxEnergiaValue ?? true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'Tem Energia inclusa',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model.cboxEnergiaValue =
                                                              FFAppState()
                                                                  .filtroBusca
                                                                  .energiaInclusa;
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                          if (_model.cboxAguaValue ?? true)
                                            Container(
                                              height: 32.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 0.0, 6.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'Tem Água inclusa',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        safeSetState(() {
                                                          _model.cboxAguaValue =
                                                              FFAppState()
                                                                  .filtroBusca
                                                                  .aguaInclusa;
                                                        });
                                                      },
                                                      child: Icon(
                                                        FFIcons.kcloseLine,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .primaryBackground,
                                                        size: 18.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ]
                                  .divide(SizedBox(height: 20.0))
                                  .addToStart(SizedBox(height: 20.0))
                                  .addToEnd(SizedBox(height: 20.0)),
                            ),
                          ),
                        ),
                      ).animateOnPageLoad(
                          animationsMap['containerOnPageLoadAnimation']!),
                    Container(
                      width: MediaQuery.sizeOf(context).width * 1.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        borderRadius: BorderRadius.circular(90.0),
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            32.0, 0.0, 32.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Valor',
                              style: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .override(
                                    fontFamily: 'Host Grotesk',
                                    letterSpacing: 0.0,
                                    lineHeight: 1.2,
                                  ),
                            ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: 40.0,
                              child: Stack(
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    height: MediaQuery.sizeOf(context).height *
                                        10.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      borderRadius: BorderRadius.circular(24.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .lineColor,
                                        width: 2.0,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    height:
                                        MediaQuery.sizeOf(context).height * 1.0,
                                    child: custom_widgets.CustomSwitchWidget(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      height:
                                          MediaQuery.sizeOf(context).height *
                                              1.0,
                                      leftLabel: 'Valor total',
                                      rightLabel: 'Aluguel',
                                      initialSelection:
                                          FFAppState().filtroBusca.tipoValor,
                                      backgroundColor:
                                          FlutterFlowTheme.of(context)
                                              .transparente,
                                      selectedColor:
                                          FlutterFlowTheme.of(context).primary,
                                      borderRadius: 24.0,
                                      selectedTextColor:
                                          FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                      unselectedTextColor:
                                          FlutterFlowTheme.of(context)
                                              .primaryText,
                                      fontSize: 14.0,
                                      fontWeight: 'w700',
                                      paddingHorizontal: 0.0,
                                      paddingVertical: 0.0,
                                      animationDuration: 0,
                                      onChanged: (selectedLabel) async {
                                        _model.tipoValor = selectedLabel;
                                        safeSetState(() {});
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: Container(
                                    width: 200.0,
                                    child: TextFormField(
                                      controller:
                                          _model.txfValorMinTextController,
                                      focusNode: _model.txfValorMinFocusNode,
                                      onFieldSubmitted: (_) async {
                                        _model.filtroPrecoMinimo =
                                            functions.validarValorMinimo(
                                                _model.txfValorMinTextController
                                                    .text,
                                                _model.filtroPrecoMaximo,
                                                _model.limiteMinimo!,
                                                _model.limiteMaximo!);
                                        safeSetState(() {});
                                        safeSetState(() {
                                          _model.txfValorMinTextController
                                              ?.text = formatNumber(
                                            _model.filtroPrecoMinimo,
                                            formatType: FormatType.decimal,
                                            decimalType:
                                                DecimalType.commaDecimal,
                                            currency: 'R\$ ',
                                          );
                                        });
                                      },
                                      autofocus: false,
                                      enabled: true,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        isDense: true,
                                        labelText: 'Mín.',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        alignLabelWithHint: false,
                                        hintText: formatNumber(
                                          _model.filtroPrecoMinimo,
                                          formatType: FormatType.decimal,
                                          decimalType: DecimalType.commaDecimal,
                                          currency: 'R\$ ',
                                        ),
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .lineColor,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyLarge
                                                    .fontStyle,
                                          ),
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                              decimal: true),
                                      cursorColor: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      enableInteractiveSelection: true,
                                      validator: _model
                                          .txfValorMinTextControllerValidator
                                          .asValidator(context),
                                    ),
                                  ),
                                ),
                                Text(
                                  '-',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyLarge
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyLarge
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontStyle,
                                      ),
                                ),
                                Expanded(
                                  child: Container(
                                    width: 200.0,
                                    child: TextFormField(
                                      controller:
                                          _model.txfValorMaxTextController,
                                      focusNode: _model.txfValorMaxFocusNode,
                                      onFieldSubmitted: (_) async {
                                        _model.filtroPrecoMaximo =
                                            functions.validarValorMaximo(
                                                _model.txfValorMaxTextController
                                                    .text,
                                                _model.filtroPrecoMinimo,
                                                _model.limiteMinimo!,
                                                _model.limiteMaximo!);
                                        safeSetState(() {});
                                        safeSetState(() {
                                          _model.txfValorMaxTextController
                                              ?.text = formatNumber(
                                            _model.filtroPrecoMaximo,
                                            formatType: FormatType.decimal,
                                            decimalType:
                                                DecimalType.commaDecimal,
                                            currency: 'R\$ ',
                                          );
                                        });
                                      },
                                      autofocus: false,
                                      enabled: true,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        isDense: true,
                                        labelText: 'Max.',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        alignLabelWithHint: false,
                                        hintText: formatNumber(
                                          _model.filtroPrecoMaximo,
                                          formatType: FormatType.decimal,
                                          decimalType: DecimalType.commaDecimal,
                                          currency: 'R\$ ',
                                        ),
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .lineColor,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyLarge
                                                    .fontStyle,
                                          ),
                                      cursorColor: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      enableInteractiveSelection: true,
                                      validator: _model
                                          .txfValorMaxTextControllerValidator
                                          .asValidator(context),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 12.0)),
                            ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: 20.0,
                              child: custom_widgets.SliderDeFiltro(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                height: 20.0,
                                min: _model.limiteMinimo!,
                                max: _model.limiteMaximo!,
                                startValue: _model.filtroPrecoMinimo,
                                endValue: _model.filtroPrecoMaximo,
                                activeTrackColor:
                                    FlutterFlowTheme.of(context).primary,
                                inactiveTrackColor:
                                    FlutterFlowTheme.of(context).lineColor,
                                thumbColor:
                                    FlutterFlowTheme.of(context).primary,
                                overlayColor:
                                    FlutterFlowTheme.of(context).transparente,
                                thumbRadius: 16.0,
                                overlayRadius: 18.0,
                                stepSize: 50.0,
                                roundValue: true,
                                numDecimalPlaces: 0,
                                thumbStrokeColor: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                thumbStrokeWidth: 4.0,
                                showValue: false,
                                onRangeChanged:
                                    (valorMinimo, valorMaximo) async {
                                  _model.filtroPrecoMaximo = valorMaximo;
                                  _model.filtroPrecoMinimo = valorMinimo;
                                  safeSetState(() {});
                                  safeSetState(() {
                                    _model.txfValorMaxTextController?.text =
                                        formatNumber(
                                      _model.filtroPrecoMaximo,
                                      formatType: FormatType.decimal,
                                      decimalType: DecimalType.commaDecimal,
                                      currency: 'R\$ ',
                                    );
                                  });
                                  safeSetState(() {
                                    _model.txfValorMinTextController?.text =
                                        formatNumber(
                                      _model.filtroPrecoMinimo,
                                      formatType: FormatType.decimal,
                                      decimalType: DecimalType.commaDecimal,
                                      currency: 'R\$ ',
                                    );
                                  });
                                },
                              ),
                            ),
                          ]
                              .divide(SizedBox(height: 20.0))
                              .addToStart(SizedBox(height: 20.0))
                              .addToEnd(SizedBox(height: 20.0)),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(32.0, 0.0, 32.0, 0.0),
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(90.0),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tipo de imóvel',
                              style: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .override(
                                    fontFamily: 'Host Grotesk',
                                    letterSpacing: 0.0,
                                    lineHeight: 1.2,
                                  ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: FlutterFlowCheckboxGroup(
                                    options: _model.tiposDisponiveis.toList(),
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.cboxTipoValues = val);
                                      _model.filtroTipos = _model
                                          .cboxTipoValues!
                                          .toList()
                                          .cast<String>();
                                      safeSetState(() {});
                                    },
                                    controller:
                                        _model.cboxTipoValueController ??=
                                            FormFieldController<List<String>>(
                                      List.from(
                                          FFAppState().filtroBusca.tipo ?? []),
                                    ),
                                    activeColor:
                                        FlutterFlowTheme.of(context).primary,
                                    checkColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    checkboxBorderColor:
                                        FlutterFlowTheme.of(context).lineColor,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .override(
                                          fontFamily: 'Host Grotesk',
                                          letterSpacing: 0.0,
                                        ),
                                    checkboxBorderRadius:
                                        BorderRadius.circular(4.0),
                                    initialized: _model.cboxTipoValues != null,
                                  ),
                                ),
                              ],
                            ),
                          ]
                              .divide(SizedBox(height: 20.0))
                              .addToStart(SizedBox(height: 20.0))
                              .addToEnd(SizedBox(height: 20.0)),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(32.0, 0.0, 32.0, 0.0),
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(90.0),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Bairros',
                              style: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .override(
                                    fontFamily: 'Host Grotesk',
                                    letterSpacing: 0.0,
                                    lineHeight: 1.2,
                                  ),
                            ),
                            FlutterFlowDropDown<int>(
                              multiSelectController: _model
                                      .dropBairroValueController ??=
                                  FormListFieldController<int>(
                                      _model.dropBairroValue ??= List<int>.from(
                                FFAppState().filtroBusca.bairrosSelecionados ??
                                    [],
                              )),
                              options: List<int>.from(_model.listaBairros
                                  .map((e) => e.bairroId)
                                  .withoutNulls
                                  .toList()),
                              optionLabels: _model.listaBairros
                                  .map((e) => e.bairroNome)
                                  .withoutNulls
                                  .toList(),
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: 48.0,
                              menuOffset: Offset(0, -4.0),
                              searchHintTextStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                              searchTextStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              textStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                    lineHeight: 1.0,
                                  ),
                              hintText: 'Selecionar bairros',
                              searchHintText: 'Buscar bairro...',
                              searchCursorColor:
                                  FlutterFlowTheme.of(context).primary,
                              icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: FlutterFlowTheme.of(context).primaryText,
                                size: 24.0,
                              ),
                              elevation: 0.0,
                              borderColor:
                                  FlutterFlowTheme.of(context).lineColor,
                              borderWidth: 2.0,
                              borderRadius: 24.0,
                              margin: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 0.0, 12.0, 0.0),
                              hidesUnderline: true,
                              isOverButton: false,
                              isSearchable: true,
                              isMultiSelect: true,
                              onMultiSelectChanged: (val) => safeSetState(
                                  () => _model.dropBairroValue = val),
                            ),
                          ]
                              .divide(SizedBox(height: 20.0))
                              .addToStart(SizedBox(height: 20.0))
                              .addToEnd(SizedBox(height: 20.0)),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(32.0, 0.0, 32.0, 0.0),
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(90.0),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Cômodos',
                              style: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .override(
                                    fontFamily: 'Host Grotesk',
                                    letterSpacing: 0.0,
                                    lineHeight: 1.2,
                                  ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Icon(
                                      FFIcons.khotelBedLine,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 18.0,
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        'Quartos',
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                                FlutterFlowChoiceChips(
                                  options: [
                                    ChipData('Todos'),
                                    ChipData('  1  '),
                                    ChipData(' 2  '),
                                    ChipData(' 3  '),
                                    ChipData('4+')
                                  ],
                                  onChanged: (val) => safeSetState(() => _model
                                      .choiQuartosValue = val?.firstOrNull),
                                  selectedChipStyle: ChipStyle(
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).primary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    iconColor: Color(0x00000000),
                                    iconSize: 16.0,
                                    labelPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            12.0, 6.0, 12.0, 6.0),
                                    elevation: 0.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).primary,
                                    borderWidth: 2.0,
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                  unselectedChipStyle: ChipStyle(
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .primaryBackground,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    iconColor: Color(0x00000000),
                                    iconSize: 16.0,
                                    labelPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            12.0, 6.0, 12.0, 6.0),
                                    elevation: 0.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).lineColor,
                                    borderWidth: 2.0,
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                  chipSpacing: 8.0,
                                  rowSpacing: 20.0,
                                  multiselect: false,
                                  initialized: _model.choiQuartosValue != null,
                                  alignment: WrapAlignment.start,
                                  controller:
                                      _model.choiQuartosValueController ??=
                                          FormFieldController<List<String>>(
                                    [
                                      () {
                                        if ((FFAppState()
                                                    .filtroBusca
                                                    .quartosMax ==
                                                1) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .quartosMin ==
                                                1)) {
                                          return '  1  ';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .quartosMax ==
                                                2) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .quartosMin ==
                                                2)) {
                                          return ' 2  ';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .quartosMax ==
                                                3) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .quartosMin ==
                                                3)) {
                                          return ' 3  ';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .quartosMax ==
                                                10) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .quartosMin ==
                                                4)) {
                                          return '4+';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .quartosMax ==
                                                10) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .quartosMin ==
                                                0)) {
                                          return 'Todos';
                                        } else {
                                          return '';
                                        }
                                      }()
                                    ],
                                  ),
                                  wrapped: false,
                                ),
                              ].divide(SizedBox(height: 12.0)),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Icon(
                                      FFIcons.kdoorLine,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 18.0,
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        'Suites',
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                                FlutterFlowChoiceChips(
                                  options: [
                                    ChipData('Todos'),
                                    ChipData('  1  '),
                                    ChipData(' 2  '),
                                    ChipData(' 3  '),
                                    ChipData('4+')
                                  ],
                                  onChanged: (val) => safeSetState(() => _model
                                      .choiSuitesValue = val?.firstOrNull),
                                  selectedChipStyle: ChipStyle(
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).primary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    iconColor: Color(0x00000000),
                                    iconSize: 16.0,
                                    labelPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            12.0, 6.0, 12.0, 6.0),
                                    elevation: 0.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).primary,
                                    borderWidth: 2.0,
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                  unselectedChipStyle: ChipStyle(
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .primaryBackground,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    iconColor: Color(0x00000000),
                                    iconSize: 16.0,
                                    labelPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            12.0, 6.0, 12.0, 6.0),
                                    elevation: 0.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).lineColor,
                                    borderWidth: 2.0,
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                  chipSpacing: 8.0,
                                  rowSpacing: 20.0,
                                  multiselect: false,
                                  initialized: _model.choiSuitesValue != null,
                                  alignment: WrapAlignment.start,
                                  controller:
                                      _model.choiSuitesValueController ??=
                                          FormFieldController<List<String>>(
                                    [
                                      () {
                                        if ((FFAppState()
                                                    .filtroBusca
                                                    .suitesMax ==
                                                1) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .suitesMin ==
                                                1)) {
                                          return '  1  ';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .suitesMax ==
                                                2) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .suitesMin ==
                                                2)) {
                                          return ' 2  ';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .suitesMax ==
                                                3) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .suitesMin ==
                                                3)) {
                                          return ' 3  ';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .suitesMax ==
                                                10) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .suitesMin ==
                                                4)) {
                                          return '4+';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .suitesMax ==
                                                10) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .suitesMin ==
                                                0)) {
                                          return 'Todos';
                                        } else {
                                          return '';
                                        }
                                      }()
                                    ],
                                  ),
                                  wrapped: false,
                                ),
                              ].divide(SizedBox(height: 12.0)),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Icon(
                                      Icons.bathtub_outlined,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 18.0,
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        'Banheiros',
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                                FlutterFlowChoiceChips(
                                  options: [
                                    ChipData('Todos'),
                                    ChipData('  1  '),
                                    ChipData(' 2  '),
                                    ChipData(' 3  '),
                                    ChipData('4+')
                                  ],
                                  onChanged: (val) => safeSetState(() => _model
                                      .choiBanheirosValue = val?.firstOrNull),
                                  selectedChipStyle: ChipStyle(
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).primary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    iconColor: Color(0x00000000),
                                    iconSize: 16.0,
                                    labelPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            12.0, 6.0, 12.0, 6.0),
                                    elevation: 0.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).primary,
                                    borderWidth: 2.0,
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                  unselectedChipStyle: ChipStyle(
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .primaryBackground,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    iconColor: Color(0x00000000),
                                    iconSize: 16.0,
                                    labelPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            12.0, 6.0, 12.0, 6.0),
                                    elevation: 0.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).lineColor,
                                    borderWidth: 2.0,
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                  chipSpacing: 8.0,
                                  rowSpacing: 20.0,
                                  multiselect: false,
                                  initialized:
                                      _model.choiBanheirosValue != null,
                                  alignment: WrapAlignment.start,
                                  controller:
                                      _model.choiBanheirosValueController ??=
                                          FormFieldController<List<String>>(
                                    [
                                      () {
                                        if ((FFAppState()
                                                    .filtroBusca
                                                    .banheirosMax ==
                                                1) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .banheirosMin ==
                                                1)) {
                                          return '  1  ';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .banheirosMax ==
                                                2) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .banheirosMin ==
                                                2)) {
                                          return ' 2  ';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .banheirosMax ==
                                                3) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .banheirosMin ==
                                                3)) {
                                          return ' 3  ';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .banheirosMax ==
                                                10) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .banheirosMin ==
                                                4)) {
                                          return '4+';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .banheirosMax ==
                                                10) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .banheirosMin ==
                                                0)) {
                                          return 'Todos';
                                        } else {
                                          return '';
                                        }
                                      }()
                                    ],
                                  ),
                                  wrapped: false,
                                ),
                              ].divide(SizedBox(height: 12.0)),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Icon(
                                      FFIcons.kcarLine,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 18.0,
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        'Vagas',
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                                FlutterFlowChoiceChips(
                                  options: [
                                    ChipData('Todos'),
                                    ChipData('  1  '),
                                    ChipData(' 2  '),
                                    ChipData(' 3  '),
                                    ChipData('4+')
                                  ],
                                  onChanged: (val) => safeSetState(() =>
                                      _model.choiVagasValue = val?.firstOrNull),
                                  selectedChipStyle: ChipStyle(
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).primary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    iconColor: Color(0x00000000),
                                    iconSize: 16.0,
                                    labelPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            12.0, 6.0, 12.0, 6.0),
                                    elevation: 0.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).primary,
                                    borderWidth: 2.0,
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                  unselectedChipStyle: ChipStyle(
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .primaryBackground,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    iconColor: Color(0x00000000),
                                    iconSize: 16.0,
                                    labelPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            12.0, 6.0, 12.0, 6.0),
                                    elevation: 0.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).lineColor,
                                    borderWidth: 2.0,
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                  chipSpacing: 8.0,
                                  rowSpacing: 20.0,
                                  multiselect: false,
                                  initialized: _model.choiVagasValue != null,
                                  alignment: WrapAlignment.start,
                                  controller:
                                      _model.choiVagasValueController ??=
                                          FormFieldController<List<String>>(
                                    [
                                      () {
                                        if ((FFAppState()
                                                    .filtroBusca
                                                    .vagasMax ==
                                                1) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .vagasMin ==
                                                1)) {
                                          return '  1  ';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .vagasMax ==
                                                2) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .vagasMin ==
                                                2)) {
                                          return ' 2  ';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .vagasMax ==
                                                3) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .vagasMin ==
                                                3)) {
                                          return ' 3  ';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .vagasMax ==
                                                10) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .vagasMin ==
                                                4)) {
                                          return '4+';
                                        } else if ((FFAppState()
                                                    .filtroBusca
                                                    .vagasMax ==
                                                10) &&
                                            (FFAppState()
                                                    .filtroBusca
                                                    .vagasMin ==
                                                0)) {
                                          return 'Todos';
                                        } else {
                                          return '';
                                        }
                                      }()
                                    ],
                                  ),
                                  wrapped: false,
                                ),
                              ].divide(SizedBox(height: 12.0)),
                            ),
                          ]
                              .divide(SizedBox(height: 20.0))
                              .addToStart(SizedBox(height: 20.0))
                              .addToEnd(SizedBox(height: 20.0)),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(32.0, 0.0, 32.0, 0.0),
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(90.0),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Metragem',
                              style: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .override(
                                    fontFamily: 'Host Grotesk',
                                    letterSpacing: 0.0,
                                    lineHeight: 1.2,
                                  ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: Container(
                                    width: 200.0,
                                    child: TextFormField(
                                      controller:
                                          _model.txfMetragemMinTextController,
                                      focusNode: _model.txfMetragemMinFocusNode,
                                      onFieldSubmitted: (_) async {
                                        _model.filtroMetragemMinimo =
                                            functions.validarValorMinimo(
                                                _model
                                                    .txfMetragemMinTextController
                                                    .text,
                                                _model.filtroMetragemMaxima,
                                                _model.limiteMetragemMinimo,
                                                _model.limiteMetragemMaxima);
                                        safeSetState(() {});
                                        safeSetState(() {
                                          _model.txfMetragemMinTextController
                                              ?.text = formatNumber(
                                            _model.filtroMetragemMinimo,
                                            formatType: FormatType.custom,
                                            format: '#,##0.## m²',
                                            locale: 'pt_BR',
                                          );
                                        });
                                      },
                                      autofocus: false,
                                      enabled: true,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        isDense: true,
                                        labelText: 'Mín.',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        alignLabelWithHint: false,
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .lineColor,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyLarge
                                                    .fontStyle,
                                          ),
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                              decimal: true),
                                      cursorColor: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      enableInteractiveSelection: true,
                                      validator: _model
                                          .txfMetragemMinTextControllerValidator
                                          .asValidator(context),
                                    ),
                                  ),
                                ),
                                Text(
                                  '-',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyLarge
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyLarge
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontStyle,
                                      ),
                                ),
                                Expanded(
                                  child: Container(
                                    width: 200.0,
                                    child: TextFormField(
                                      controller:
                                          _model.txfMetragemMaxTextController,
                                      focusNode: _model.txfMetragemMaxFocusNode,
                                      onFieldSubmitted: (_) async {
                                        _model.filtroMetragemMaxima =
                                            functions.validarValorMaximo(
                                                _model
                                                    .txfMetragemMaxTextController
                                                    .text,
                                                _model.filtroMetragemMinimo,
                                                _model.limiteMetragemMinimo,
                                                _model.limiteMetragemMaxima);
                                        safeSetState(() {});
                                        safeSetState(() {
                                          _model.txfMetragemMaxTextController
                                              ?.text = formatNumber(
                                            _model.filtroMetragemMaxima,
                                            formatType: FormatType.custom,
                                            format: '#,##0.## m²',
                                            locale: 'pt_BR',
                                          );
                                        });
                                      },
                                      autofocus: false,
                                      enabled: true,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        isDense: true,
                                        labelText: 'Max.',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        alignLabelWithHint: false,
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .lineColor,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyLarge
                                                    .fontStyle,
                                          ),
                                      cursorColor: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      enableInteractiveSelection: true,
                                      validator: _model
                                          .txfMetragemMaxTextControllerValidator
                                          .asValidator(context),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 12.0)),
                            ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: 20.0,
                              child: custom_widgets.SliderDeFiltro(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                height: 20.0,
                                min: _model.limiteMetragemMinimo,
                                max: _model.limiteMetragemMaxima,
                                startValue: _model.filtroMetragemMinimo,
                                endValue: _model.filtroMetragemMaxima,
                                activeTrackColor:
                                    FlutterFlowTheme.of(context).primary,
                                inactiveTrackColor:
                                    FlutterFlowTheme.of(context).lineColor,
                                thumbColor:
                                    FlutterFlowTheme.of(context).primary,
                                overlayColor:
                                    FlutterFlowTheme.of(context).transparente,
                                thumbRadius: 16.0,
                                overlayRadius: 18.0,
                                stepSize: 5.0,
                                roundValue: true,
                                numDecimalPlaces: 0,
                                thumbStrokeColor: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                thumbStrokeWidth: 4.0,
                                showValue: false,
                                onRangeChanged:
                                    (valorMinimo, valorMaximo) async {
                                  _model.filtroMetragemMinimo = valorMinimo;
                                  _model.filtroMetragemMaxima = valorMaximo;
                                  safeSetState(() {});
                                  safeSetState(() {
                                    _model.txfMetragemMaxTextController?.text =
                                        formatNumber(
                                      _model.filtroMetragemMaxima,
                                      formatType: FormatType.custom,
                                      format: '#,##0.## m²',
                                      locale: 'pt_BR',
                                    );
                                  });
                                  safeSetState(() {
                                    _model.txfMetragemMinTextController?.text =
                                        formatNumber(
                                      _model.filtroMetragemMinimo,
                                      formatType: FormatType.custom,
                                      format: '#,##0.## m²',
                                      locale: 'pt_BR',
                                    );
                                  });
                                },
                              ),
                            ),
                          ]
                              .divide(SizedBox(height: 20.0))
                              .addToStart(SizedBox(height: 20.0))
                              .addToEnd(SizedBox(height: 20.0)),
                        ),
                      ),
                    ),
                    Divider(
                      height: 2.0,
                      thickness: 2.0,
                      color: FlutterFlowTheme.of(context).lineColor,
                    ),
                    Container(
                      width: MediaQuery.sizeOf(context).width * 1.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).roxoClaro,
                        borderRadius: BorderRadius.circular(0.0),
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            32.0, 0.0, 32.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Text(
                                  'Exclusivo',
                                  style: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .override(
                                        fontFamily: 'Host Grotesk',
                                        color: FlutterFlowTheme.of(context)
                                            .accent4,
                                        letterSpacing: 0.0,
                                        lineHeight: 1.2,
                                      ),
                                ),
                                Icon(
                                  FFIcons.ksparklingFill,
                                  color: FlutterFlowTheme.of(context).accent4,
                                  size: 24.0,
                                ),
                              ].divide(SizedBox(width: 8.0)),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Switch.adaptive(
                                  value: _model.sthExclusivoValue!,
                                  onChanged: (newValue) async {
                                    safeSetState(() =>
                                        _model.sthExclusivoValue = newValue);
                                  },
                                  activeColor:
                                      FlutterFlowTheme.of(context).accent4,
                                  activeTrackColor:
                                      FlutterFlowTheme.of(context).accent4,
                                  inactiveTrackColor:
                                      FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                  inactiveThumbColor:
                                      FlutterFlowTheme.of(context).accent4,
                                ),
                                Flexible(
                                  child: Text(
                                    'Propriedades premium selecionadas a dedo.',
                                    style: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .override(
                                          fontFamily: 'Host Grotesk',
                                          letterSpacing: 0.0,
                                          lineHeight: 1.0,
                                        ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 8.0)),
                            ),
                          ]
                              .divide(SizedBox(height: 20.0))
                              .addToStart(SizedBox(height: 20.0))
                              .addToEnd(SizedBox(height: 20.0)),
                        ),
                      ),
                    ),
                    Divider(
                      height: 2.0,
                      thickness: 2.0,
                      color: FlutterFlowTheme.of(context).lineColor,
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(32.0, 0.0, 32.0, 0.0),
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(90.0),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Mais filtros',
                              style: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .override(
                                    fontFamily: 'Host Grotesk',
                                    letterSpacing: 0.0,
                                    lineHeight: 1.2,
                                  ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Theme(
                                      data: ThemeData(
                                        checkboxTheme: CheckboxThemeData(
                                          visualDensity: VisualDensity.compact,
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4.0),
                                          ),
                                        ),
                                        unselectedWidgetColor:
                                            FlutterFlowTheme.of(context)
                                                .lineColor,
                                      ),
                                      child: Checkbox(
                                        value: _model.cboxMobiliaValue ??=
                                            FFAppState().filtroBusca.temMobilia,
                                        onChanged: (newValue) async {
                                          safeSetState(() => _model
                                              .cboxMobiliaValue = newValue!);
                                        },
                                        side: (FlutterFlowTheme.of(context)
                                                    .lineColor !=
                                                null)
                                            ? BorderSide(
                                                width: 2,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lineColor,
                                              )
                                            : null,
                                        activeColor:
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                        checkColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                    ),
                                    Icon(
                                      FFIcons.ksofaLine,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 20.0,
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        'Mobiliado',
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .override(
                                              fontFamily: 'Host Grotesk',
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Theme(
                                      data: ThemeData(
                                        checkboxTheme: CheckboxThemeData(
                                          visualDensity: VisualDensity.compact,
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4.0),
                                          ),
                                        ),
                                        unselectedWidgetColor:
                                            FlutterFlowTheme.of(context)
                                                .lineColor,
                                      ),
                                      child: Checkbox(
                                        value: _model.cboxPetsValue ??=
                                            FFAppState().filtroBusca.aceitaPet,
                                        onChanged: (newValue) async {
                                          safeSetState(() =>
                                              _model.cboxPetsValue = newValue!);
                                        },
                                        side: (FlutterFlowTheme.of(context)
                                                    .lineColor !=
                                                null)
                                            ? BorderSide(
                                                width: 2,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lineColor,
                                              )
                                            : null,
                                        activeColor:
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                        checkColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                    ),
                                    Icon(
                                      FFIcons.kbaiduLine,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 20.0,
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        'Aceita pets',
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .override(
                                              fontFamily: 'Host Grotesk',
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Theme(
                                      data: ThemeData(
                                        checkboxTheme: CheckboxThemeData(
                                          visualDensity: VisualDensity.compact,
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4.0),
                                          ),
                                        ),
                                        unselectedWidgetColor:
                                            FlutterFlowTheme.of(context)
                                                .lineColor,
                                      ),
                                      child: Checkbox(
                                        value: _model.cboxQuintalValue ??=
                                            FFAppState()
                                                .filtroBusca
                                                .temAreaVerde,
                                        onChanged: (newValue) async {
                                          safeSetState(() => _model
                                              .cboxQuintalValue = newValue!);
                                        },
                                        side: (FlutterFlowTheme.of(context)
                                                    .lineColor !=
                                                null)
                                            ? BorderSide(
                                                width: 2,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lineColor,
                                              )
                                            : null,
                                        activeColor:
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                        checkColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                    ),
                                    Icon(
                                      FFIcons.ktreeLine,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 20.0,
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        'Área verde/quintal',
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .override(
                                              fontFamily: 'Host Grotesk',
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Theme(
                                      data: ThemeData(
                                        checkboxTheme: CheckboxThemeData(
                                          visualDensity: VisualDensity.compact,
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4.0),
                                          ),
                                        ),
                                        unselectedWidgetColor:
                                            FlutterFlowTheme.of(context)
                                                .lineColor,
                                      ),
                                      child: Checkbox(
                                        value: _model.cboxPiscinaValue ??=
                                            FFAppState().filtroBusca.temPiscina,
                                        onChanged: (newValue) async {
                                          safeSetState(() => _model
                                              .cboxPiscinaValue = newValue!);
                                        },
                                        side: (FlutterFlowTheme.of(context)
                                                    .lineColor !=
                                                null)
                                            ? BorderSide(
                                                width: 2,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lineColor,
                                              )
                                            : null,
                                        activeColor:
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                        checkColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                    ),
                                    Icon(
                                      FFIcons.kmistFill,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 20.0,
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        'Piscina',
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .override(
                                              fontFamily: 'Host Grotesk',
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Theme(
                                      data: ThemeData(
                                        checkboxTheme: CheckboxThemeData(
                                          visualDensity: VisualDensity.compact,
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4.0),
                                          ),
                                        ),
                                        unselectedWidgetColor:
                                            FlutterFlowTheme.of(context)
                                                .lineColor,
                                      ),
                                      child: Checkbox(
                                        value: _model.cboxServicoValue ??=
                                            FFAppState()
                                                .filtroBusca
                                                .temAreaServico,
                                        onChanged: (newValue) async {
                                          safeSetState(() => _model
                                              .cboxServicoValue = newValue!);
                                        },
                                        side: (FlutterFlowTheme.of(context)
                                                    .lineColor !=
                                                null)
                                            ? BorderSide(
                                                width: 2,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lineColor,
                                              )
                                            : null,
                                        activeColor:
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                        checkColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                    ),
                                    Icon(
                                      FFIcons.ktShirtAirLine,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 20.0,
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        'Área de serviço',
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .override(
                                              fontFamily: 'Host Grotesk',
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Theme(
                                      data: ThemeData(
                                        checkboxTheme: CheckboxThemeData(
                                          visualDensity: VisualDensity.compact,
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4.0),
                                          ),
                                        ),
                                        unselectedWidgetColor:
                                            FlutterFlowTheme.of(context)
                                                .lineColor,
                                      ),
                                      child: Checkbox(
                                        value: _model.cboxChurrasqueiraValue ??=
                                            FFAppState()
                                                .filtroBusca
                                                .temChurrasqueira,
                                        onChanged: (newValue) async {
                                          safeSetState(() =>
                                              _model.cboxChurrasqueiraValue =
                                                  newValue!);
                                        },
                                        side: (FlutterFlowTheme.of(context)
                                                    .lineColor !=
                                                null)
                                            ? BorderSide(
                                                width: 2,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lineColor,
                                              )
                                            : null,
                                        activeColor:
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                        checkColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                    ),
                                    Icon(
                                      FFIcons.kfireLine,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 20.0,
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        'Churrasqueira',
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .override(
                                              fontFamily: 'Host Grotesk',
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Theme(
                                      data: ThemeData(
                                        checkboxTheme: CheckboxThemeData(
                                          visualDensity: VisualDensity.compact,
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4.0),
                                          ),
                                        ),
                                        unselectedWidgetColor:
                                            FlutterFlowTheme.of(context)
                                                .lineColor,
                                      ),
                                      child: Checkbox(
                                        value: _model.cboxInternetValue ??=
                                            FFAppState()
                                                .filtroBusca
                                                .internetInclusa,
                                        onChanged: (newValue) async {
                                          safeSetState(() => _model
                                              .cboxInternetValue = newValue!);
                                        },
                                        side: (FlutterFlowTheme.of(context)
                                                    .lineColor !=
                                                null)
                                            ? BorderSide(
                                                width: 2,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lineColor,
                                              )
                                            : null,
                                        activeColor:
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                        checkColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                    ),
                                    Icon(
                                      FFIcons.kwifiLine,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 20.0,
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        'Internet inclusa',
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .override(
                                              fontFamily: 'Host Grotesk',
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Theme(
                                      data: ThemeData(
                                        checkboxTheme: CheckboxThemeData(
                                          visualDensity: VisualDensity.compact,
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4.0),
                                          ),
                                        ),
                                        unselectedWidgetColor:
                                            FlutterFlowTheme.of(context)
                                                .lineColor,
                                      ),
                                      child: Checkbox(
                                        value: _model.cboxEnergiaValue ??=
                                            FFAppState()
                                                .filtroBusca
                                                .energiaInclusa,
                                        onChanged: (newValue) async {
                                          safeSetState(() => _model
                                              .cboxEnergiaValue = newValue!);
                                        },
                                        side: (FlutterFlowTheme.of(context)
                                                    .lineColor !=
                                                null)
                                            ? BorderSide(
                                                width: 2,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lineColor,
                                              )
                                            : null,
                                        activeColor:
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                        checkColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                    ),
                                    Icon(
                                      FFIcons.kflashlightLine,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 20.0,
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        'Conta de energia inclusa',
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .override(
                                              fontFamily: 'Host Grotesk',
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Theme(
                                      data: ThemeData(
                                        checkboxTheme: CheckboxThemeData(
                                          visualDensity: VisualDensity.compact,
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4.0),
                                          ),
                                        ),
                                        unselectedWidgetColor:
                                            FlutterFlowTheme.of(context)
                                                .lineColor,
                                      ),
                                      child: Checkbox(
                                        value: _model.cboxAguaValue ??=
                                            FFAppState()
                                                .filtroBusca
                                                .aguaInclusa,
                                        onChanged: (newValue) async {
                                          safeSetState(() =>
                                              _model.cboxAguaValue = newValue!);
                                        },
                                        side: (FlutterFlowTheme.of(context)
                                                    .lineColor !=
                                                null)
                                            ? BorderSide(
                                                width: 2,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lineColor,
                                              )
                                            : null,
                                        activeColor:
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                        checkColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                    ),
                                    Icon(
                                      FFIcons.kwaterPercentLine,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 20.0,
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        'Conta de água inclusa',
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .override(
                                              fontFamily: 'Host Grotesk',
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 4.0)),
                                ),
                              ].divide(SizedBox(height: 12.0)),
                            ),
                          ]
                              .divide(SizedBox(height: 20.0))
                              .addToStart(SizedBox(height: 20.0))
                              .addToEnd(SizedBox(height: 20.0)),
                        ),
                      ),
                    ),
                  ]
                      .addToStart(SizedBox(height: 32.0))
                      .addToEnd(SizedBox(height: 100.0)),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 1.0),
                child: Container(
                  width: double.infinity,
                  height: 85.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primaryBackground,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Divider(
                        height: 2.0,
                        thickness: 2.0,
                        color: FlutterFlowTheme.of(context).lineColor,
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: FFButtonWidget(
                                onPressed: () async {
                                  Navigator.pop(context);
                                },
                                text: 'Cancelar',
                                options: FFButtonOptions(
                                  height: 48.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      30.0, 0.0, 30.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .override(
                                        fontFamily: 'Host Grotesk',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  elevation: 0.0,
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lineColor,
                                    width: 2.0,
                                  ),
                                  borderRadius: BorderRadius.circular(20.0),
                                ),
                              ),
                            ),
                            Expanded(
                              child: FFButtonWidget(
                                onPressed: () async {
                                  if (!(!(_model.filtroTipos.isNotEmpty) &&
                                      ((_model.filtroPrecoMinimo ==
                                              _model.limiteMinimo) &&
                                          (_model.filtroPrecoMaximo ==
                                              _model.limiteMaximo)) &&
                                      (_model.choiQuartosValue == 'Todos') &&
                                      (_model.choiSuitesValue == 'Todos') &&
                                      (_model.choiBanheirosValue == 'Todos') &&
                                      (_model.choiVagasValue == 'Todos') &&
                                      (_model.filtroMetragemMinimo ==
                                          _model.limiteMetragemMinimo) &&
                                      (_model.sthExclusivoValue == false) &&
                                      (_model.cboxMobiliaValue == false) &&
                                      (_model.cboxPetsValue == false) &&
                                      (_model.cboxQuintalValue == false) &&
                                      (_model.cboxPiscinaValue == false) &&
                                      (_model.cboxServicoValue == false) &&
                                      (_model.cboxChurrasqueiraValue ==
                                          false) &&
                                      (_model.cboxInternetValue == false) &&
                                      (_model.cboxEnergiaValue == false) &&
                                      (_model.cboxAguaValue == false) &&
                                      !(_model.dropBairroValue != null &&
                                          (_model.dropBairroValue)!
                                              .isNotEmpty))) {
                                    if (FFAppState().filtroBusca.tipoValor ==
                                        'Valor total') {
                                      FFAppState().filtroBusca =
                                          FiltroBuscaStruct(
                                        tipoValor: _model.tipoValor,
                                        valorAluguelMax: _model.limiteMaximo,
                                        valorAluguelMin: _model.limiteMinimo,
                                        valorTotalMax: _model.filtroPrecoMaximo,
                                        valorTotalMin: _model.filtroPrecoMinimo,
                                        metrosQuadradosMax:
                                            _model.filtroMetragemMaxima,
                                        metrosQuadradosMin:
                                            _model.filtroMetragemMinimo,
                                        tipo: _model.filtroTipos.length == 0
                                            ? _model.tiposDisponiveis
                                            : _model.filtroTipos,
                                        quartosMax: () {
                                          if (_model.choiQuartosValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model.choiQuartosValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model.choiQuartosValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model.choiQuartosValue ==
                                              '4+') {
                                            return 10;
                                          } else {
                                            return 10;
                                          }
                                        }(),
                                        quartosMin: () {
                                          if (_model.choiQuartosValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model.choiQuartosValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model.choiQuartosValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model.choiQuartosValue ==
                                              '4+') {
                                            return 4;
                                          } else {
                                            return 0;
                                          }
                                        }(),
                                        suitesMax: () {
                                          if (_model.choiSuitesValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model.choiSuitesValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model.choiSuitesValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model.choiSuitesValue ==
                                              '4+') {
                                            return 10;
                                          } else {
                                            return 10;
                                          }
                                        }(),
                                        suitesMin: () {
                                          if (_model.choiSuitesValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model.choiSuitesValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model.choiSuitesValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model.choiSuitesValue ==
                                              '4+') {
                                            return 4;
                                          } else {
                                            return 0;
                                          }
                                        }(),
                                        banheirosMax: () {
                                          if (_model.choiBanheirosValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model
                                                  .choiBanheirosValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model
                                                  .choiBanheirosValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model
                                                  .choiBanheirosValue ==
                                              '4+') {
                                            return 10;
                                          } else {
                                            return 10;
                                          }
                                        }(),
                                        banheirosMin: () {
                                          if (_model.choiBanheirosValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model
                                                  .choiBanheirosValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model
                                                  .choiBanheirosValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model
                                                  .choiBanheirosValue ==
                                              '4+') {
                                            return 4;
                                          } else {
                                            return 0;
                                          }
                                        }(),
                                        vagasMax: () {
                                          if (_model.choiVagasValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model.choiVagasValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model.choiVagasValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model.choiVagasValue ==
                                              '4+') {
                                            return 10;
                                          } else {
                                            return 10;
                                          }
                                        }(),
                                        vagasMin: () {
                                          if (_model.choiVagasValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model.choiVagasValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model.choiVagasValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model.choiVagasValue ==
                                              '4+') {
                                            return 4;
                                          } else {
                                            return 0;
                                          }
                                        }(),
                                        exclusivo: _model.sthExclusivoValue,
                                        aceitaPet: _model.cboxPetsValue,
                                        temMobilia: _model.cboxMobiliaValue,
                                        temPiscina: _model.cboxPiscinaValue,
                                        temChurrasqueira:
                                            _model.cboxChurrasqueiraValue,
                                        temAreaServico: _model.cboxServicoValue,
                                        temAreaVerde: _model.cboxQuintalValue,
                                        internetInclusa:
                                            _model.cboxInternetValue,
                                        aguaInclusa: _model.cboxAguaValue,
                                        energiaInclusa: _model.cboxEnergiaValue,
                                        bairrosSelecionados:
                                            _model.dropBairroValue,
                                      );
                                      safeSetState(() {});
                                      _model.outFiltroTotal =
                                          await QuitinetesComFotoTable()
                                              .queryRows(
                                        queryFn: (q) => q
                                            .lteOrNull(
                                              'total',
                                              FFAppState()
                                                  .filtroBusca
                                                  .valorTotalMax,
                                            )
                                            .gteOrNull(
                                              'total',
                                              FFAppState()
                                                  .filtroBusca
                                                  .valorTotalMin,
                                            )
                                            .lteOrNull(
                                              'valor_aluguel',
                                              FFAppState()
                                                  .filtroBusca
                                                  .valorAluguelMax,
                                            )
                                            .gteOrNull(
                                              'valor_aluguel',
                                              FFAppState()
                                                  .filtroBusca
                                                  .valorAluguelMin,
                                            )
                                            .lteOrNull(
                                              'metros_quadrados',
                                              FFAppState()
                                                  .filtroBusca
                                                  .metrosQuadradosMax,
                                            )
                                            .gteOrNull(
                                              'metros_quadrados',
                                              FFAppState()
                                                  .filtroBusca
                                                  .metrosQuadradosMin,
                                            )
                                            .inFilterOrNull(
                                              'tipo',
                                              _model.filtroTipos.length == 0
                                                  ? _model.tiposDisponiveis
                                                  : _model.filtroTipos,
                                            )
                                            .lteOrNull(
                                              'qnt_quartos',
                                              FFAppState()
                                                  .filtroBusca
                                                  .quartosMax,
                                            )
                                            .gteOrNull(
                                              'qnt_quartos',
                                              FFAppState()
                                                  .filtroBusca
                                                  .quartosMin,
                                            )
                                            .lteOrNull(
                                              'qnt_suites',
                                              FFAppState()
                                                  .filtroBusca
                                                  .suitesMax,
                                            )
                                            .gteOrNull(
                                              'qnt_suites',
                                              FFAppState()
                                                  .filtroBusca
                                                  .suitesMin,
                                            )
                                            .lteOrNull(
                                              'qnt_banheiros',
                                              FFAppState()
                                                  .filtroBusca
                                                  .banheirosMax,
                                            )
                                            .gteOrNull(
                                              'qnt_banheiros',
                                              FFAppState()
                                                  .filtroBusca
                                                  .banheirosMin,
                                            )
                                            .lteOrNull(
                                              'qnt_vagas',
                                              FFAppState().filtroBusca.vagasMax,
                                            )
                                            .gteOrNull(
                                              'qnt_vagas',
                                              FFAppState().filtroBusca.vagasMin,
                                            )
                                            .eqOrNull(
                                              'cidade_id',
                                              FFAppState().cidadeSelecionada,
                                            )
                                            .eqOrNull(
                                              'em_breve',
                                              false,
                                            )
                                            .eqOrNull(
                                              'status',
                                              'Disponível',
                                            )
                                            .inFilterOrNull(
                                              'bairro_id',
                                              FFAppState()
                                                      .filtroBusca
                                                      .bairrosSelecionados
                                                      .isNotEmpty
                                                  ? FFAppState()
                                                      .filtroBusca
                                                      .bairrosSelecionados
                                                  : _model.listaBairros
                                                      .map((e) => e.bairroId)
                                                      .withoutNulls
                                                      .toList(),
                                            ),
                                      );
                                      _model.resultadosOrdenadosTotal =
                                          await actions
                                              .ordenarResultadosImoveis(
                                        _model.outFiltroTotal!.toList(),
                                        FFAppState().filtroOrdem,
                                        FFAppState().filtroBusca.tipoValor ==
                                                'Valor total'
                                            ? 'total'
                                            : 'valor_aluguel',
                                        'data_publicacao',
                                        FFAppState().filtroBusca.aceitaPet,
                                        FFAppState().filtroBusca.temMobilia,
                                        FFAppState().filtroBusca.temPiscina,
                                        FFAppState()
                                            .filtroBusca
                                            .temChurrasqueira,
                                        FFAppState().filtroBusca.temAreaServico,
                                        FFAppState().filtroBusca.temAreaVerde,
                                        FFAppState()
                                            .filtroBusca
                                            .internetInclusa,
                                        FFAppState().filtroBusca.aguaInclusa,
                                        FFAppState().filtroBusca.energiaInclusa,
                                        FFAppState().filtroBusca.exclusivo,
                                      );
                                      await widget.atualizarBuscar?.call(
                                        _model.resultadosOrdenadosTotal!,
                                      );
                                    } else {
                                      FFAppState().filtroBusca =
                                          FiltroBuscaStruct(
                                        tipoValor: _model.tipoValor,
                                        valorAluguelMax:
                                            _model.filtroPrecoMaximo,
                                        valorAluguelMin:
                                            _model.filtroPrecoMinimo,
                                        valorTotalMax: _model.limiteMaximo,
                                        valorTotalMin: _model.limiteMinimo,
                                        metrosQuadradosMax:
                                            _model.filtroMetragemMaxima,
                                        metrosQuadradosMin:
                                            _model.filtroMetragemMinimo,
                                        tipo: _model.filtroTipos.length == 0
                                            ? _model.tiposDisponiveis
                                            : _model.filtroTipos,
                                        quartosMax: () {
                                          if (_model.choiQuartosValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model.choiQuartosValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model.choiQuartosValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model.choiQuartosValue ==
                                              '4+') {
                                            return 10;
                                          } else {
                                            return 10;
                                          }
                                        }(),
                                        quartosMin: () {
                                          if (_model.choiQuartosValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model.choiQuartosValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model.choiQuartosValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model.choiQuartosValue ==
                                              '4+') {
                                            return 4;
                                          } else {
                                            return 0;
                                          }
                                        }(),
                                        suitesMax: () {
                                          if (_model.choiSuitesValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model.choiSuitesValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model.choiSuitesValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model.choiSuitesValue ==
                                              '4+') {
                                            return 10;
                                          } else {
                                            return 10;
                                          }
                                        }(),
                                        suitesMin: () {
                                          if (_model.choiSuitesValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model.choiSuitesValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model.choiSuitesValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model.choiSuitesValue ==
                                              '4+') {
                                            return 4;
                                          } else {
                                            return 0;
                                          }
                                        }(),
                                        banheirosMax: () {
                                          if (_model.choiBanheirosValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model
                                                  .choiBanheirosValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model
                                                  .choiBanheirosValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model
                                                  .choiBanheirosValue ==
                                              '4+') {
                                            return 10;
                                          } else {
                                            return 10;
                                          }
                                        }(),
                                        banheirosMin: () {
                                          if (_model.choiBanheirosValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model
                                                  .choiBanheirosValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model
                                                  .choiBanheirosValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model
                                                  .choiBanheirosValue ==
                                              '4+') {
                                            return 4;
                                          } else {
                                            return 0;
                                          }
                                        }(),
                                        vagasMax: () {
                                          if (_model.choiVagasValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model.choiVagasValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model.choiVagasValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model.choiVagasValue ==
                                              '4+') {
                                            return 10;
                                          } else {
                                            return 10;
                                          }
                                        }(),
                                        vagasMin: () {
                                          if (_model.choiVagasValue ==
                                              '  1  ') {
                                            return 1;
                                          } else if (_model.choiVagasValue ==
                                              ' 2  ') {
                                            return 2;
                                          } else if (_model.choiVagasValue ==
                                              ' 3  ') {
                                            return 3;
                                          } else if (_model.choiVagasValue ==
                                              '4+') {
                                            return 4;
                                          } else {
                                            return 0;
                                          }
                                        }(),
                                        exclusivo: _model.sthExclusivoValue,
                                        aceitaPet: _model.cboxPetsValue,
                                        temMobilia: _model.cboxMobiliaValue,
                                        temPiscina: _model.cboxPiscinaValue,
                                        temChurrasqueira:
                                            _model.cboxChurrasqueiraValue,
                                        temAreaServico: _model.cboxServicoValue,
                                        temAreaVerde: _model.cboxQuintalValue,
                                        internetInclusa:
                                            _model.cboxInternetValue,
                                        aguaInclusa: _model.cboxAguaValue,
                                        energiaInclusa: _model.cboxEnergiaValue,
                                        bairrosSelecionados:
                                            _model.dropBairroValue,
                                      );
                                      safeSetState(() {});
                                      _model.outFiltroAluguel =
                                          await QuitinetesComFotoTable()
                                              .queryRows(
                                        queryFn: (q) => q
                                            .lteOrNull(
                                              'total',
                                              FFAppState()
                                                  .filtroBusca
                                                  .valorTotalMax,
                                            )
                                            .gteOrNull(
                                              'total',
                                              FFAppState()
                                                  .filtroBusca
                                                  .valorTotalMin,
                                            )
                                            .lteOrNull(
                                              'valor_aluguel',
                                              FFAppState()
                                                  .filtroBusca
                                                  .valorAluguelMax,
                                            )
                                            .gteOrNull(
                                              'valor_aluguel',
                                              FFAppState()
                                                  .filtroBusca
                                                  .valorAluguelMin,
                                            )
                                            .lteOrNull(
                                              'metros_quadrados',
                                              FFAppState()
                                                  .filtroBusca
                                                  .metrosQuadradosMax,
                                            )
                                            .gteOrNull(
                                              'metros_quadrados',
                                              FFAppState()
                                                  .filtroBusca
                                                  .metrosQuadradosMin,
                                            )
                                            .inFilterOrNull(
                                              'tipo',
                                              _model.filtroTipos.length == 0
                                                  ? _model.tiposDisponiveis
                                                  : _model.filtroTipos,
                                            )
                                            .lteOrNull(
                                              'qnt_quartos',
                                              FFAppState()
                                                  .filtroBusca
                                                  .quartosMax,
                                            )
                                            .gteOrNull(
                                              'qnt_quartos',
                                              FFAppState()
                                                  .filtroBusca
                                                  .quartosMin,
                                            )
                                            .lteOrNull(
                                              'qnt_suites',
                                              FFAppState()
                                                  .filtroBusca
                                                  .suitesMax,
                                            )
                                            .gteOrNull(
                                              'qnt_suites',
                                              FFAppState()
                                                  .filtroBusca
                                                  .suitesMin,
                                            )
                                            .lteOrNull(
                                              'qnt_banheiros',
                                              FFAppState()
                                                  .filtroBusca
                                                  .banheirosMax,
                                            )
                                            .gteOrNull(
                                              'qnt_banheiros',
                                              FFAppState()
                                                  .filtroBusca
                                                  .banheirosMin,
                                            )
                                            .lteOrNull(
                                              'qnt_vagas',
                                              FFAppState().filtroBusca.vagasMax,
                                            )
                                            .gteOrNull(
                                              'qnt_vagas',
                                              FFAppState().filtroBusca.vagasMin,
                                            )
                                            .eqOrNull(
                                              'cidade_id',
                                              FFAppState().cidadeSelecionada,
                                            )
                                            .eqOrNull(
                                              'em_breve',
                                              false,
                                            )
                                            .eqOrNull(
                                              'status',
                                              'Disponível',
                                            )
                                            .inFilterOrNull(
                                              'bairro_id',
                                              FFAppState()
                                                      .filtroBusca
                                                      .bairrosSelecionados
                                                      .isNotEmpty
                                                  ? FFAppState()
                                                      .filtroBusca
                                                      .bairrosSelecionados
                                                  : _model.listaBairros
                                                      .map((e) => e.bairroId)
                                                      .withoutNulls
                                                      .toList(),
                                            ),
                                      );
                                      _model.resultadosOrdenadosAluguel =
                                          await actions
                                              .ordenarResultadosImoveis(
                                        _model.outFiltroAluguel!.toList(),
                                        FFAppState().filtroOrdem,
                                        FFAppState().filtroBusca.tipoValor ==
                                                'Valor total'
                                            ? 'total'
                                            : 'valor_aluguel',
                                        'data_publicacao',
                                        FFAppState().filtroBusca.aceitaPet,
                                        FFAppState().filtroBusca.temMobilia,
                                        FFAppState().filtroBusca.temPiscina,
                                        FFAppState()
                                            .filtroBusca
                                            .temChurrasqueira,
                                        FFAppState().filtroBusca.temAreaServico,
                                        FFAppState().filtroBusca.temAreaVerde,
                                        FFAppState()
                                            .filtroBusca
                                            .internetInclusa,
                                        FFAppState().filtroBusca.aguaInclusa,
                                        FFAppState().filtroBusca.energiaInclusa,
                                        FFAppState().filtroBusca.exclusivo,
                                      );
                                      await widget.atualizarBuscar?.call(
                                        _model.resultadosOrdenadosAluguel!,
                                      );
                                    }
                                  } else {
                                    FFAppState().filtroBusca =
                                        FiltroBuscaStruct(
                                      tipoValor: 'Valor total',
                                      valorAluguelMax: _model.limiteMaximo,
                                      valorAluguelMin: _model.limiteMinimo,
                                      valorTotalMax: _model.limiteMaximo,
                                      valorTotalMin: _model.limiteMinimo,
                                      metrosQuadradosMax:
                                          _model.limiteMetragemMaxima,
                                      metrosQuadradosMin:
                                          _model.limiteMetragemMinimo,
                                      tipo: _model.tiposDisponiveis,
                                      quartosMax: 10,
                                      quartosMin: 0,
                                      suitesMax: 10,
                                      suitesMin: 0,
                                      banheirosMax: 10,
                                      banheirosMin: 0,
                                      vagasMax: 10,
                                      vagasMin: 0,
                                      aceitaPet: false,
                                      temMobilia: false,
                                      temPiscina: false,
                                      temChurrasqueira: false,
                                      temAreaServico: false,
                                      temAreaVerde: false,
                                      internetInclusa: false,
                                      aguaInclusa: false,
                                      energiaInclusa: false,
                                      exclusivo: false,
                                      bairrosSelecionados: [],
                                    );
                                    safeSetState(() {});
                                    _model.outFiltroGeral =
                                        await QuitinetesComFotoTable()
                                            .queryRows(
                                      queryFn: (q) => q
                                          .lteOrNull(
                                            'total',
                                            FFAppState()
                                                .filtroBusca
                                                .valorTotalMax,
                                          )
                                          .gteOrNull(
                                            'total',
                                            FFAppState()
                                                .filtroBusca
                                                .valorTotalMin,
                                          )
                                          .lteOrNull(
                                            'valor_aluguel',
                                            FFAppState()
                                                .filtroBusca
                                                .valorAluguelMax,
                                          )
                                          .gteOrNull(
                                            'valor_aluguel',
                                            FFAppState()
                                                .filtroBusca
                                                .valorAluguelMin,
                                          )
                                          .lteOrNull(
                                            'metros_quadrados',
                                            FFAppState()
                                                .filtroBusca
                                                .metrosQuadradosMax,
                                          )
                                          .gteOrNull(
                                            'metros_quadrados',
                                            FFAppState()
                                                .filtroBusca
                                                .metrosQuadradosMin,
                                          )
                                          .inFilterOrNull(
                                            'tipo',
                                            _model.filtroTipos.length == 0
                                                ? _model.tiposDisponiveis
                                                : _model.filtroTipos,
                                          )
                                          .lteOrNull(
                                            'qnt_quartos',
                                            FFAppState().filtroBusca.quartosMax,
                                          )
                                          .gteOrNull(
                                            'qnt_quartos',
                                            FFAppState().filtroBusca.quartosMin,
                                          )
                                          .lteOrNull(
                                            'qnt_suites',
                                            FFAppState().filtroBusca.suitesMax,
                                          )
                                          .gteOrNull(
                                            'qnt_suites',
                                            FFAppState().filtroBusca.suitesMin,
                                          )
                                          .lteOrNull(
                                            'qnt_banheiros',
                                            FFAppState()
                                                .filtroBusca
                                                .banheirosMax,
                                          )
                                          .gteOrNull(
                                            'qnt_banheiros',
                                            FFAppState()
                                                .filtroBusca
                                                .banheirosMin,
                                          )
                                          .lteOrNull(
                                            'qnt_vagas',
                                            FFAppState().filtroBusca.vagasMax,
                                          )
                                          .gteOrNull(
                                            'qnt_vagas',
                                            FFAppState().filtroBusca.vagasMin,
                                          )
                                          .eqOrNull(
                                            'cidade_id',
                                            FFAppState().cidadeSelecionada,
                                          )
                                          .eqOrNull(
                                            'em_breve',
                                            false,
                                          )
                                          .eqOrNull(
                                            'status',
                                            'Disponível',
                                          ),
                                    );
                                    _model.resultadosOrdenadosGeral =
                                        await actions.ordenarResultadosImoveis(
                                      _model.outFiltroGeral!.toList(),
                                      FFAppState().filtroOrdem,
                                      FFAppState().filtroBusca.tipoValor ==
                                              'Valor total'
                                          ? 'total'
                                          : 'valor_aluguel',
                                      'data_publicacao',
                                      FFAppState().filtroBusca.aceitaPet,
                                      FFAppState().filtroBusca.temMobilia,
                                      FFAppState().filtroBusca.temPiscina,
                                      FFAppState().filtroBusca.temChurrasqueira,
                                      FFAppState().filtroBusca.temAreaServico,
                                      FFAppState().filtroBusca.temAreaVerde,
                                      FFAppState().filtroBusca.internetInclusa,
                                      FFAppState().filtroBusca.aguaInclusa,
                                      FFAppState().filtroBusca.energiaInclusa,
                                      FFAppState().filtroBusca.exclusivo,
                                    );
                                    await widget.atualizarBuscar?.call(
                                      _model.resultadosOrdenadosGeral!,
                                    );
                                  }

                                  Navigator.pop(context);

                                  safeSetState(() {});
                                },
                                text: 'Filtrar',
                                options: FFButtonOptions(
                                  height: 48.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      30.0, 0.0, 30.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: FlutterFlowTheme.of(context).primary,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .override(
                                        fontFamily: 'Host Grotesk',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryBackground,
                                        letterSpacing: 0.0,
                                      ),
                                  elevation: 0.0,
                                  borderSide: BorderSide(
                                    color: FlutterFlowTheme.of(context).primary,
                                    width: 2.0,
                                  ),
                                  borderRadius: BorderRadius.circular(20.0),
                                ),
                              ),
                            ),
                          ].divide(SizedBox(width: 12.0)),
                        ),
                      ),
                    ].divide(SizedBox(height: 16.0)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

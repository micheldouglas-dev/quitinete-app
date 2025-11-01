import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/componentes/barra_navegacao/barra_navegacao_widget.dart';
import '/componentes/componete_filtro/componete_filtro_widget.dart';
import '/components/cluster_bottom_sheet_widget.dart';
import '/components/map_clustter_pin_widget.dart';
import '/components/map_pin_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'pagina_busca_model.dart';
export 'pagina_busca_model.dart';

class PaginaBuscaWidget extends StatefulWidget {
  const PaginaBuscaWidget({super.key});

  static String routeName = 'PaginaBusca';
  static String routePath = '/paginaBusca';

  @override
  State<PaginaBuscaWidget> createState() => _PaginaBuscaWidgetState();
}

class _PaginaBuscaWidgetState extends State<PaginaBuscaWidget> {
  late PaginaBuscaModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaBuscaModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (FFAppState().filtroOrdem == 'Mais recentes') {
        _model.outGeoMaisRecentes = await QuitinetesComFotoTable().queryRows(
          queryFn: (q) => q
              .lteOrNull(
                'valor_aluguel',
                FFAppState().filtroBusca.valorAluguelMax,
              )
              .inFilterOrNull(
                'tipo',
                FFAppState().filtroBusca.tipo,
              )
              .lteOrNull(
                'total',
                FFAppState().filtroBusca.valorTotalMax,
              )
              .lteOrNull(
                'qnt_quartos',
                FFAppState().filtroBusca.quartosMax,
              )
              .lteOrNull(
                'qnt_vagas',
                FFAppState().filtroBusca.vagasMax,
              )
              .lteOrNull(
                'qnt_banheiros',
                FFAppState().filtroBusca.banheirosMax,
              )
              .lteOrNull(
                'metros_quadrados',
                FFAppState().filtroBusca.metrosQuadradosMax,
              )
              .eqOrNull(
                'aceita_pet',
                false,
              )
              .eqOrNull(
                'exclusivo',
                false,
              )
              .eqOrNull(
                'status',
                'Disponível',
              )
              .eqOrNull(
                'em_breve',
                false,
              )
              .eqOrNull(
                'cidade_id',
                FFAppState().cidadeSelecionada,
              )
              .order('data_publicacao'),
        );
        _model.listarQuitinetes =
            _model.outGeoMaisRecentes!.toList().cast<QuitinetesComFotoRow>();
        safeSetState(() {});
      } else if (FFAppState().filtroOrdem == 'Menor valor') {
        _model.outGeoMenorValor = await QuitinetesComFotoTable().queryRows(
          queryFn: (q) => q
              .lteOrNull(
                'valor_aluguel',
                FFAppState().filtroBusca.valorAluguelMax,
              )
              .inFilterOrNull(
                'tipo',
                FFAppState().filtroBusca.tipo,
              )
              .lteOrNull(
                'total',
                FFAppState().filtroBusca.valorTotalMax,
              )
              .lteOrNull(
                'qnt_quartos',
                FFAppState().filtroBusca.quartosMax,
              )
              .lteOrNull(
                'qnt_vagas',
                FFAppState().filtroBusca.vagasMax,
              )
              .lteOrNull(
                'qnt_banheiros',
                FFAppState().filtroBusca.banheirosMax,
              )
              .lteOrNull(
                'metros_quadrados',
                FFAppState().filtroBusca.metrosQuadradosMax,
              )
              .eqOrNull(
                'aceita_pet',
                false,
              )
              .eqOrNull(
                'exclusivo',
                false,
              )
              .eqOrNull(
                'status',
                'Disponível',
              )
              .eqOrNull(
                'em_breve',
                false,
              )
              .eqOrNull(
                'cidade_id',
                FFAppState().cidadeSelecionada,
              )
              .order('total', ascending: true),
        );
        _model.listarQuitinetes =
            _model.outGeoMenorValor!.toList().cast<QuitinetesComFotoRow>();
        safeSetState(() {});
      } else if (FFAppState().filtroOrdem == 'Maior valor') {
        _model.outGeoMaiorValor = await QuitinetesComFotoTable().queryRows(
          queryFn: (q) => q
              .lteOrNull(
                'valor_aluguel',
                FFAppState().filtroBusca.valorAluguelMax,
              )
              .inFilterOrNull(
                'tipo',
                FFAppState().filtroBusca.tipo,
              )
              .lteOrNull(
                'total',
                FFAppState().filtroBusca.valorTotalMax,
              )
              .lteOrNull(
                'qnt_quartos',
                FFAppState().filtroBusca.quartosMax,
              )
              .lteOrNull(
                'qnt_vagas',
                FFAppState().filtroBusca.vagasMax,
              )
              .lteOrNull(
                'qnt_banheiros',
                FFAppState().filtroBusca.banheirosMax,
              )
              .lteOrNull(
                'metros_quadrados',
                FFAppState().filtroBusca.metrosQuadradosMax,
              )
              .eqOrNull(
                'aceita_pet',
                false,
              )
              .eqOrNull(
                'exclusivo',
                false,
              )
              .eqOrNull(
                'status',
                'Disponível',
              )
              .eqOrNull(
                'em_breve',
                false,
              )
              .eqOrNull(
                'cidade_id',
                FFAppState().cidadeSelecionada,
              )
              .order('total'),
        );
        _model.listarQuitinetes =
            _model.outGeoMaiorValor!.toList().cast<QuitinetesComFotoRow>();
        safeSetState(() {});
      } else {
        _model.outGeoMaisRelevantes = await QuitinetesComFotoTable().queryRows(
          queryFn: (q) => q
              .lteOrNull(
                'valor_aluguel',
                FFAppState().filtroBusca.valorAluguelMax,
              )
              .inFilterOrNull(
                'tipo',
                FFAppState().filtroBusca.tipo,
              )
              .lteOrNull(
                'total',
                FFAppState().filtroBusca.valorTotalMax,
              )
              .lteOrNull(
                'qnt_quartos',
                FFAppState().filtroBusca.quartosMax,
              )
              .lteOrNull(
                'qnt_vagas',
                FFAppState().filtroBusca.vagasMax,
              )
              .lteOrNull(
                'qnt_banheiros',
                FFAppState().filtroBusca.banheirosMax,
              )
              .lteOrNull(
                'metros_quadrados',
                FFAppState().filtroBusca.metrosQuadradosMax,
              )
              .eqOrNull(
                'aceita_pet',
                false,
              )
              .eqOrNull(
                'exclusivo',
                false,
              )
              .eqOrNull(
                'status',
                'Disponível',
              )
              .eqOrNull(
                'em_breve',
                false,
              )
              .eqOrNull(
                'cidade_id',
                FFAppState().cidadeSelecionada,
              )
              .order('exclusivo'),
        );
        _model.listarQuitinetes =
            _model.outGeoMaisRelevantes!.toList().cast<QuitinetesComFotoRow>();
        safeSetState(() {});
      }

      _model.favoritosAtualizados = await FavoritosTable().queryRows(
        queryFn: (q) => q,
      );
      _model.favoritos =
          _model.favoritosAtualizados!.toList().cast<FavoritosRow>();
      safeSetState(() {});
    });

    getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0), cached: true)
        .then((loc) => safeSetState(() => currentUserLocationValue = loc));
    _model.txtfEmailCadastroTextController ??= TextEditingController();
    _model.txtfEmailCadastroFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    if (currentUserLocationValue == null) {
      return Container(
        color: FlutterFlowTheme.of(context).primaryBackground,
        child: Center(
          child: SizedBox(
            width: 50.0,
            height: 50.0,
            child: SpinKitDoubleBounce(
              color: FlutterFlowTheme.of(context).primary,
              size: 50.0,
            ),
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        body: FutureBuilder<List<HomeMetricsPorCidadeRow>>(
          future: HomeMetricsPorCidadeTable().querySingleRow(
            queryFn: (q) => q.eqOrNull(
              'cidade_id',
              FFAppState().cidadeSelecionada,
            ),
          ),
          builder: (context, snapshot) {
            // Customize what your widget looks like when it's loading.
            if (!snapshot.hasData) {
              return Center(
                child: SizedBox(
                  width: 50.0,
                  height: 50.0,
                  child: SpinKitDoubleBounce(
                    color: FlutterFlowTheme.of(context).primary,
                    size: 50.0,
                  ),
                ),
              );
            }
            List<HomeMetricsPorCidadeRow>
                stackPrincipalHomeMetricsPorCidadeRowList = snapshot.data!;

            final stackPrincipalHomeMetricsPorCidadeRow =
                stackPrincipalHomeMetricsPorCidadeRowList.isNotEmpty
                    ? stackPrincipalHomeMetricsPorCidadeRowList.first
                    : null;

            return Stack(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                height: MediaQuery.sizeOf(context).height * 1.0,
                                child: Stack(
                                  children: [
                                    Opacity(
                                      opacity: _model.showMap ? 0.0 : 1.0,
                                      child: Container(
                                        width: double.infinity,
                                        height: double.infinity,
                                        decoration: BoxDecoration(),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: MediaQuery.sizeOf(context)
                                                  .height *
                                              1.0,
                                          child: custom_widgets
                                              .CustomClussterredMapLocations(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                1.0,
                                            height: MediaQuery.sizeOf(context)
                                                    .height *
                                                1.0,
                                            startZoom: 12.0,
                                            myLocationEnabled: true,
                                            zoomControlsEnabled: true,
                                            compassEnabled: false,
                                            stopClusteringZoom: 17.0,
                                            clusterDisplayMode: 'averagePrice',
                                            disableMapGestures:
                                                _model.isBottomSheetOpen,
                                            items: _model.listarQuitinetes,
                                            startPosition:
                                                currentUserLocationValue,
                                            onItemClick: (location) async {
                                              _model.clusterSelecionado = [];
                                              safeSetState(() {});
                                              _model.addToClusterSelecionado(
                                                  location!);
                                              safeSetState(() {});
                                              _model.isBottomSheetOpen = true;
                                              safeSetState(() {});
                                              await showModalBottomSheet(
                                                isScrollControlled: true,
                                                backgroundColor:
                                                    Colors.transparent,
                                                barrierColor:
                                                    FlutterFlowTheme.of(context)
                                                        .transparente,
                                                enableDrag: false,
                                                context: context,
                                                builder: (context) {
                                                  return GestureDetector(
                                                    onTap: () {
                                                      FocusScope.of(context)
                                                          .unfocus();
                                                      FocusManager
                                                          .instance.primaryFocus
                                                          ?.unfocus();
                                                    },
                                                    child: Padding(
                                                      padding: MediaQuery
                                                          .viewInsetsOf(
                                                              context),
                                                      child:
                                                          ClusterBottomSheetWidget(
                                                        listaDeQuitinetes: _model
                                                            .clusterSelecionado,
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ).then((value) =>
                                                  safeSetState(() {}));

                                              _model.isBottomSheetOpen = false;
                                              safeSetState(() {});
                                            },
                                            onClusterClick: (locations) async {
                                              _model.clusterSelecionado =
                                                  locations!.toList().cast<
                                                      QuitinetesComFotoRow>();
                                              safeSetState(() {});
                                              _model.isBottomSheetOpen = true;
                                              safeSetState(() {});
                                              await showModalBottomSheet(
                                                isScrollControlled: true,
                                                backgroundColor:
                                                    Colors.transparent,
                                                barrierColor:
                                                    FlutterFlowTheme.of(context)
                                                        .transparente,
                                                enableDrag: false,
                                                context: context,
                                                builder: (context) {
                                                  return GestureDetector(
                                                    onTap: () {
                                                      FocusScope.of(context)
                                                          .unfocus();
                                                      FocusManager
                                                          .instance.primaryFocus
                                                          ?.unfocus();
                                                    },
                                                    child: Padding(
                                                      padding: MediaQuery
                                                          .viewInsetsOf(
                                                              context),
                                                      child:
                                                          ClusterBottomSheetWidget(
                                                        listaDeQuitinetes: _model
                                                            .clusterSelecionado,
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ).then((value) =>
                                                  safeSetState(() {}));

                                              _model.isBottomSheetOpen = false;
                                              safeSetState(() {});
                                            },
                                            mapSingleItem: (QuitinetesComFotoRow
                                                    userPost) =>
                                                MapPinWidget(
                                              post: userPost,
                                            ),
                                            mapClusterItem:
                                                (String displayText) =>
                                                    MapClustterPinWidget(
                                              displayText: displayText,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (_model.showMap)
                                      Align(
                                        alignment:
                                            AlignmentDirectional(0.0, -1.0),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: MediaQuery.sizeOf(context)
                                                  .height *
                                              1.0,
                                          constraints: BoxConstraints(
                                            maxWidth: 1270.0,
                                          ),
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                          ),
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 1.0),
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              height: MediaQuery.sizeOf(context)
                                                      .height *
                                                  0.8,
                                              child: Stack(
                                                alignment: AlignmentDirectional(
                                                    0.0, -1.0),
                                                children: [
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            0.0, -1.0),
                                                    child:
                                                        SingleChildScrollView(
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            decoration:
                                                                BoxDecoration(),
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          32.0,
                                                                          0.0,
                                                                          32.0,
                                                                          0.0),
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      RichText(
                                                                        textScaler:
                                                                            MediaQuery.of(context).textScaler,
                                                                        text:
                                                                            TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: formatNumber(
                                                                                _model.listarQuitinetes.length,
                                                                                formatType: FormatType.custom,
                                                                                format: '00',
                                                                                locale: '',
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                    font: GoogleFonts.poppins(
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).primaryText,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                  ),
                                                                            ),
                                                                            TextSpan(
                                                                              text: _model.listarQuitinetes.length == 1 ? ' imóvel' : ' imóveis',
                                                                              style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                    font: GoogleFonts.poppins(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                  ),
                                                                            )
                                                                          ],
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodySmall
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      RichText(
                                                                        textScaler:
                                                                            MediaQuery.of(context).textScaler,
                                                                        text:
                                                                            TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: stackPrincipalHomeMetricsPorCidadeRow!.nomeCidade!,
                                                                              style: TextStyle(),
                                                                            ),
                                                                            TextSpan(
                                                                              text: ', ',
                                                                              style: TextStyle(),
                                                                            ),
                                                                            TextSpan(
                                                                              text: 'PA',
                                                                              style: TextStyle(),
                                                                            )
                                                                          ],
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodySmall
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  FlutterFlowDropDown<
                                                                      String>(
                                                                    controller: _model
                                                                            .dropDownValueController ??=
                                                                        FormFieldController<
                                                                            String>(
                                                                      _model.dropDownValue ??=
                                                                          '',
                                                                    ),
                                                                    options: List<
                                                                        String>.from([
                                                                      'relevante',
                                                                      'mais_recente',
                                                                      'menor_valor',
                                                                      'maior_valor'
                                                                    ]),
                                                                    optionLabels: [
                                                                      'Relevantes',
                                                                      'Mais recentes',
                                                                      'Menor valor',
                                                                      'Maior valor'
                                                                    ],
                                                                    onChanged:
                                                                        (val) async {
                                                                      safeSetState(() =>
                                                                          _model.dropDownValue =
                                                                              val);
                                                                      FFAppState()
                                                                              .filtroOrdem =
                                                                          _model
                                                                              .dropDownValue!;
                                                                      safeSetState(
                                                                          () {});
                                                                      if (_model
                                                                              .dropDownValue ==
                                                                          'mais_recente') {
                                                                        FFAppState().filtroOrdem =
                                                                            'mais_recente';
                                                                        safeSetState(
                                                                            () {});
                                                                        _model.dropdownMaisRecentes =
                                                                            await QuitinetesComFotoTable().queryRows(
                                                                          queryFn: (q) => q
                                                                              .lteOrNull(
                                                                                'valor_aluguel',
                                                                                FFAppState().filtroBusca.valorAluguelMax,
                                                                              )
                                                                              .inFilterOrNull(
                                                                                'tipo',
                                                                                FFAppState().filtroBusca.tipo,
                                                                              )
                                                                              .lteOrNull(
                                                                                'total',
                                                                                FFAppState().filtroBusca.valorTotalMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'qnt_quartos',
                                                                                FFAppState().filtroBusca.quartosMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'qnt_vagas',
                                                                                FFAppState().filtroBusca.vagasMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'qnt_banheiros',
                                                                                FFAppState().filtroBusca.banheirosMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'metros_quadrados',
                                                                                FFAppState().filtroBusca.metrosQuadradosMax,
                                                                              )
                                                                              .eqOrNull(
                                                                                'aceita_pet',
                                                                                false,
                                                                              )
                                                                              .eqOrNull(
                                                                                'exclusivo',
                                                                                false,
                                                                              )
                                                                              .eqOrNull(
                                                                                'status',
                                                                                '',
                                                                              )
                                                                              .neqOrNull(
                                                                                'status',
                                                                                'Ocupado',
                                                                              )
                                                                              .eqOrNull(
                                                                                'em_breve',
                                                                                false,
                                                                              )
                                                                              .order('data_publicacao'),
                                                                        );
                                                                        _model.listarQuitinetes = _model
                                                                            .dropdownMaisRecentes!
                                                                            .toList()
                                                                            .cast<QuitinetesComFotoRow>();
                                                                        safeSetState(
                                                                            () {});
                                                                      } else if (_model
                                                                              .dropDownValue ==
                                                                          'menor_valor') {
                                                                        FFAppState().filtroOrdem =
                                                                            'menor_valor';
                                                                        safeSetState(
                                                                            () {});
                                                                        _model.dropdownMenorValor =
                                                                            await QuitinetesComFotoTable().queryRows(
                                                                          queryFn: (q) => q
                                                                              .lteOrNull(
                                                                                'valor_aluguel',
                                                                                FFAppState().filtroBusca.valorAluguelMax,
                                                                              )
                                                                              .inFilterOrNull(
                                                                                'tipo',
                                                                                FFAppState().filtroBusca.tipo,
                                                                              )
                                                                              .lteOrNull(
                                                                                'total',
                                                                                FFAppState().filtroBusca.valorTotalMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'qnt_quartos',
                                                                                FFAppState().filtroBusca.quartosMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'qnt_vagas',
                                                                                FFAppState().filtroBusca.vagasMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'qnt_banheiros',
                                                                                FFAppState().filtroBusca.banheirosMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'metros_quadrados',
                                                                                FFAppState().filtroBusca.metrosQuadradosMax,
                                                                              )
                                                                              .eqOrNull(
                                                                                'aceita_pet',
                                                                                false,
                                                                              )
                                                                              .eqOrNull(
                                                                                'exclusivo',
                                                                                false,
                                                                              )
                                                                              .eqOrNull(
                                                                                'status',
                                                                                '',
                                                                              )
                                                                              .neqOrNull(
                                                                                'status',
                                                                                'Ocupado',
                                                                              )
                                                                              .eqOrNull(
                                                                                'em_breve',
                                                                                false,
                                                                              )
                                                                              .order('total', ascending: true),
                                                                        );
                                                                        _model.listarQuitinetes = _model
                                                                            .dropdownMenorValor!
                                                                            .toList()
                                                                            .cast<QuitinetesComFotoRow>();
                                                                        safeSetState(
                                                                            () {});
                                                                      } else if (_model
                                                                              .dropDownValue ==
                                                                          'maior_valor') {
                                                                        FFAppState().filtroOrdem =
                                                                            'maior_valor';
                                                                        safeSetState(
                                                                            () {});
                                                                        _model.dropdownMaiorValor =
                                                                            await QuitinetesComFotoTable().queryRows(
                                                                          queryFn: (q) => q
                                                                              .lteOrNull(
                                                                                'valor_aluguel',
                                                                                FFAppState().filtroBusca.valorAluguelMax,
                                                                              )
                                                                              .inFilterOrNull(
                                                                                'tipo',
                                                                                FFAppState().filtroBusca.tipo,
                                                                              )
                                                                              .lteOrNull(
                                                                                'total',
                                                                                FFAppState().filtroBusca.valorTotalMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'qnt_quartos',
                                                                                FFAppState().filtroBusca.quartosMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'qnt_vagas',
                                                                                FFAppState().filtroBusca.vagasMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'qnt_banheiros',
                                                                                FFAppState().filtroBusca.banheirosMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'metros_quadrados',
                                                                                FFAppState().filtroBusca.metrosQuadradosMax,
                                                                              )
                                                                              .eqOrNull(
                                                                                'aceita_pet',
                                                                                false,
                                                                              )
                                                                              .eqOrNull(
                                                                                'exclusivo',
                                                                                false,
                                                                              )
                                                                              .eqOrNull(
                                                                                'status',
                                                                                '',
                                                                              )
                                                                              .neqOrNull(
                                                                                'status',
                                                                                'Ocupado',
                                                                              )
                                                                              .eqOrNull(
                                                                                'em_breve',
                                                                                false,
                                                                              )
                                                                              .order('total'),
                                                                        );
                                                                        _model.listarQuitinetes = _model
                                                                            .dropdownMaiorValor!
                                                                            .toList()
                                                                            .cast<QuitinetesComFotoRow>();
                                                                        safeSetState(
                                                                            () {});
                                                                      } else {
                                                                        FFAppState().filtroOrdem =
                                                                            'relevante';
                                                                        safeSetState(
                                                                            () {});
                                                                        _model.dropdownMaisRelevantes =
                                                                            await QuitinetesComFotoTable().queryRows(
                                                                          queryFn: (q) => q
                                                                              .lteOrNull(
                                                                                'valor_aluguel',
                                                                                FFAppState().filtroBusca.valorAluguelMax,
                                                                              )
                                                                              .inFilterOrNull(
                                                                                'tipo',
                                                                                FFAppState().filtroBusca.tipo,
                                                                              )
                                                                              .lteOrNull(
                                                                                'total',
                                                                                FFAppState().filtroBusca.valorTotalMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'qnt_quartos',
                                                                                FFAppState().filtroBusca.quartosMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'qnt_vagas',
                                                                                FFAppState().filtroBusca.vagasMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'qnt_banheiros',
                                                                                FFAppState().filtroBusca.banheirosMax,
                                                                              )
                                                                              .lteOrNull(
                                                                                'metros_quadrados',
                                                                                FFAppState().filtroBusca.metrosQuadradosMax,
                                                                              )
                                                                              .eqOrNull(
                                                                                'aceita_pet',
                                                                                false,
                                                                              )
                                                                              .eqOrNull(
                                                                                'exclusivo',
                                                                                false,
                                                                              )
                                                                              .eqOrNull(
                                                                                'status',
                                                                                '',
                                                                              )
                                                                              .neqOrNull(
                                                                                'status',
                                                                                'Ocupado',
                                                                              )
                                                                              .eqOrNull(
                                                                                'em_breve',
                                                                                false,
                                                                              )
                                                                              .order('exclusivo')
                                                                              .order('total', ascending: true)
                                                                              .order('anuncio_novo', ascending: true),
                                                                        );
                                                                        _model.listarQuitinetes = _model
                                                                            .dropdownMaisRelevantes!
                                                                            .toList()
                                                                            .cast<QuitinetesComFotoRow>();
                                                                        safeSetState(
                                                                            () {});
                                                                      }

                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                    width: MediaQuery.sizeOf(context)
                                                                            .width *
                                                                        0.35,
                                                                    height:
                                                                        32.0,
                                                                    menuOffset:
                                                                        Offset(
                                                                            0,
                                                                            -4.0),
                                                                    textStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.poppins(
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodySmall
                                                                              .fontStyle,
                                                                          lineHeight:
                                                                              1.0,
                                                                        ),
                                                                    hintText:
                                                                        'Ordenar',
                                                                    icon: Icon(
                                                                      Icons
                                                                          .keyboard_arrow_down_rounded,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                      size:
                                                                          24.0,
                                                                    ),
                                                                    elevation:
                                                                        0.0,
                                                                    borderColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .lineColor,
                                                                    borderWidth:
                                                                        2.0,
                                                                    borderRadius:
                                                                        24.0,
                                                                    margin: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            12.0,
                                                                            0.0,
                                                                            12.0,
                                                                            0.0),
                                                                    hidesUnderline:
                                                                        true,
                                                                    isOverButton:
                                                                        false,
                                                                    isSearchable:
                                                                        false,
                                                                    isMultiSelect:
                                                                        false,
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        24.0,
                                                                        0.0,
                                                                        24.0,
                                                                        0.0),
                                                            child: Builder(
                                                              builder:
                                                                  (context) {
                                                                final listarTodosQuitinete =
                                                                    _model
                                                                        .listarQuitinetes
                                                                        .toList();

                                                                return ListView
                                                                    .separated(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .fromLTRB(
                                                                    0,
                                                                    8.0,
                                                                    0,
                                                                    100.0,
                                                                  ),
                                                                  primary:
                                                                      false,
                                                                  shrinkWrap:
                                                                      true,
                                                                  scrollDirection:
                                                                      Axis.vertical,
                                                                  itemCount:
                                                                      listarTodosQuitinete
                                                                          .length,
                                                                  separatorBuilder: (_,
                                                                          __) =>
                                                                      SizedBox(
                                                                          height:
                                                                              24.0),
                                                                  itemBuilder:
                                                                      (context,
                                                                          listarTodosQuitineteIndex) {
                                                                    final listarTodosQuitineteItem =
                                                                        listarTodosQuitinete[
                                                                            listarTodosQuitineteIndex];
                                                                    return Container(
                                                                      width:
                                                                          100.0,
                                                                      height:
                                                                          350.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                        borderRadius:
                                                                            BorderRadius.circular(24.0),
                                                                        border:
                                                                            Border.all(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).lineColor,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children: [
                                                                          Stack(
                                                                            children: [
                                                                              ClipRRect(
                                                                                borderRadius: BorderRadius.only(
                                                                                  bottomLeft: Radius.circular(0.0),
                                                                                  bottomRight: Radius.circular(0.0),
                                                                                  topLeft: Radius.circular(24.0),
                                                                                  topRight: Radius.circular(24.0),
                                                                                ),
                                                                                child: CachedNetworkImage(
                                                                                  fadeInDuration: Duration(milliseconds: 500),
                                                                                  fadeOutDuration: Duration(milliseconds: 500),
                                                                                  imageUrl: listarTodosQuitineteItem.primeiraFoto!,
                                                                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                                                                  height: 200.0,
                                                                                  fit: BoxFit.cover,
                                                                                ),
                                                                              ),
                                                                              Padding(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 8.0, 8.0),
                                                                                child: Row(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                                                  children: [
                                                                                    Wrap(
                                                                                      spacing: 10.0,
                                                                                      runSpacing: 0.0,
                                                                                      alignment: WrapAlignment.start,
                                                                                      crossAxisAlignment: WrapCrossAlignment.start,
                                                                                      direction: Axis.horizontal,
                                                                                      runAlignment: WrapAlignment.start,
                                                                                      verticalDirection: VerticalDirection.down,
                                                                                      clipBehavior: Clip.none,
                                                                                      children: [
                                                                                        if (listarTodosQuitineteItem.emBreve ?? true)
                                                                                          Container(
                                                                                            height: 24.0,
                                                                                            decoration: BoxDecoration(
                                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                                              borderRadius: BorderRadius.circular(24.0),
                                                                                            ),
                                                                                            child: Padding(
                                                                                              padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
                                                                                              child: Row(
                                                                                                mainAxisSize: MainAxisSize.min,
                                                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                                                children: [
                                                                                                  Icon(
                                                                                                    FFIcons.khourglassLine,
                                                                                                    color: FlutterFlowTheme.of(context).primaryBackground,
                                                                                                    size: 12.0,
                                                                                                  ),
                                                                                                  Align(
                                                                                                    alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                    child: Text(
                                                                                                      'Em breve',
                                                                                                      style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                            font: GoogleFonts.poppins(
                                                                                                              fontWeight: FontWeight.w600,
                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                            ),
                                                                                                            color: FlutterFlowTheme.of(context).primaryBackground,
                                                                                                            letterSpacing: 0.0,
                                                                                                            fontWeight: FontWeight.w600,
                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                            lineHeight: 1.0,
                                                                                                          ),
                                                                                                    ),
                                                                                                  ),
                                                                                                ].divide(SizedBox(width: 4.0)),
                                                                                              ),
                                                                                            ),
                                                                                          ),
                                                                                        if (listarTodosQuitineteItem.anuncioNovo ?? true)
                                                                                          Container(
                                                                                            height: 24.0,
                                                                                            decoration: BoxDecoration(
                                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                                              borderRadius: BorderRadius.circular(24.0),
                                                                                            ),
                                                                                            child: Padding(
                                                                                              padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
                                                                                              child: Row(
                                                                                                mainAxisSize: MainAxisSize.min,
                                                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                                                children: [
                                                                                                  Icon(
                                                                                                    FFIcons.kstarLine,
                                                                                                    color: FlutterFlowTheme.of(context).warning,
                                                                                                    size: 12.0,
                                                                                                  ),
                                                                                                  Align(
                                                                                                    alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                    child: Text(
                                                                                                      'Novo',
                                                                                                      style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                            font: GoogleFonts.poppins(
                                                                                                              fontWeight: FontWeight.w600,
                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                            ),
                                                                                                            color: FlutterFlowTheme.of(context).warning,
                                                                                                            letterSpacing: 0.0,
                                                                                                            fontWeight: FontWeight.w600,
                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                            lineHeight: 1.0,
                                                                                                          ),
                                                                                                    ),
                                                                                                  ),
                                                                                                ].divide(SizedBox(width: 4.0)),
                                                                                              ),
                                                                                            ),
                                                                                          ),
                                                                                        if (listarTodosQuitineteItem.baixouPreco ?? true)
                                                                                          Container(
                                                                                            height: 24.0,
                                                                                            decoration: BoxDecoration(
                                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                                              borderRadius: BorderRadius.circular(24.0),
                                                                                            ),
                                                                                            child: Padding(
                                                                                              padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
                                                                                              child: Row(
                                                                                                mainAxisSize: MainAxisSize.min,
                                                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                                                children: [
                                                                                                  Icon(
                                                                                                    FFIcons.kpriceTag3Line,
                                                                                                    color: FlutterFlowTheme.of(context).success,
                                                                                                    size: 12.0,
                                                                                                  ),
                                                                                                  Align(
                                                                                                    alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                    child: Text(
                                                                                                      'Oferta',
                                                                                                      style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                            font: GoogleFonts.poppins(
                                                                                                              fontWeight: FontWeight.w600,
                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                            ),
                                                                                                            color: FlutterFlowTheme.of(context).success,
                                                                                                            letterSpacing: 0.0,
                                                                                                            fontWeight: FontWeight.w600,
                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                            lineHeight: 1.0,
                                                                                                          ),
                                                                                                    ),
                                                                                                  ),
                                                                                                ].divide(SizedBox(width: 4.0)),
                                                                                              ),
                                                                                            ),
                                                                                          ),
                                                                                      ],
                                                                                    ),
                                                                                    Stack(
                                                                                      alignment: AlignmentDirectional(0.0, 0.0),
                                                                                      children: [
                                                                                        if (functions.isFavoritoLista(listarTodosQuitineteItem.quitineteId!, _model.favoritos.toList()))
                                                                                          FlutterFlowIconButton(
                                                                                            borderRadius: 90.0,
                                                                                            buttonSize: 40.0,
                                                                                            hoverColor: Color(0xAA27272A),
                                                                                            hoverIconColor: FlutterFlowTheme.of(context).red600,
                                                                                            icon: Icon(
                                                                                              FFIcons.kheartFill,
                                                                                              color: FlutterFlowTheme.of(context).primary,
                                                                                              size: 24.0,
                                                                                            ),
                                                                                            onPressed: () async {
                                                                                              await FavoritosTable().delete(
                                                                                                matchingRows: (rows) => rows
                                                                                                    .eqOrNull(
                                                                                                      'quitinete_id',
                                                                                                      listarTodosQuitineteItem.quitineteId,
                                                                                                    )
                                                                                                    .eqOrNull(
                                                                                                      'user_id',
                                                                                                      currentUserUid,
                                                                                                    ),
                                                                                              );
                                                                                              _model.desfavoritarNovos = await FavoritosTable().queryRows(
                                                                                                queryFn: (q) => q.eqOrNull(
                                                                                                  'user_id',
                                                                                                  currentUserUid,
                                                                                                ),
                                                                                              );
                                                                                              _model.favoritos = _model.desfavoritarNovos!.toList().cast<FavoritosRow>();
                                                                                              safeSetState(() {});

                                                                                              safeSetState(() {});
                                                                                            },
                                                                                          ),
                                                                                        if (!functions.isFavoritoLista(listarTodosQuitineteItem.quitineteId!, _model.favoritos.toList()))
                                                                                          FlutterFlowIconButton(
                                                                                            borderRadius: 90.0,
                                                                                            buttonSize: 40.0,
                                                                                            hoverColor: Color(0xAA27272A),
                                                                                            hoverIconColor: FlutterFlowTheme.of(context).primaryBackground,
                                                                                            icon: Icon(
                                                                                              FFIcons.kheartLine,
                                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                              size: 24.0,
                                                                                            ),
                                                                                            onPressed: () async {
                                                                                              await FavoritosTable().insert({
                                                                                                'user_id': currentUserUid,
                                                                                                'quitinete_id': listarTodosQuitineteItem.quitineteId,
                                                                                              });
                                                                                              _model.favoritarNovos = await FavoritosTable().queryRows(
                                                                                                queryFn: (q) => q.eqOrNull(
                                                                                                  'user_id',
                                                                                                  currentUserUid,
                                                                                                ),
                                                                                              );
                                                                                              _model.favoritos = _model.favoritarNovos!.toList().cast<FavoritosRow>();
                                                                                              safeSetState(() {});

                                                                                              safeSetState(() {});
                                                                                            },
                                                                                          ),
                                                                                      ],
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                16.0,
                                                                                8.0,
                                                                                16.0,
                                                                                0.0),
                                                                            child:
                                                                                Column(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: [
                                                                                Column(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                                  children: [
                                                                                    Row(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                      children: [
                                                                                        Text(
                                                                                          valueOrDefault<String>(
                                                                                            listarTodosQuitineteItem.tipo,
                                                                                            'Quitinete',
                                                                                          ),
                                                                                          style: FlutterFlowTheme.of(context).titleLarge.override(
                                                                                                fontFamily: 'Host Grotesk',
                                                                                                letterSpacing: 0.0,
                                                                                              ),
                                                                                        ),
                                                                                        if (listarTodosQuitineteItem.exclusivo ?? true)
                                                                                          Row(
                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                            crossAxisAlignment: CrossAxisAlignment.end,
                                                                                            children: [
                                                                                              Icon(
                                                                                                FFIcons.ksparklingFill,
                                                                                                color: FlutterFlowTheme.of(context).accent4,
                                                                                                size: 16.0,
                                                                                              ),
                                                                                              Text(
                                                                                                'Exclusivo',
                                                                                                style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FontWeight.w600,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                      ),
                                                                                                      color: FlutterFlowTheme.of(context).accent4,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                      lineHeight: 1.0,
                                                                                                    ),
                                                                                              ),
                                                                                            ].divide(SizedBox(width: 4.0)),
                                                                                          ),
                                                                                      ].divide(SizedBox(width: 8.0)),
                                                                                    ),
                                                                                    Text(
                                                                                      '${listarTodosQuitineteItem.endereco}, ${listarTodosQuitineteItem.bairro}, ${listarTodosQuitineteItem.cidade}',
                                                                                      style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                            font: GoogleFonts.poppins(
                                                                                              fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                              fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                            ),
                                                                                            letterSpacing: 0.0,
                                                                                            fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                            lineHeight: 1.0,
                                                                                          ),
                                                                                    ),
                                                                                  ].divide(SizedBox(height: 4.0)),
                                                                                ),
                                                                                Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
                                                                                  child: Row(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                                                    children: [
                                                                                      Container(
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Row(
                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                          crossAxisAlignment: CrossAxisAlignment.center,
                                                                                          children: [
                                                                                            Icon(
                                                                                              FFIcons.kruler2Line,
                                                                                              color: FlutterFlowTheme.of(context).secondaryText,
                                                                                              size: 16.0,
                                                                                            ),
                                                                                            Text(
                                                                                              formatNumber(
                                                                                                listarTodosQuitineteItem.metrosQuadrados!,
                                                                                                formatType: FormatType.custom,
                                                                                                format: '#,##0.## m²',
                                                                                                locale: 'pt_BR',
                                                                                              ),
                                                                                              style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                    font: GoogleFonts.poppins(
                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                    ),
                                                                                                    fontSize: 12.0,
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                  ),
                                                                                            ),
                                                                                          ].divide(SizedBox(width: 4.0)),
                                                                                        ),
                                                                                      ),
                                                                                      Container(
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Row(
                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                          crossAxisAlignment: CrossAxisAlignment.center,
                                                                                          children: [
                                                                                            Icon(
                                                                                              FFIcons.khotelBedLine,
                                                                                              color: FlutterFlowTheme.of(context).secondaryText,
                                                                                              size: 16.0,
                                                                                            ),
                                                                                            Text(
                                                                                              '${formatNumber(
                                                                                                listarTodosQuitineteItem.qntQuartos,
                                                                                                formatType: FormatType.custom,
                                                                                                format: '00',
                                                                                                locale: '',
                                                                                              )}${listarTodosQuitineteItem.qntQuartos == 1 ? ' quarto' : ' quartos'}',
                                                                                              style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                    font: GoogleFonts.poppins(
                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                    ),
                                                                                                    fontSize: 12.0,
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                  ),
                                                                                            ),
                                                                                          ].divide(SizedBox(width: 4.0)),
                                                                                        ),
                                                                                      ),
                                                                                    ].divide(SizedBox(width: 8.0)),
                                                                                  ),
                                                                                ),
                                                                                Divider(
                                                                                  height: 1.0,
                                                                                  thickness: 1.0,
                                                                                  color: FlutterFlowTheme.of(context).lineColor,
                                                                                ),
                                                                                Row(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                                                  children: [
                                                                                    Column(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                                      children: [
                                                                                        if (listarTodosQuitineteItem.baixouPreco ?? true)
                                                                                          Text(
                                                                                            formatNumber(
                                                                                              listarTodosQuitineteItem.totalAnterior!,
                                                                                              formatType: FormatType.decimal,
                                                                                              decimalType: DecimalType.commaDecimal,
                                                                                              currency: 'R\$',
                                                                                            ),
                                                                                            style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                  font: GoogleFonts.poppins(
                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                  ),
                                                                                                  letterSpacing: 0.0,
                                                                                                  fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                  decoration: TextDecoration.lineThrough,
                                                                                                ),
                                                                                          ),
                                                                                        RichText(
                                                                                          textScaler: MediaQuery.of(context).textScaler,
                                                                                          text: TextSpan(
                                                                                            children: [
                                                                                              TextSpan(
                                                                                                text: formatNumber(
                                                                                                  listarTodosQuitineteItem.total!,
                                                                                                  formatType: FormatType.decimal,
                                                                                                  decimalType: DecimalType.commaDecimal,
                                                                                                  currency: 'R\$',
                                                                                                ),
                                                                                                style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FontWeight.w600,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                                      ),
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                              TextSpan(
                                                                                                text: '/mês',
                                                                                                style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FontWeight.w600,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                      ),
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                    ),
                                                                                              )
                                                                                            ],
                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                  font: GoogleFonts.poppins(
                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                                  letterSpacing: 0.0,
                                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                    Row(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                                                      children: [
                                                                                        Icon(
                                                                                          FFIcons.kstarFill,
                                                                                          color: FlutterFlowTheme.of(context).warning,
                                                                                          size: 12.0,
                                                                                        ),
                                                                                        Text(
                                                                                          '4.9',
                                                                                          style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                font: GoogleFonts.poppins(
                                                                                                  fontWeight: FontWeight.w600,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                                ),
                                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                                fontSize: 12.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.w600,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                        Text(
                                                                                          '(15 comentários)',
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.poppins(
                                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                fontSize: 11.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ].divide(SizedBox(width: 2.0)),
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ].divide(SizedBox(height: 8.0)),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    );
                                                                  },
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    Align(
                                      alignment: AlignmentDirectional(0.0, 1.0),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 60.0),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            _model.showMap = !_model.showMap;
                                            safeSetState(() {});
                                            _model.isBottomSheetOpen =
                                                !_model.isBottomSheetOpen;
                                            safeSetState(() {});
                                          },
                                          child: Container(
                                            height: 40.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              boxShadow: [
                                                BoxShadow(
                                                  blurRadius: 4.0,
                                                  color: Color(0x33000000),
                                                  offset: Offset(
                                                    0.0,
                                                    2.0,
                                                  ),
                                                )
                                              ],
                                              borderRadius:
                                                  BorderRadius.circular(24.0),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    _model.showMap
                                                        ? 'Ver mapa'
                                                        : 'Ver lista',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryBackground,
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
                                                  Builder(
                                                    builder: (context) {
                                                      if (_model.showMap) {
                                                        return Icon(
                                                          FFIcons
                                                              .ktreasureMapLine,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          size: 18.0,
                                                        );
                                                      } else {
                                                        return Icon(
                                                          FFIcons
                                                              .klistUnordered,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          size: 18.0,
                                                        );
                                                      }
                                                    },
                                                  ),
                                                ].divide(SizedBox(width: 6.0)),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 8.0, 8.0, 0.0),
                                      child: Container(
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                0.16,
                                        child: Stack(
                                          children: [
                                            if (_model.showMap)
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    0.0, -1.0),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height:
                                                      MediaQuery.sizeOf(context)
                                                              .height *
                                                          0.145,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                    image: DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image: Image.network(
                                                        'https://images.unsplash.com/photo-1583847268964-b28dc8f51f92?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwzfHxob21lfGVufDB8fHx8MTc0NzQyMjQ2M3ww&ixlib=rb-4.1.0&q=80&w=1080',
                                                      ).image,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            24.0),
                                                  ),
                                                ),
                                              ),
                                            Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              height: MediaQuery.sizeOf(context)
                                                      .height *
                                                  0.15,
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    !_model.showMap
                                                        ? FlutterFlowTheme.of(
                                                                context)
                                                            .transparente
                                                        : Color(0xD5F4F5F6),
                                                    !_model.showMap
                                                        ? FlutterFlowTheme.of(
                                                                context)
                                                            .transparente
                                                        : FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground
                                                  ],
                                                  stops: [0.5, 1.0],
                                                  begin: AlignmentDirectional(
                                                      0.0, -1.0),
                                                  end: AlignmentDirectional(
                                                      0, 1.0),
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        24.0, 32.0, 24.0, 0.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Flexible(
                                                      flex: 5,
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                    8.0),
                                                        child: Container(
                                                          width:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .width *
                                                                  1.0,
                                                          height: 48.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        90.0),
                                                          ),
                                                          child: Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child: Form(
                                                              key: _model
                                                                  .formKey,
                                                              autovalidateMode:
                                                                  AutovalidateMode
                                                                      .disabled,
                                                              child: Stack(
                                                                children: [
                                                                  TextFormField(
                                                                    controller:
                                                                        _model
                                                                            .txtfEmailCadastroTextController,
                                                                    focusNode:
                                                                        _model
                                                                            .txtfEmailCadastroFocusNode,
                                                                    autofocus:
                                                                        false,
                                                                    autofillHints: [
                                                                      AutofillHints
                                                                          .email
                                                                    ],
                                                                    textInputAction:
                                                                        TextInputAction
                                                                            .next,
                                                                    obscureText:
                                                                        false,
                                                                    decoration:
                                                                        InputDecoration(
                                                                      isDense:
                                                                          false,
                                                                      labelStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.poppins(
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primaryText,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                      alignLabelWithHint:
                                                                          false,
                                                                      hintText:
                                                                          'Buscar por bairro...',
                                                                      hintStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.poppins(
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryText,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                      errorStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.poppins(
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            fontSize:
                                                                                10.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                      enabledBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).lineColor,
                                                                          width:
                                                                              2.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(90.0),
                                                                      ),
                                                                      focusedBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                          width:
                                                                              2.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(90.0),
                                                                      ),
                                                                      errorBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).error,
                                                                          width:
                                                                              2.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(90.0),
                                                                      ),
                                                                      focusedErrorBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).error,
                                                                          width:
                                                                              2.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(90.0),
                                                                      ),
                                                                      contentPadding: EdgeInsetsDirectional.fromSTEB(
                                                                          20.0,
                                                                          0.0,
                                                                          20.0,
                                                                          0.0),
                                                                      hoverColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .secondaryBackground,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.poppins(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                    maxLength:
                                                                        100,
                                                                    maxLengthEnforcement:
                                                                        MaxLengthEnforcement
                                                                            .enforced,
                                                                    buildCounter: (context,
                                                                            {required currentLength,
                                                                            required isFocused,
                                                                            maxLength}) =>
                                                                        null,
                                                                    keyboardType:
                                                                        TextInputType
                                                                            .emailAddress,
                                                                    cursorColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primaryText,
                                                                    validator: _model
                                                                        .txtfEmailCadastroTextControllerValidator
                                                                        .asValidator(
                                                                            context),
                                                                  ),
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            1.0,
                                                                            -1.0),
                                                                    child:
                                                                        Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          6.0,
                                                                          6.0,
                                                                          6.0,
                                                                          6.0),
                                                                      child:
                                                                          FlutterFlowIconButton(
                                                                        borderRadius:
                                                                            90.0,
                                                                        buttonSize:
                                                                            36.0,
                                                                        fillColor:
                                                                            FlutterFlowTheme.of(context).primary,
                                                                        hoverColor:
                                                                            FlutterFlowTheme.of(context).red900,
                                                                        hoverIconColor:
                                                                            FlutterFlowTheme.of(context).secondaryBackground,
                                                                        icon:
                                                                            Icon(
                                                                          FFIcons
                                                                              .ksearchLine,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          size:
                                                                              14.0,
                                                                        ),
                                                                        onPressed:
                                                                            () {
                                                                          print(
                                                                              'ibtn_EnviarEmail pressed ...');
                                                                        },
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    SingleChildScrollView(
                                                      scrollDirection:
                                                          Axis.horizontal,
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          InkWell(
                                                            splashColor: Colors
                                                                .transparent,
                                                            focusColor: Colors
                                                                .transparent,
                                                            hoverColor: Colors
                                                                .transparent,
                                                            highlightColor:
                                                                Colors
                                                                    .transparent,
                                                            onTap: () async {
                                                              if (_model
                                                                  .showMap) {
                                                                await showModalBottomSheet(
                                                                  isScrollControlled:
                                                                      true,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  isDismissible:
                                                                      false,
                                                                  useSafeArea:
                                                                      true,
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (context) {
                                                                    return GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        FocusScope.of(context)
                                                                            .unfocus();
                                                                        FocusManager
                                                                            .instance
                                                                            .primaryFocus
                                                                            ?.unfocus();
                                                                      },
                                                                      child:
                                                                          Padding(
                                                                        padding:
                                                                            MediaQuery.viewInsetsOf(context),
                                                                        child:
                                                                            ComponeteFiltroWidget(
                                                                          atualizarBuscar:
                                                                              (valorFiltro) async {
                                                                            _model.listarQuitinetes =
                                                                                valorFiltro.toList().cast<QuitinetesComFotoRow>();
                                                                            safeSetState(() {});
                                                                          },
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ).then((value) =>
                                                                    safeSetState(
                                                                        () {}));
                                                              } else {
                                                                _model.isBottomSheetOpen =
                                                                    true;
                                                                safeSetState(
                                                                    () {});
                                                                await showModalBottomSheet(
                                                                  isScrollControlled:
                                                                      true,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  isDismissible:
                                                                      false,
                                                                  useSafeArea:
                                                                      true,
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (context) {
                                                                    return GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        FocusScope.of(context)
                                                                            .unfocus();
                                                                        FocusManager
                                                                            .instance
                                                                            .primaryFocus
                                                                            ?.unfocus();
                                                                      },
                                                                      child:
                                                                          Padding(
                                                                        padding:
                                                                            MediaQuery.viewInsetsOf(context),
                                                                        child:
                                                                            ComponeteFiltroWidget(
                                                                          atualizarBuscar:
                                                                              (valorFiltro) async {
                                                                            _model.listarQuitinetes =
                                                                                valorFiltro.toList().cast<QuitinetesComFotoRow>();
                                                                            safeSetState(() {});
                                                                          },
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ).then((value) =>
                                                                    safeSetState(
                                                                        () {}));

                                                                _model.isBottomSheetOpen =
                                                                    false;
                                                                safeSetState(
                                                                    () {});
                                                              }
                                                            },
                                                            child: Container(
                                                              height: 32.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            24.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        12.0,
                                                                        0.0,
                                                                        12.0,
                                                                        0.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      child:
                                                                          Text(
                                                                        'Filtrar',
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .override(
                                                                              font: GoogleFonts.poppins(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).primaryBackground,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                              lineHeight: 1.0,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    Icon(
                                                                      FFIcons
                                                                          .kequalizer2Fill,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryBackground,
                                                                      size:
                                                                          12.0,
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          4.0)),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ].addToEnd(SizedBox(height: 32.0)),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: wrapWithModel(
                    model: _model.barraNavegacaoModel,
                    updateCallback: () => safeSetState(() {}),
                    child: BarraNavegacaoWidget(
                      nomePagina: 'BuscaSemLogin',
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

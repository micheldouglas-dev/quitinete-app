import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'widget_ordenar_model.dart';
export 'widget_ordenar_model.dart';

class WidgetOrdenarWidget extends StatefulWidget {
  const WidgetOrdenarWidget({
    super.key,
    required this.atualizarOrdem,
  });

  final Future Function(List<QuitinetesComFotoRow> valorOrdem)? atualizarOrdem;

  @override
  State<WidgetOrdenarWidget> createState() => _WidgetOrdenarWidgetState();
}

class _WidgetOrdenarWidgetState extends State<WidgetOrdenarWidget> {
  late WidgetOrdenarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WidgetOrdenarModel());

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
          topLeft: Radius.circular(32.0),
          topRight: Radius.circular(32.0),
        ),
      ),
      child: Container(
        width: double.infinity,
        height: 420.0,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(0.0),
            bottomRight: Radius.circular(0.0),
            topLeft: Radius.circular(32.0),
            topRight: Radius.circular(32.0),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
              child: Text(
                'Ordenar por',
                textAlign: TextAlign.start,
                style: FlutterFlowTheme.of(context).titleLarge.override(
                      fontFamily: 'Host Grotesk',
                      letterSpacing: 0.0,
                    ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
              child: FlutterFlowChoiceChips(
                options: [
                  ChipData('Mais relevantes', FFIcons.kswap3Line),
                  ChipData('Mais recentes', FFIcons.ksparklingLine),
                  ChipData('Menor valor', FFIcons.karrowDownLine),
                  ChipData('Maior valor', FFIcons.karrowUpLine)
                ],
                onChanged: (val) => safeSetState(
                    () => _model.choiceChipsTiposValue = val?.firstOrNull),
                selectedChipStyle: ChipStyle(
                  backgroundColor:
                      FlutterFlowTheme.of(context).primaryBackground,
                  textStyle: FlutterFlowTheme.of(context).labelLarge.override(
                        font: GoogleFonts.poppins(
                          fontWeight: FlutterFlowTheme.of(context)
                              .labelLarge
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primary,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).labelLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelLarge.fontStyle,
                      ),
                  iconColor: FlutterFlowTheme.of(context).primary,
                  iconSize: 22.0,
                  labelPadding: EdgeInsets.all(18.0),
                  elevation: 0.0,
                  borderColor: FlutterFlowTheme.of(context).primaryBackground,
                  borderRadius: BorderRadius.circular(24.0),
                ),
                unselectedChipStyle: ChipStyle(
                  backgroundColor:
                      FlutterFlowTheme.of(context).primaryBackground,
                  textStyle: FlutterFlowTheme.of(context).labelLarge.override(
                        font: GoogleFonts.poppins(
                          fontWeight: FlutterFlowTheme.of(context)
                              .labelLarge
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primaryText,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).labelLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelLarge.fontStyle,
                      ),
                  iconColor: FlutterFlowTheme.of(context).primaryText,
                  iconSize: 22.0,
                  labelPadding: EdgeInsets.all(18.0),
                  elevation: 0.0,
                  borderColor: FlutterFlowTheme.of(context).primaryBackground,
                  borderRadius: BorderRadius.circular(24.0),
                ),
                chipSpacing: 0.0,
                multiselect: false,
                initialized: _model.choiceChipsTiposValue != null,
                alignment: WrapAlignment.start,
                controller: _model.choiceChipsTiposValueController ??=
                    FormFieldController<List<String>>(
                  [FFAppState().filtroOrdem],
                ),
                wrapped: true,
              ),
            ),
            Divider(
              height: 2.0,
              thickness: 2.0,
              color: FlutterFlowTheme.of(context).secondaryBackground,
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
              child: Flex(
                direction: Axis.horizontal,
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FFButtonWidget(
                    onPressed: () async {
                      Navigator.pop(context);
                    },
                    text: 'Cancelar',
                    options: FFButtonOptions(
                      height: 50.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(30.0, 0.0, 30.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).tertiary,
                      textStyle:
                          FlutterFlowTheme.of(context).bodyLarge.override(
                                font: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyLarge
                                      .fontStyle,
                                ),
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .fontStyle,
                              ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(24.0),
                    ),
                  ),
                  FFButtonWidget(
                    onPressed: () async {
                      FFAppState().filtroOrdem = _model.choiceChipsTiposValue!;
                      safeSetState(() {});
                      if (_model.choiceChipsTiposValue == 'Mais recentes') {
                        FFAppState().filtroOrdem = 'Mais recentes';
                        safeSetState(() {});
                        _model.outGeoMaisRecentes =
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
                              .neqOrNull(
                                'status',
                                'Ocupado',
                              )
                              .order('data_publicacao'),
                        );
                        await widget.atualizarOrdem?.call(
                          _model.outGeoMaisRecentes!,
                        );
                      } else if (_model.choiceChipsTiposValue ==
                          'Menor valor') {
                        FFAppState().filtroOrdem = 'Menor valor';
                        safeSetState(() {});
                        _model.outGeoMenorValor =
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
                              .neqOrNull(
                                'status',
                                'Ocupado',
                              )
                              .order('total', ascending: true),
                        );
                        await widget.atualizarOrdem?.call(
                          _model.outGeoMenorValor!,
                        );
                      } else if (_model.choiceChipsTiposValue ==
                          'Maior valor') {
                        FFAppState().filtroOrdem = 'Maior valor';
                        safeSetState(() {});
                        _model.outGeoMaiorValor =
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
                              .neqOrNull(
                                'status',
                                'Ocupado',
                              )
                              .order('total'),
                        );
                        await widget.atualizarOrdem?.call(
                          _model.outGeoMaiorValor!,
                        );
                      } else {
                        FFAppState().filtroOrdem = 'Mais relevantes';
                        safeSetState(() {});
                        _model.outGeoMaisRelevantes =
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
                              .neqOrNull(
                                'status',
                                'Ocupado',
                              )
                              .order('exclusivo')
                              .order('total', ascending: true)
                              .order('anuncio_novo', ascending: true),
                        );
                        await widget.atualizarOrdem?.call(
                          _model.outGeoMaisRelevantes!,
                        );
                      }

                      Navigator.pop(context);

                      safeSetState(() {});
                    },
                    text: 'Confirmar',
                    options: FFButtonOptions(
                      height: 50.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(30.0, 0.0, 30.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).primary,
                      textStyle: FlutterFlowTheme.of(context)
                          .bodyLarge
                          .override(
                            font: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .fontStyle,
                            ),
                            color:
                                FlutterFlowTheme.of(context).primaryBackground,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .fontStyle,
                          ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(24.0),
                    ),
                  ),
                ],
              ),
            ),
          ].divide(SizedBox(height: 16.0)).addToStart(SizedBox(height: 24.0)),
        ),
      ),
    );
  }
}

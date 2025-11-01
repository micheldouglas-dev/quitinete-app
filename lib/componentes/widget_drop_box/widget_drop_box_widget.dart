import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'widget_drop_box_model.dart';
export 'widget_drop_box_model.dart';

class WidgetDropBoxWidget extends StatefulWidget {
  const WidgetDropBoxWidget({
    super.key,
    required this.dropBox,
  });

  final Future Function(List<String> valorDropBox)? dropBox;

  @override
  State<WidgetDropBoxWidget> createState() => _WidgetDropBoxWidgetState();
}

class _WidgetDropBoxWidgetState extends State<WidgetDropBoxWidget> {
  late WidgetDropBoxModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WidgetDropBoxModel());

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
          bottomLeft: Radius.circular(32.0),
          bottomRight: Radius.circular(32.0),
          topLeft: Radius.circular(32.0),
          topRight: Radius.circular(32.0),
        ),
      ),
      child: Container(
        width: double.infinity,
        height: 250.0,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(32.0),
            bottomRight: Radius.circular(32.0),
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
          ],
        ),
      ),
    );
  }
}

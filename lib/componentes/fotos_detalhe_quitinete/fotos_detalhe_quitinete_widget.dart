import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'fotos_detalhe_quitinete_model.dart';
export 'fotos_detalhe_quitinete_model.dart';

class FotosDetalheQuitineteWidget extends StatefulWidget {
  const FotosDetalheQuitineteWidget({
    super.key,
    required this.quitineteID,
  });

  final int? quitineteID;

  @override
  State<FotosDetalheQuitineteWidget> createState() =>
      _FotosDetalheQuitineteWidgetState();
}

class _FotosDetalheQuitineteWidgetState
    extends State<FotosDetalheQuitineteWidget> {
  late FotosDetalheQuitineteModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FotosDetalheQuitineteModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<FotosQuitinetesRow>>(
      future: FotosQuitinetesTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'quitinete_id',
          widget.quitineteID,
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
        List<FotosQuitinetesRow> slideImagensQuitineteFotosQuitinetesRowList =
            snapshot.data!;

        return Container(
          width: double.infinity,
          height: 500.0,
          child: Stack(
            children: [
              PageView.builder(
                controller: _model.slideImagensQuitineteController ??=
                    PageController(
                        initialPage: max(
                            0,
                            min(
                                0,
                                slideImagensQuitineteFotosQuitinetesRowList
                                        .length -
                                    1))),
                scrollDirection: Axis.horizontal,
                itemCount: slideImagensQuitineteFotosQuitinetesRowList.length,
                itemBuilder: (context, slideImagensQuitineteIndex) {
                  final slideImagensQuitineteFotosQuitinetesRow =
                      slideImagensQuitineteFotosQuitinetesRowList[
                          slideImagensQuitineteIndex];
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(0.0),
                    child: Image.network(
                      slideImagensQuitineteFotosQuitinetesRow.url,
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 1.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
                  child: smooth_page_indicator.SmoothPageIndicator(
                    controller: _model.slideImagensQuitineteController ??=
                        PageController(
                            initialPage: max(
                                0,
                                min(
                                    0,
                                    slideImagensQuitineteFotosQuitinetesRowList
                                            .length -
                                        1))),
                    count: slideImagensQuitineteFotosQuitinetesRowList.length,
                    axisDirection: Axis.horizontal,
                    onDotClicked: (i) async {
                      await _model.slideImagensQuitineteController!
                          .animateToPage(
                        i,
                        duration: Duration(milliseconds: 500),
                        curve: Curves.ease,
                      );
                      safeSetState(() {});
                    },
                    effect: smooth_page_indicator.ExpandingDotsEffect(
                      expansionFactor: 2.0,
                      spacing: 8.0,
                      radius: 8.0,
                      dotWidth: 8.0,
                      dotHeight: 8.0,
                      dotColor:
                          FlutterFlowTheme.of(context).secondaryBackground,
                      activeDotColor: FlutterFlowTheme.of(context).tertiary,
                      paintStyle: PaintingStyle.fill,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pagina_termo_uso_model.dart';
export 'pagina_termo_uso_model.dart';

class PaginaTermoUsoWidget extends StatefulWidget {
  const PaginaTermoUsoWidget({super.key});

  static String routeName = 'PaginaTermoUso';
  static String routePath = '/paginaTermoUso';

  @override
  State<PaginaTermoUsoWidget> createState() => _PaginaTermoUsoWidgetState();
}

class _PaginaTermoUsoWidgetState extends State<PaginaTermoUsoWidget> {
  late PaginaTermoUsoModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaTermoUsoModel());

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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          height: MediaQuery.sizeOf(context).height * 1.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FlutterFlowIconButton(
                        borderRadius: 16.0,
                        buttonSize: 40.0,
                        fillColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        icon: Icon(
                          Icons.arrow_back,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 24.0,
                        ),
                        onPressed: () async {
                          context.safePop();
                        },
                      ),
                    ].divide(SizedBox(width: 6.0)),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(32.0, 0.0, 32.0, 0.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nossos Termos de Uso',
                        style:
                            FlutterFlowTheme.of(context).displayMedium.override(
                                  fontFamily: 'Host Grotesk',
                                  letterSpacing: 0.0,
                                ),
                      ),
                      Text(
                        'A Loft Brasil Tecnologia S.A. (“Loft”), inscrita no CNPJ sob n. 29.213.298/0001-08, com sede à Rua Tabapuã, 743, Bairro Itaim Bibi, em São Paulo/SP e suas subsidiárias:\n\nLoft Soluções Financeiras S.A (“CredPago”), inscrita no CNPJ sob n. 25.027.928.0001-90 e CredPago Corretora de Seguros LTDA (“CredPago”), inscrita no CNPJ sob n. 35.602.536/0001-61, ambas com sede na Rua Emiliano Perneta, 480, Bairro Centro em Curitiba/PR;\n\nLoft Intermediadora de Financiamento LTDA (“Credihome”) inscrita no CNPJ sob n. 04.113.052/0001-25 com sede na Avenida Hilário Pereira de Souza, nº 492, sala 1708, Osasco/SP, CEP: 06010-170 e\n\nVista Software e Internet LTDA (“Vista”) inscrita no CNPJ sob n. 07.646.081/0001-40, com sede na Rua Marechal Castelo Branco, n. 65, Sala 1401, Bairro Campinas, em São José/SC;\n\nem conjunto denominadas como “Grupo Loft”, estão comprometidas em resguardar sua privacidade e proteger seus dados pessoais. Essa Política de Privacidade (“Política”) busca esclarecer como coletamos, usamos, compartilhamos e armazenamos suas informações e documentos.',
                        style: FlutterFlowTheme.of(context).bodyLarge.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).secondaryText,
                              fontSize: 14.0,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .fontStyle,
                            ),
                      ),
                      Text(
                        'Porque o grupo Loft Trata dasos Pessoais?',
                        style:
                            FlutterFlowTheme.of(context).headlineLarge.override(
                                  fontFamily: 'Host Grotesk',
                                  letterSpacing: 0.0,
                                ),
                      ),
                      Text(
                        'Grupo Loft surgiu para reinventar o mercado imobiliário, oferecendo um serviço eficiente e descomplicado para os nossos clientes. O Grupo Loft ajuda imobiliárias a crescerem rapidamente por meio de soluções tecnológicas e baseadas em dados, como aluguel sem fiador, financiamento imobiliário, CRM, inteligência de precificação de imóveis e marketplace de compra e venda em nossa plataforma. A fim de fornecer nosso produto e serviços precisamos tratar os seus dados pessoais para diversas finalidades. Dentre os exemplos estão salvar seus imóveis preferidos e enviar recomendações personalizadas para você. Nosso compromisso com a confiança em nossas relações também se estende à proteção dos seus dados pessoais e da sua privacidade. A Loft entende que o início da construção dessa confiança é exatamente no seu primeiro contato com a empresa e, por isso, destacamos nossa responsabilidade com você em cumprir todas as leis aplicáveis e seguir as melhores práticas.',
                        style: FlutterFlowTheme.of(context).bodyLarge.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).secondaryText,
                              fontSize: 14.0,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .fontStyle,
                            ),
                      ),
                    ].divide(SizedBox(height: 16.0)),
                  ),
                ),
              ]
                  .divide(SizedBox(height: 32.0))
                  .addToStart(SizedBox(height: 50.0))
                  .addToEnd(SizedBox(height: 50.0)),
            ),
          ),
        ),
      ),
    );
  }
}

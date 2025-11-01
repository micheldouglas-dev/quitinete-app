import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pagina_politica_privacidade_model.dart';
export 'pagina_politica_privacidade_model.dart';

class PaginaPoliticaPrivacidadeWidget extends StatefulWidget {
  const PaginaPoliticaPrivacidadeWidget({super.key});

  static String routeName = 'PaginaPoliticaPrivacidade';
  static String routePath = '/paginaPoliticaPrivacidade';

  @override
  State<PaginaPoliticaPrivacidadeWidget> createState() =>
      _PaginaPoliticaPrivacidadeWidgetState();
}

class _PaginaPoliticaPrivacidadeWidgetState
    extends State<PaginaPoliticaPrivacidadeWidget> {
  late PaginaPoliticaPrivacidadeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaPoliticaPrivacidadeModel());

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
                        'Nossa Política de Privacidade',
                        style:
                            FlutterFlowTheme.of(context).displayMedium.override(
                                  fontFamily: 'Host Grotesk',
                                  letterSpacing: 0.0,
                                ),
                      ),
                      Text(
                        'Somos a Loft Brasil Tecnologia Ltda., sociedade limitada, inscrita no CNPJ/ME sob nº 29.213.298/0001-08, com sede na Rua Tabapuã, nº 743, sala 301, Itaim Bibi, CEP 04.533-012, na cidade e Estado de São Paulo (“Loft”).\n\nEstamos muito felizes de ver você aqui, e é por isso que é muito importante que você leia e entenda os Termos e Condições de Uso da nossa plataforma digital antes de seguir, tudo bem?\n\nA forma como coletamos, armazenamos e tratamos os dados dos Usuários, estão descritas na nossa Política de Privacidade, que é parte integrante e inseparável destes Termos e Condições de Uso, e pode ser acessada por aqui.\n\nNós nascemos com um grande objetivo, sabe qual é? Além de desburocratizar o mercado imobiliário, queremos ajudar você a encontrar o lar ideal para seu momento de vida, seja comprando ou vendendo. Queremos que sua experiência seja fluida e especial, sabe porquê? Nunca é só um imóvel.\n\nVem com a gente!',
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
                        'Definições: O que significa essa palavra?',
                        style:
                            FlutterFlowTheme.of(context).headlineLarge.override(
                                  fontFamily: 'Host Grotesk',
                                  letterSpacing: 0.0,
                                ),
                      ),
                      Text(
                        'Para facilitar a leitura, montamos este quadro com o significado de algumas palavras que usaremos com frequência nos nossos Termos e Condições de Uso.\n\nToda vez que cada uma dessas palavras aparecer, ela terá o significado indicado abaixo:\n\n\"Conteúdo\"\n\nSão informações disponibilizadas na nossa plataforma digital, tais como textos, dados, software, imagens, vídeos, áudios, recursos interativos, entre outros.\n\n\"Fee\"\n\nTaxa cobrada pela utilização dos nossos serviços\n\n\"Dados Pessoais\"\n\nSão os dados do Usuário que, de alguma forma, permitam sua identificação, como por exemplo:, nome completo, CPF, RG, endereço, número de telefone e endereço de email e etc.\n\n\"Política de Privacidade\"\n\nSão as disposições sobre a utilização dos Dados Pessoais do Usuário pela Loft e que se encontram disponíveis aqui.\n\n\"Plataforma Digital\"\n\nÉ o endereço eletrônico loft.com.br ou qualquer outro que vier a substituí-lo, incluindo todos aqueles que fazem parte das nossas comunicações oficiais.\n\n\"Software\"\n\nÉ o programa digital interno pelo qual serão copiados os Dados do Usuário, bem como geridos e manejados pela por nós.\n\n\"Tratamento\"\n\nÉ toda operação realizada com Dados Pessoais.\n\n\"Usuário\"\n\nVocê, a pessoa física com plena capacidade de contratar, que acessa a plataforma digital e realiza o seu cadastro para utilizar os nossos serviços, aceitando expressamente nossos Termos de Uso e a nossa Política de Privacidade.\n\n\"Home Equity\"\n\nSe você possui um imóvel à venda (casa, apartamento, terreno, ou até comercial), você pode antecipar até 60% do valor do seu imóvel antes mesmo de encontrar uma pessoa compradora por meio de um empréstimo que chamamos de Home Equity.\n\n\"Corretor de Imóveis\"\n\nÉ o profissional habilitado (com a inscrição regular no CRECI) para intermediar a compra ou venda de imóveis.\n\n\"Imóvel ou Imóveis\"\n\nÉ o seu lar. Casa ou apartamento utilizado para fins residenciais.\n\n\"Fintech\"\n\nAs fintechs são empresas que usam a tecnologia para inovação de produtos e serviços do mercado financeiro.\n\n\"Marketplace\"\n\nÉ a nossa plataforma de produtos que estão disponíveis para venda, compra ou troca.\n\n\"Potencial Cliente\"\n\nÉ qualquer pessoa, por si ou por representante legal, que houver contactado a LOFT ou tenha sido contactada, mesmo que para fazer visitas em imóveis anunciados na plataforma, inclusive por intermédio de corretores e/ou imobiliárias parceiros da LOFT, que, por isso, autoriza seu registro na plataforma.',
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

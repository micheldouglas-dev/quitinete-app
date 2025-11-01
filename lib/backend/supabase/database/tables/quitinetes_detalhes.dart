import '../database.dart';

class QuitinetesDetalhesTable extends SupabaseTable<QuitinetesDetalhesRow> {
  @override
  String get tableName => 'quitinetes_detalhes';

  @override
  QuitinetesDetalhesRow createRow(Map<String, dynamic> data) =>
      QuitinetesDetalhesRow(data);
}

class QuitinetesDetalhesRow extends SupabaseDataRow {
  QuitinetesDetalhesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => QuitinetesDetalhesTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get tipo => getField<String>('tipo');
  set tipo(String? value) => setField<String>('tipo', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  String? get endereco => getField<String>('endereco');
  set endereco(String? value) => setField<String>('endereco', value);

  String? get numero => getField<String>('numero');
  set numero(String? value) => setField<String>('numero', value);

  String? get complemento => getField<String>('complemento');
  set complemento(String? value) => setField<String>('complemento', value);

  String? get estado => getField<String>('estado');
  set estado(String? value) => setField<String>('estado', value);

  String? get pontoReferencia => getField<String>('ponto_referencia');
  set pontoReferencia(String? value) =>
      setField<String>('ponto_referencia', value);

  String? get andar => getField<String>('andar');
  set andar(String? value) => setField<String>('andar', value);

  double? get metrosQuadrados => getField<double>('metros_quadrados');
  set metrosQuadrados(double? value) =>
      setField<double>('metros_quadrados', value);

  int? get qntQuartos => getField<int>('qnt_quartos');
  set qntQuartos(int? value) => setField<int>('qnt_quartos', value);

  int? get qntSuites => getField<int>('qnt_suites');
  set qntSuites(int? value) => setField<int>('qnt_suites', value);

  int? get qntBanheiros => getField<int>('qnt_banheiros');
  set qntBanheiros(int? value) => setField<int>('qnt_banheiros', value);

  int? get qntVagas => getField<int>('qnt_vagas');
  set qntVagas(int? value) => setField<int>('qnt_vagas', value);

  bool? get aceitaPet => getField<bool>('aceita_pet');
  set aceitaPet(bool? value) => setField<bool>('aceita_pet', value);

  bool? get temMobilia => getField<bool>('tem_mobilia');
  set temMobilia(bool? value) => setField<bool>('tem_mobilia', value);

  double? get valorAluguel => getField<double>('valor_aluguel');
  set valorAluguel(double? value) => setField<double>('valor_aluguel', value);

  double? get valorEnergia => getField<double>('valor_energia');
  set valorEnergia(double? value) => setField<double>('valor_energia', value);

  double? get valorAgua => getField<double>('valor_agua');
  set valorAgua(double? value) => setField<double>('valor_agua', value);

  int? get valorInternet => getField<int>('valor_internet');
  set valorInternet(int? value) => setField<int>('valor_internet', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  DateTime? get dataDisponibilidade =>
      getField<DateTime>('data_disponibilidade');
  set dataDisponibilidade(DateTime? value) =>
      setField<DateTime>('data_disponibilidade', value);

  String? get horarioPortaria => getField<String>('horario_portaria');
  set horarioPortaria(String? value) =>
      setField<String>('horario_portaria', value);

  bool? get anuncioNovo => getField<bool>('anuncio_novo');
  set anuncioNovo(bool? value) => setField<bool>('anuncio_novo', value);

  bool? get emBreve => getField<bool>('em_breve');
  set emBreve(bool? value) => setField<bool>('em_breve', value);

  bool? get baixouPreco => getField<bool>('baixou_preco');
  set baixouPreco(bool? value) => setField<bool>('baixou_preco', value);

  String? get coordenadas => getField<String>('coordenadas');
  set coordenadas(String? value) => setField<String>('coordenadas', value);

  String? get proprietarioId => getField<String>('proprietario_id');
  set proprietarioId(String? value) =>
      setField<String>('proprietario_id', value);

  String? get point => getField<String>('point');
  set point(String? value) => setField<String>('point', value);

  int? get cidade => getField<int>('cidade');
  set cidade(int? value) => setField<int>('cidade', value);

  bool? get exclusivo => getField<bool>('exclusivo');
  set exclusivo(bool? value) => setField<bool>('exclusivo', value);

  DateTime? get precoAlteradoEm => getField<DateTime>('preco_alterado_em');
  set precoAlteradoEm(DateTime? value) =>
      setField<DateTime>('preco_alterado_em', value);

  double? get taxaServico => getField<double>('taxa_servico');
  set taxaServico(double? value) => setField<double>('taxa_servico', value);

  double? get valorTaxa => getField<double>('valor_taxa');
  set valorTaxa(double? value) => setField<double>('valor_taxa', value);

  double? get total => getField<double>('total');
  set total(double? value) => setField<double>('total', value);

  int? get bairroId => getField<int>('bairro_id');
  set bairroId(int? value) => setField<int>('bairro_id', value);

  double? get valorAluguelAnterior =>
      getField<double>('valor_aluguel_anterior');
  set valorAluguelAnterior(double? value) =>
      setField<double>('valor_aluguel_anterior', value);

  double? get totalAnterior => getField<double>('total_anterior');
  set totalAnterior(double? value) => setField<double>('total_anterior', value);

  bool? get temPiscina => getField<bool>('tem_piscina');
  set temPiscina(bool? value) => setField<bool>('tem_piscina', value);

  bool? get temChurrasqueira => getField<bool>('tem_churrasqueira');
  set temChurrasqueira(bool? value) =>
      setField<bool>('tem_churrasqueira', value);

  bool? get temAreaServico => getField<bool>('tem_area_servico');
  set temAreaServico(bool? value) => setField<bool>('tem_area_servico', value);

  bool? get temAreaVerde => getField<bool>('tem_area_verde');
  set temAreaVerde(bool? value) => setField<bool>('tem_area_verde', value);

  String? get bairroNome => getField<String>('bairro_nome');
  set bairroNome(String? value) => setField<String>('bairro_nome', value);

  String? get bairroSlug => getField<String>('bairro_slug');
  set bairroSlug(String? value) => setField<String>('bairro_slug', value);

  String? get bairroCoordenadas => getField<String>('bairro_coordenadas');
  set bairroCoordenadas(String? value) =>
      setField<String>('bairro_coordenadas', value);

  String? get nomeCidade => getField<String>('nome_cidade');
  set nomeCidade(String? value) => setField<String>('nome_cidade', value);

  String? get cidadeCoordenadas => getField<String>('cidade_coordenadas');
  set cidadeCoordenadas(String? value) =>
      setField<String>('cidade_coordenadas', value);

  dynamic get fotos => getField<dynamic>('fotos');
  set fotos(dynamic value) => setField<dynamic>('fotos', value);
}

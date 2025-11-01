import '../database.dart';

class FavoritosDetalhadosTable extends SupabaseTable<FavoritosDetalhadosRow> {
  @override
  String get tableName => 'favoritos_detalhados';

  @override
  FavoritosDetalhadosRow createRow(Map<String, dynamic> data) =>
      FavoritosDetalhadosRow(data);
}

class FavoritosDetalhadosRow extends SupabaseDataRow {
  FavoritosDetalhadosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => FavoritosDetalhadosTable();

  int? get favoritoId => getField<int>('favorito_id');
  set favoritoId(int? value) => setField<int>('favorito_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  DateTime? get favoritadoEm => getField<DateTime>('favoritado_em');
  set favoritadoEm(DateTime? value) =>
      setField<DateTime>('favoritado_em', value);

  int? get quitineteId => getField<int>('quitinete_id');
  set quitineteId(int? value) => setField<int>('quitinete_id', value);

  String? get tipo => getField<String>('tipo');
  set tipo(String? value) => setField<String>('tipo', value);

  double? get metrosQuadrados => getField<double>('metros_quadrados');
  set metrosQuadrados(double? value) =>
      setField<double>('metros_quadrados', value);

  int? get qntQuartos => getField<int>('qnt_quartos');
  set qntQuartos(int? value) => setField<int>('qnt_quartos', value);

  int? get qntBanheiros => getField<int>('qnt_banheiros');
  set qntBanheiros(int? value) => setField<int>('qnt_banheiros', value);

  int? get qntSuites => getField<int>('qnt_suites');
  set qntSuites(int? value) => setField<int>('qnt_suites', value);

  int? get qntVagas => getField<int>('qnt_vagas');
  set qntVagas(int? value) => setField<int>('qnt_vagas', value);

  String? get endereco => getField<String>('endereco');
  set endereco(String? value) => setField<String>('endereco', value);

  bool? get aceitaPet => getField<bool>('aceita_pet');
  set aceitaPet(bool? value) => setField<bool>('aceita_pet', value);

  bool? get temMobilia => getField<bool>('tem_mobilia');
  set temMobilia(bool? value) => setField<bool>('tem_mobilia', value);

  bool? get temPiscina => getField<bool>('tem_piscina');
  set temPiscina(bool? value) => setField<bool>('tem_piscina', value);

  bool? get temChurrasqueira => getField<bool>('tem_churrasqueira');
  set temChurrasqueira(bool? value) =>
      setField<bool>('tem_churrasqueira', value);

  bool? get temAreaServico => getField<bool>('tem_area_servico');
  set temAreaServico(bool? value) => setField<bool>('tem_area_servico', value);

  bool? get temAreaVerde => getField<bool>('tem_area_verde');
  set temAreaVerde(bool? value) => setField<bool>('tem_area_verde', value);

  String? get bairro => getField<String>('bairro');
  set bairro(String? value) => setField<String>('bairro', value);

  int? get bairroId => getField<int>('bairro_id');
  set bairroId(int? value) => setField<int>('bairro_id', value);

  String? get bairroSlug => getField<String>('bairro_slug');
  set bairroSlug(String? value) => setField<String>('bairro_slug', value);

  String? get bairroCoordenadas => getField<String>('bairro_coordenadas');
  set bairroCoordenadas(String? value) =>
      setField<String>('bairro_coordenadas', value);

  String? get cidade => getField<String>('cidade');
  set cidade(String? value) => setField<String>('cidade', value);

  int? get cidadeId => getField<int>('cidade_id');
  set cidadeId(int? value) => setField<int>('cidade_id', value);

  double? get total => getField<double>('total');
  set total(double? value) => setField<double>('total', value);

  double? get valorAluguel => getField<double>('valor_aluguel');
  set valorAluguel(double? value) => setField<double>('valor_aluguel', value);

  double? get valorAluguelAnterior =>
      getField<double>('valor_aluguel_anterior');
  set valorAluguelAnterior(double? value) =>
      setField<double>('valor_aluguel_anterior', value);

  double? get totalAnterior => getField<double>('total_anterior');
  set totalAnterior(double? value) => setField<double>('total_anterior', value);

  int? get valorInternet => getField<int>('valor_internet');
  set valorInternet(int? value) => setField<int>('valor_internet', value);

  double? get valorAgua => getField<double>('valor_agua');
  set valorAgua(double? value) => setField<double>('valor_agua', value);

  double? get valorEnergia => getField<double>('valor_energia');
  set valorEnergia(double? value) => setField<double>('valor_energia', value);

  String? get coordenadas => getField<String>('coordenadas');
  set coordenadas(String? value) => setField<String>('coordenadas', value);

  String? get point => getField<String>('point');
  set point(String? value) => setField<String>('point', value);

  DateTime? get dataPublicacao => getField<DateTime>('data_publicacao');
  set dataPublicacao(DateTime? value) =>
      setField<DateTime>('data_publicacao', value);

  String? get primeiraFoto => getField<String>('primeira_foto');
  set primeiraFoto(String? value) => setField<String>('primeira_foto', value);

  bool? get anuncioNovo => getField<bool>('anuncio_novo');
  set anuncioNovo(bool? value) => setField<bool>('anuncio_novo', value);

  bool? get baixouPreco => getField<bool>('baixou_preco');
  set baixouPreco(bool? value) => setField<bool>('baixou_preco', value);

  bool? get emBreve => getField<bool>('em_breve');
  set emBreve(bool? value) => setField<bool>('em_breve', value);

  bool? get exclusivo => getField<bool>('exclusivo');
  set exclusivo(bool? value) => setField<bool>('exclusivo', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);
}

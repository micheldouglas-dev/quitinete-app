import '../database.dart';

class BairrosStatsTable extends SupabaseTable<BairrosStatsRow> {
  @override
  String get tableName => 'bairros_stats';

  @override
  BairrosStatsRow createRow(Map<String, dynamic> data) => BairrosStatsRow(data);
}

class BairrosStatsRow extends SupabaseDataRow {
  BairrosStatsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => BairrosStatsTable();

  int? get bairroId => getField<int>('bairro_id');
  set bairroId(int? value) => setField<int>('bairro_id', value);

  String? get bairroNome => getField<String>('bairro_nome');
  set bairroNome(String? value) => setField<String>('bairro_nome', value);

  String? get slug => getField<String>('slug');
  set slug(String? value) => setField<String>('slug', value);

  String? get coordenadas => getField<String>('coordenadas');
  set coordenadas(String? value) => setField<String>('coordenadas', value);

  bool? get destaque => getField<bool>('destaque');
  set destaque(bool? value) => setField<bool>('destaque', value);

  int? get ordemExibicao => getField<int>('ordem_exibicao');
  set ordemExibicao(int? value) => setField<int>('ordem_exibicao', value);

  int? get cidadeId => getField<int>('cidade_id');
  set cidadeId(int? value) => setField<int>('cidade_id', value);

  String? get nomeCidade => getField<String>('nome_cidade');
  set nomeCidade(String? value) => setField<String>('nome_cidade', value);

  int? get qtdImoveis => getField<int>('qtd_imoveis');
  set qtdImoveis(int? value) => setField<int>('qtd_imoveis', value);

  double? get precoMinimo => getField<double>('preco_minimo');
  set precoMinimo(double? value) => setField<double>('preco_minimo', value);

  double? get precoMaximo => getField<double>('preco_maximo');
  set precoMaximo(double? value) => setField<double>('preco_maximo', value);

  String? get faixaPrecoFormatada => getField<String>('faixa_preco_formatada');
  set faixaPrecoFormatada(String? value) =>
      setField<String>('faixa_preco_formatada', value);
}

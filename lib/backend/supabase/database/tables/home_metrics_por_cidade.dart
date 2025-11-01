import '../database.dart';

class HomeMetricsPorCidadeTable extends SupabaseTable<HomeMetricsPorCidadeRow> {
  @override
  String get tableName => 'home_metrics_por_cidade';

  @override
  HomeMetricsPorCidadeRow createRow(Map<String, dynamic> data) =>
      HomeMetricsPorCidadeRow(data);
}

class HomeMetricsPorCidadeRow extends SupabaseDataRow {
  HomeMetricsPorCidadeRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => HomeMetricsPorCidadeTable();

  int? get cidadeId => getField<int>('cidade_id');
  set cidadeId(int? value) => setField<int>('cidade_id', value);

  String? get nomeCidade => getField<String>('nome_cidade');
  set nomeCidade(String? value) => setField<String>('nome_cidade', value);

  int? get novos => getField<int>('novos');
  set novos(int? value) => setField<int>('novos', value);

  int? get promocao => getField<int>('promocao');
  set promocao(int? value) => setField<int>('promocao', value);

  int? get emBreve => getField<int>('em_breve');
  set emBreve(int? value) => setField<int>('em_breve', value);

  int? get exclusivos => getField<int>('exclusivos');
  set exclusivos(int? value) => setField<int>('exclusivos', value);

  int? get disponiveis => getField<int>('disponiveis');
  set disponiveis(int? value) => setField<int>('disponiveis', value);

  int? get totalImoveis => getField<int>('total_imoveis');
  set totalImoveis(int? value) => setField<int>('total_imoveis', value);
}

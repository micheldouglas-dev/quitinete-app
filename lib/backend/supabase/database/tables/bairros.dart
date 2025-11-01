import '../database.dart';

class BairrosTable extends SupabaseTable<BairrosRow> {
  @override
  String get tableName => 'bairros';

  @override
  BairrosRow createRow(Map<String, dynamic> data) => BairrosRow(data);
}

class BairrosRow extends SupabaseDataRow {
  BairrosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => BairrosTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String get nome => getField<String>('nome')!;
  set nome(String value) => setField<String>('nome', value);

  int? get cidadeId => getField<int>('cidade_id');
  set cidadeId(int? value) => setField<int>('cidade_id', value);

  bool? get destaque => getField<bool>('destaque');
  set destaque(bool? value) => setField<bool>('destaque', value);

  int? get ordemExibicao => getField<int>('ordem_exibicao');
  set ordemExibicao(int? value) => setField<int>('ordem_exibicao', value);

  String? get coordenadas => getField<String>('coordenadas');
  set coordenadas(String? value) => setField<String>('coordenadas', value);

  String? get slug => getField<String>('slug');
  set slug(String? value) => setField<String>('slug', value);

  bool? get ativo => getField<bool>('ativo');
  set ativo(bool? value) => setField<bool>('ativo', value);
}

import '../database.dart';

class CidadesTable extends SupabaseTable<CidadesRow> {
  @override
  String get tableName => 'cidades';

  @override
  CidadesRow createRow(Map<String, dynamic> data) => CidadesRow(data);
}

class CidadesRow extends SupabaseDataRow {
  CidadesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CidadesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String get nomeCidade => getField<String>('nome_cidade')!;
  set nomeCidade(String value) => setField<String>('nome_cidade', value);

  String? get cordenadas => getField<String>('cordenadas');
  set cordenadas(String? value) => setField<String>('cordenadas', value);

  bool? get ativo => getField<bool>('ativo');
  set ativo(bool? value) => setField<bool>('ativo', value);
}

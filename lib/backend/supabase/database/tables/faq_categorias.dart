import '../database.dart';

class FaqCategoriasTable extends SupabaseTable<FaqCategoriasRow> {
  @override
  String get tableName => 'faq_categorias';

  @override
  FaqCategoriasRow createRow(Map<String, dynamic> data) =>
      FaqCategoriasRow(data);
}

class FaqCategoriasRow extends SupabaseDataRow {
  FaqCategoriasRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => FaqCategoriasTable();

  String? get categoria => getField<String>('categoria');
  set categoria(String? value) => setField<String>('categoria', value);

  int? get ordemCategoria => getField<int>('ordem_categoria');
  set ordemCategoria(int? value) => setField<int>('ordem_categoria', value);
}

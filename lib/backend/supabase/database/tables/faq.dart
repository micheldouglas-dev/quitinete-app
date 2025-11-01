import '../database.dart';

class FaqTable extends SupabaseTable<FaqRow> {
  @override
  String get tableName => 'faq';

  @override
  FaqRow createRow(Map<String, dynamic> data) => FaqRow(data);
}

class FaqRow extends SupabaseDataRow {
  FaqRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => FaqTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String get categoria => getField<String>('categoria')!;
  set categoria(String value) => setField<String>('categoria', value);

  int get ordemCategoria => getField<int>('ordem_categoria')!;
  set ordemCategoria(int value) => setField<int>('ordem_categoria', value);

  String get pergunta => getField<String>('pergunta')!;
  set pergunta(String value) => setField<String>('pergunta', value);

  String get resposta => getField<String>('resposta')!;
  set resposta(String value) => setField<String>('resposta', value);

  int get ordemPergunta => getField<int>('ordem_pergunta')!;
  set ordemPergunta(int value) => setField<int>('ordem_pergunta', value);

  bool? get ativo => getField<bool>('ativo');
  set ativo(bool? value) => setField<bool>('ativo', value);

  int? get views => getField<int>('views');
  set views(int? value) => setField<int>('views', value);

  List<String> get palavrasChave => getListField<String>('palavras_chave');
  set palavrasChave(List<String>? value) =>
      setListField<String>('palavras_chave', value);
}

import '../database.dart';

class FotosQuitinetesTable extends SupabaseTable<FotosQuitinetesRow> {
  @override
  String get tableName => 'fotos_quitinetes';

  @override
  FotosQuitinetesRow createRow(Map<String, dynamic> data) =>
      FotosQuitinetesRow(data);
}

class FotosQuitinetesRow extends SupabaseDataRow {
  FotosQuitinetesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => FotosQuitinetesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String get url => getField<String>('url')!;
  set url(String value) => setField<String>('url', value);

  int? get quitineteId => getField<int>('quitinete_id');
  set quitineteId(int? value) => setField<int>('quitinete_id', value);

  String? get categoria => getField<String>('categoria');
  set categoria(String? value) => setField<String>('categoria', value);
}

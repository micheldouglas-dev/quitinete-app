import '../database.dart';

class UsuariosTable extends SupabaseTable<UsuariosRow> {
  @override
  String get tableName => 'usuarios';

  @override
  UsuariosRow createRow(Map<String, dynamic> data) => UsuariosRow(data);
}

class UsuariosRow extends SupabaseDataRow {
  UsuariosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UsuariosTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get nomeCompleto => getField<String>('nome_completo');
  set nomeCompleto(String? value) => setField<String>('nome_completo', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get foto => getField<String>('foto');
  set foto(String? value) => setField<String>('foto', value);

  String? get provedor => getField<String>('provedor');
  set provedor(String? value) => setField<String>('provedor', value);

  bool? get emailVerificado => getField<bool>('email_verificado');
  set emailVerificado(bool? value) => setField<bool>('email_verificado', value);

  DateTime? get ultimoLogin => getField<DateTime>('ultimo_login');
  set ultimoLogin(DateTime? value) => setField<DateTime>('ultimo_login', value);

  DateTime? get dataCriacao => getField<DateTime>('data_criacao');
  set dataCriacao(DateTime? value) => setField<DateTime>('data_criacao', value);

  String? get telefone => getField<String>('telefone');
  set telefone(String? value) => setField<String>('telefone', value);

  bool? get telefoneVerificado => getField<bool>('telefone_verificado');
  set telefoneVerificado(bool? value) =>
      setField<bool>('telefone_verificado', value);

  String? get tipoDeUsuario => getField<String>('tipo_de_usuario');
  set tipoDeUsuario(String? value) =>
      setField<String>('tipo_de_usuario', value);

  String? get nomeExibicao => getField<String>('nome_exibicao');
  set nomeExibicao(String? value) => setField<String>('nome_exibicao', value);
}

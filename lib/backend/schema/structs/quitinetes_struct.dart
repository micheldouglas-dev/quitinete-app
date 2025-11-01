// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class QuitinetesStruct extends BaseStruct {
  QuitinetesStruct({
    int? id,
    String? tipo,
    String? descricao,
    String? endereco,
    String? numero,
    String? complemento,
    String? bairro,
    int? cidade,
    String? estado,
    String? pontoReferencia,
    String? andar,
    double? metrosQuadrados,
    int? qntQuartos,
    int? qntSuites,
    int? qntBanheiros,
    int? qntVagas,
    bool? aceitaPet,
    bool? mobilia,
    double? valorAluguel,
    double? valorEnergia,
    double? valorAgua,
    double? valorInternet,
    String? status,
    DateTime? dataDisponibilidade,
    String? horarioPortaria,
    bool? anuncioNovo,
    bool? emBreve,
    bool? baixouPreco,
    String? coordenadas,
    double? distMeters,
    double? total,
  })  : _id = id,
        _tipo = tipo,
        _descricao = descricao,
        _endereco = endereco,
        _numero = numero,
        _complemento = complemento,
        _bairro = bairro,
        _cidade = cidade,
        _estado = estado,
        _pontoReferencia = pontoReferencia,
        _andar = andar,
        _metrosQuadrados = metrosQuadrados,
        _qntQuartos = qntQuartos,
        _qntSuites = qntSuites,
        _qntBanheiros = qntBanheiros,
        _qntVagas = qntVagas,
        _aceitaPet = aceitaPet,
        _mobilia = mobilia,
        _valorAluguel = valorAluguel,
        _valorEnergia = valorEnergia,
        _valorAgua = valorAgua,
        _valorInternet = valorInternet,
        _status = status,
        _dataDisponibilidade = dataDisponibilidade,
        _horarioPortaria = horarioPortaria,
        _anuncioNovo = anuncioNovo,
        _emBreve = emBreve,
        _baixouPreco = baixouPreco,
        _coordenadas = coordenadas,
        _distMeters = distMeters,
        _total = total;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  set tipo(String? val) => _tipo = val;

  bool hasTipo() => _tipo != null;

  // "descricao" field.
  String? _descricao;
  String get descricao => _descricao ?? '';
  set descricao(String? val) => _descricao = val;

  bool hasDescricao() => _descricao != null;

  // "endereco" field.
  String? _endereco;
  String get endereco => _endereco ?? '';
  set endereco(String? val) => _endereco = val;

  bool hasEndereco() => _endereco != null;

  // "numero" field.
  String? _numero;
  String get numero => _numero ?? '';
  set numero(String? val) => _numero = val;

  bool hasNumero() => _numero != null;

  // "complemento" field.
  String? _complemento;
  String get complemento => _complemento ?? '';
  set complemento(String? val) => _complemento = val;

  bool hasComplemento() => _complemento != null;

  // "bairro" field.
  String? _bairro;
  String get bairro => _bairro ?? '';
  set bairro(String? val) => _bairro = val;

  bool hasBairro() => _bairro != null;

  // "cidade" field.
  int? _cidade;
  int get cidade => _cidade ?? 0;
  set cidade(int? val) => _cidade = val;

  void incrementCidade(int amount) => cidade = cidade + amount;

  bool hasCidade() => _cidade != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  set estado(String? val) => _estado = val;

  bool hasEstado() => _estado != null;

  // "ponto_referencia" field.
  String? _pontoReferencia;
  String get pontoReferencia => _pontoReferencia ?? '';
  set pontoReferencia(String? val) => _pontoReferencia = val;

  bool hasPontoReferencia() => _pontoReferencia != null;

  // "andar" field.
  String? _andar;
  String get andar => _andar ?? '';
  set andar(String? val) => _andar = val;

  bool hasAndar() => _andar != null;

  // "metros_quadrados" field.
  double? _metrosQuadrados;
  double get metrosQuadrados => _metrosQuadrados ?? 0.0;
  set metrosQuadrados(double? val) => _metrosQuadrados = val;

  void incrementMetrosQuadrados(double amount) =>
      metrosQuadrados = metrosQuadrados + amount;

  bool hasMetrosQuadrados() => _metrosQuadrados != null;

  // "qnt_quartos" field.
  int? _qntQuartos;
  int get qntQuartos => _qntQuartos ?? 0;
  set qntQuartos(int? val) => _qntQuartos = val;

  void incrementQntQuartos(int amount) => qntQuartos = qntQuartos + amount;

  bool hasQntQuartos() => _qntQuartos != null;

  // "qnt_suites" field.
  int? _qntSuites;
  int get qntSuites => _qntSuites ?? 0;
  set qntSuites(int? val) => _qntSuites = val;

  void incrementQntSuites(int amount) => qntSuites = qntSuites + amount;

  bool hasQntSuites() => _qntSuites != null;

  // "qnt_banheiros" field.
  int? _qntBanheiros;
  int get qntBanheiros => _qntBanheiros ?? 0;
  set qntBanheiros(int? val) => _qntBanheiros = val;

  void incrementQntBanheiros(int amount) =>
      qntBanheiros = qntBanheiros + amount;

  bool hasQntBanheiros() => _qntBanheiros != null;

  // "qnt_vagas" field.
  int? _qntVagas;
  int get qntVagas => _qntVagas ?? 0;
  set qntVagas(int? val) => _qntVagas = val;

  void incrementQntVagas(int amount) => qntVagas = qntVagas + amount;

  bool hasQntVagas() => _qntVagas != null;

  // "aceita_pet" field.
  bool? _aceitaPet;
  bool get aceitaPet => _aceitaPet ?? false;
  set aceitaPet(bool? val) => _aceitaPet = val;

  bool hasAceitaPet() => _aceitaPet != null;

  // "mobilia" field.
  bool? _mobilia;
  bool get mobilia => _mobilia ?? false;
  set mobilia(bool? val) => _mobilia = val;

  bool hasMobilia() => _mobilia != null;

  // "valor_aluguel" field.
  double? _valorAluguel;
  double get valorAluguel => _valorAluguel ?? 0.0;
  set valorAluguel(double? val) => _valorAluguel = val;

  void incrementValorAluguel(double amount) =>
      valorAluguel = valorAluguel + amount;

  bool hasValorAluguel() => _valorAluguel != null;

  // "valor_energia" field.
  double? _valorEnergia;
  double get valorEnergia => _valorEnergia ?? 0.0;
  set valorEnergia(double? val) => _valorEnergia = val;

  void incrementValorEnergia(double amount) =>
      valorEnergia = valorEnergia + amount;

  bool hasValorEnergia() => _valorEnergia != null;

  // "valor_agua" field.
  double? _valorAgua;
  double get valorAgua => _valorAgua ?? 0.0;
  set valorAgua(double? val) => _valorAgua = val;

  void incrementValorAgua(double amount) => valorAgua = valorAgua + amount;

  bool hasValorAgua() => _valorAgua != null;

  // "valor_internet" field.
  double? _valorInternet;
  double get valorInternet => _valorInternet ?? 0.0;
  set valorInternet(double? val) => _valorInternet = val;

  void incrementValorInternet(double amount) =>
      valorInternet = valorInternet + amount;

  bool hasValorInternet() => _valorInternet != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  // "data_disponibilidade" field.
  DateTime? _dataDisponibilidade;
  DateTime? get dataDisponibilidade => _dataDisponibilidade;
  set dataDisponibilidade(DateTime? val) => _dataDisponibilidade = val;

  bool hasDataDisponibilidade() => _dataDisponibilidade != null;

  // "horario_portaria" field.
  String? _horarioPortaria;
  String get horarioPortaria => _horarioPortaria ?? '';
  set horarioPortaria(String? val) => _horarioPortaria = val;

  bool hasHorarioPortaria() => _horarioPortaria != null;

  // "anuncio_novo" field.
  bool? _anuncioNovo;
  bool get anuncioNovo => _anuncioNovo ?? false;
  set anuncioNovo(bool? val) => _anuncioNovo = val;

  bool hasAnuncioNovo() => _anuncioNovo != null;

  // "em_breve" field.
  bool? _emBreve;
  bool get emBreve => _emBreve ?? false;
  set emBreve(bool? val) => _emBreve = val;

  bool hasEmBreve() => _emBreve != null;

  // "baixou_preco" field.
  bool? _baixouPreco;
  bool get baixouPreco => _baixouPreco ?? false;
  set baixouPreco(bool? val) => _baixouPreco = val;

  bool hasBaixouPreco() => _baixouPreco != null;

  // "coordenadas" field.
  String? _coordenadas;
  String get coordenadas => _coordenadas ?? '';
  set coordenadas(String? val) => _coordenadas = val;

  bool hasCoordenadas() => _coordenadas != null;

  // "dist_meters" field.
  double? _distMeters;
  double get distMeters => _distMeters ?? 0.0;
  set distMeters(double? val) => _distMeters = val;

  void incrementDistMeters(double amount) => distMeters = distMeters + amount;

  bool hasDistMeters() => _distMeters != null;

  // "total" field.
  double? _total;
  double get total => _total ?? 0.0;
  set total(double? val) => _total = val;

  void incrementTotal(double amount) => total = total + amount;

  bool hasTotal() => _total != null;

  static QuitinetesStruct fromMap(Map<String, dynamic> data) =>
      QuitinetesStruct(
        id: castToType<int>(data['id']),
        tipo: data['tipo'] as String?,
        descricao: data['descricao'] as String?,
        endereco: data['endereco'] as String?,
        numero: data['numero'] as String?,
        complemento: data['complemento'] as String?,
        bairro: data['bairro'] as String?,
        cidade: castToType<int>(data['cidade']),
        estado: data['estado'] as String?,
        pontoReferencia: data['ponto_referencia'] as String?,
        andar: data['andar'] as String?,
        metrosQuadrados: castToType<double>(data['metros_quadrados']),
        qntQuartos: castToType<int>(data['qnt_quartos']),
        qntSuites: castToType<int>(data['qnt_suites']),
        qntBanheiros: castToType<int>(data['qnt_banheiros']),
        qntVagas: castToType<int>(data['qnt_vagas']),
        aceitaPet: data['aceita_pet'] as bool?,
        mobilia: data['mobilia'] as bool?,
        valorAluguel: castToType<double>(data['valor_aluguel']),
        valorEnergia: castToType<double>(data['valor_energia']),
        valorAgua: castToType<double>(data['valor_agua']),
        valorInternet: castToType<double>(data['valor_internet']),
        status: data['status'] as String?,
        dataDisponibilidade: data['data_disponibilidade'] as DateTime?,
        horarioPortaria: data['horario_portaria'] as String?,
        anuncioNovo: data['anuncio_novo'] as bool?,
        emBreve: data['em_breve'] as bool?,
        baixouPreco: data['baixou_preco'] as bool?,
        coordenadas: data['coordenadas'] as String?,
        distMeters: castToType<double>(data['dist_meters']),
        total: castToType<double>(data['total']),
      );

  static QuitinetesStruct? maybeFromMap(dynamic data) => data is Map
      ? QuitinetesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'tipo': _tipo,
        'descricao': _descricao,
        'endereco': _endereco,
        'numero': _numero,
        'complemento': _complemento,
        'bairro': _bairro,
        'cidade': _cidade,
        'estado': _estado,
        'ponto_referencia': _pontoReferencia,
        'andar': _andar,
        'metros_quadrados': _metrosQuadrados,
        'qnt_quartos': _qntQuartos,
        'qnt_suites': _qntSuites,
        'qnt_banheiros': _qntBanheiros,
        'qnt_vagas': _qntVagas,
        'aceita_pet': _aceitaPet,
        'mobilia': _mobilia,
        'valor_aluguel': _valorAluguel,
        'valor_energia': _valorEnergia,
        'valor_agua': _valorAgua,
        'valor_internet': _valorInternet,
        'status': _status,
        'data_disponibilidade': _dataDisponibilidade,
        'horario_portaria': _horarioPortaria,
        'anuncio_novo': _anuncioNovo,
        'em_breve': _emBreve,
        'baixou_preco': _baixouPreco,
        'coordenadas': _coordenadas,
        'dist_meters': _distMeters,
        'total': _total,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'tipo': serializeParam(
          _tipo,
          ParamType.String,
        ),
        'descricao': serializeParam(
          _descricao,
          ParamType.String,
        ),
        'endereco': serializeParam(
          _endereco,
          ParamType.String,
        ),
        'numero': serializeParam(
          _numero,
          ParamType.String,
        ),
        'complemento': serializeParam(
          _complemento,
          ParamType.String,
        ),
        'bairro': serializeParam(
          _bairro,
          ParamType.String,
        ),
        'cidade': serializeParam(
          _cidade,
          ParamType.int,
        ),
        'estado': serializeParam(
          _estado,
          ParamType.String,
        ),
        'ponto_referencia': serializeParam(
          _pontoReferencia,
          ParamType.String,
        ),
        'andar': serializeParam(
          _andar,
          ParamType.String,
        ),
        'metros_quadrados': serializeParam(
          _metrosQuadrados,
          ParamType.double,
        ),
        'qnt_quartos': serializeParam(
          _qntQuartos,
          ParamType.int,
        ),
        'qnt_suites': serializeParam(
          _qntSuites,
          ParamType.int,
        ),
        'qnt_banheiros': serializeParam(
          _qntBanheiros,
          ParamType.int,
        ),
        'qnt_vagas': serializeParam(
          _qntVagas,
          ParamType.int,
        ),
        'aceita_pet': serializeParam(
          _aceitaPet,
          ParamType.bool,
        ),
        'mobilia': serializeParam(
          _mobilia,
          ParamType.bool,
        ),
        'valor_aluguel': serializeParam(
          _valorAluguel,
          ParamType.double,
        ),
        'valor_energia': serializeParam(
          _valorEnergia,
          ParamType.double,
        ),
        'valor_agua': serializeParam(
          _valorAgua,
          ParamType.double,
        ),
        'valor_internet': serializeParam(
          _valorInternet,
          ParamType.double,
        ),
        'status': serializeParam(
          _status,
          ParamType.String,
        ),
        'data_disponibilidade': serializeParam(
          _dataDisponibilidade,
          ParamType.DateTime,
        ),
        'horario_portaria': serializeParam(
          _horarioPortaria,
          ParamType.String,
        ),
        'anuncio_novo': serializeParam(
          _anuncioNovo,
          ParamType.bool,
        ),
        'em_breve': serializeParam(
          _emBreve,
          ParamType.bool,
        ),
        'baixou_preco': serializeParam(
          _baixouPreco,
          ParamType.bool,
        ),
        'coordenadas': serializeParam(
          _coordenadas,
          ParamType.String,
        ),
        'dist_meters': serializeParam(
          _distMeters,
          ParamType.double,
        ),
        'total': serializeParam(
          _total,
          ParamType.double,
        ),
      }.withoutNulls;

  static QuitinetesStruct fromSerializableMap(Map<String, dynamic> data) =>
      QuitinetesStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        tipo: deserializeParam(
          data['tipo'],
          ParamType.String,
          false,
        ),
        descricao: deserializeParam(
          data['descricao'],
          ParamType.String,
          false,
        ),
        endereco: deserializeParam(
          data['endereco'],
          ParamType.String,
          false,
        ),
        numero: deserializeParam(
          data['numero'],
          ParamType.String,
          false,
        ),
        complemento: deserializeParam(
          data['complemento'],
          ParamType.String,
          false,
        ),
        bairro: deserializeParam(
          data['bairro'],
          ParamType.String,
          false,
        ),
        cidade: deserializeParam(
          data['cidade'],
          ParamType.int,
          false,
        ),
        estado: deserializeParam(
          data['estado'],
          ParamType.String,
          false,
        ),
        pontoReferencia: deserializeParam(
          data['ponto_referencia'],
          ParamType.String,
          false,
        ),
        andar: deserializeParam(
          data['andar'],
          ParamType.String,
          false,
        ),
        metrosQuadrados: deserializeParam(
          data['metros_quadrados'],
          ParamType.double,
          false,
        ),
        qntQuartos: deserializeParam(
          data['qnt_quartos'],
          ParamType.int,
          false,
        ),
        qntSuites: deserializeParam(
          data['qnt_suites'],
          ParamType.int,
          false,
        ),
        qntBanheiros: deserializeParam(
          data['qnt_banheiros'],
          ParamType.int,
          false,
        ),
        qntVagas: deserializeParam(
          data['qnt_vagas'],
          ParamType.int,
          false,
        ),
        aceitaPet: deserializeParam(
          data['aceita_pet'],
          ParamType.bool,
          false,
        ),
        mobilia: deserializeParam(
          data['mobilia'],
          ParamType.bool,
          false,
        ),
        valorAluguel: deserializeParam(
          data['valor_aluguel'],
          ParamType.double,
          false,
        ),
        valorEnergia: deserializeParam(
          data['valor_energia'],
          ParamType.double,
          false,
        ),
        valorAgua: deserializeParam(
          data['valor_agua'],
          ParamType.double,
          false,
        ),
        valorInternet: deserializeParam(
          data['valor_internet'],
          ParamType.double,
          false,
        ),
        status: deserializeParam(
          data['status'],
          ParamType.String,
          false,
        ),
        dataDisponibilidade: deserializeParam(
          data['data_disponibilidade'],
          ParamType.DateTime,
          false,
        ),
        horarioPortaria: deserializeParam(
          data['horario_portaria'],
          ParamType.String,
          false,
        ),
        anuncioNovo: deserializeParam(
          data['anuncio_novo'],
          ParamType.bool,
          false,
        ),
        emBreve: deserializeParam(
          data['em_breve'],
          ParamType.bool,
          false,
        ),
        baixouPreco: deserializeParam(
          data['baixou_preco'],
          ParamType.bool,
          false,
        ),
        coordenadas: deserializeParam(
          data['coordenadas'],
          ParamType.String,
          false,
        ),
        distMeters: deserializeParam(
          data['dist_meters'],
          ParamType.double,
          false,
        ),
        total: deserializeParam(
          data['total'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'QuitinetesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is QuitinetesStruct &&
        id == other.id &&
        tipo == other.tipo &&
        descricao == other.descricao &&
        endereco == other.endereco &&
        numero == other.numero &&
        complemento == other.complemento &&
        bairro == other.bairro &&
        cidade == other.cidade &&
        estado == other.estado &&
        pontoReferencia == other.pontoReferencia &&
        andar == other.andar &&
        metrosQuadrados == other.metrosQuadrados &&
        qntQuartos == other.qntQuartos &&
        qntSuites == other.qntSuites &&
        qntBanheiros == other.qntBanheiros &&
        qntVagas == other.qntVagas &&
        aceitaPet == other.aceitaPet &&
        mobilia == other.mobilia &&
        valorAluguel == other.valorAluguel &&
        valorEnergia == other.valorEnergia &&
        valorAgua == other.valorAgua &&
        valorInternet == other.valorInternet &&
        status == other.status &&
        dataDisponibilidade == other.dataDisponibilidade &&
        horarioPortaria == other.horarioPortaria &&
        anuncioNovo == other.anuncioNovo &&
        emBreve == other.emBreve &&
        baixouPreco == other.baixouPreco &&
        coordenadas == other.coordenadas &&
        distMeters == other.distMeters &&
        total == other.total;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        tipo,
        descricao,
        endereco,
        numero,
        complemento,
        bairro,
        cidade,
        estado,
        pontoReferencia,
        andar,
        metrosQuadrados,
        qntQuartos,
        qntSuites,
        qntBanheiros,
        qntVagas,
        aceitaPet,
        mobilia,
        valorAluguel,
        valorEnergia,
        valorAgua,
        valorInternet,
        status,
        dataDisponibilidade,
        horarioPortaria,
        anuncioNovo,
        emBreve,
        baixouPreco,
        coordenadas,
        distMeters,
        total
      ]);
}

QuitinetesStruct createQuitinetesStruct({
  int? id,
  String? tipo,
  String? descricao,
  String? endereco,
  String? numero,
  String? complemento,
  String? bairro,
  int? cidade,
  String? estado,
  String? pontoReferencia,
  String? andar,
  double? metrosQuadrados,
  int? qntQuartos,
  int? qntSuites,
  int? qntBanheiros,
  int? qntVagas,
  bool? aceitaPet,
  bool? mobilia,
  double? valorAluguel,
  double? valorEnergia,
  double? valorAgua,
  double? valorInternet,
  String? status,
  DateTime? dataDisponibilidade,
  String? horarioPortaria,
  bool? anuncioNovo,
  bool? emBreve,
  bool? baixouPreco,
  String? coordenadas,
  double? distMeters,
  double? total,
}) =>
    QuitinetesStruct(
      id: id,
      tipo: tipo,
      descricao: descricao,
      endereco: endereco,
      numero: numero,
      complemento: complemento,
      bairro: bairro,
      cidade: cidade,
      estado: estado,
      pontoReferencia: pontoReferencia,
      andar: andar,
      metrosQuadrados: metrosQuadrados,
      qntQuartos: qntQuartos,
      qntSuites: qntSuites,
      qntBanheiros: qntBanheiros,
      qntVagas: qntVagas,
      aceitaPet: aceitaPet,
      mobilia: mobilia,
      valorAluguel: valorAluguel,
      valorEnergia: valorEnergia,
      valorAgua: valorAgua,
      valorInternet: valorInternet,
      status: status,
      dataDisponibilidade: dataDisponibilidade,
      horarioPortaria: horarioPortaria,
      anuncioNovo: anuncioNovo,
      emBreve: emBreve,
      baixouPreco: baixouPreco,
      coordenadas: coordenadas,
      distMeters: distMeters,
      total: total,
    );

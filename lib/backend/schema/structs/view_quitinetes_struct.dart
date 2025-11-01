// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ViewQuitinetesStruct extends BaseStruct {
  ViewQuitinetesStruct({
    int? quitineteId,
    String? tipo,
    double? metrosQuadrados,
    int? qntQuartos,
    int? qntBanheiros,
    int? qntVagas,
    String? endereco,
    bool? aceitaPet,
    String? mobilia,
    String? coordenadas,
    PointStruct? point,
    String? bairro,
    int? bairroId,
    String? cidade,
    int? cidadeId,
    int? total,
    int? valorAluguel,
    int? valorAluguelAnterior,
    int? totalAnterior,
    String? dataPublicacao,
    String? primeiraFoto,
    bool? anuncioNovo,
    bool? baixouPreco,
    bool? emBreve,
    bool? exclusivo,
    String? status,
  })  : _quitineteId = quitineteId,
        _tipo = tipo,
        _metrosQuadrados = metrosQuadrados,
        _qntQuartos = qntQuartos,
        _qntBanheiros = qntBanheiros,
        _qntVagas = qntVagas,
        _endereco = endereco,
        _aceitaPet = aceitaPet,
        _mobilia = mobilia,
        _coordenadas = coordenadas,
        _point = point,
        _bairro = bairro,
        _bairroId = bairroId,
        _cidade = cidade,
        _cidadeId = cidadeId,
        _total = total,
        _valorAluguel = valorAluguel,
        _valorAluguelAnterior = valorAluguelAnterior,
        _totalAnterior = totalAnterior,
        _dataPublicacao = dataPublicacao,
        _primeiraFoto = primeiraFoto,
        _anuncioNovo = anuncioNovo,
        _baixouPreco = baixouPreco,
        _emBreve = emBreve,
        _exclusivo = exclusivo,
        _status = status;

  // "quitinete_id" field.
  int? _quitineteId;
  int get quitineteId => _quitineteId ?? 0;
  set quitineteId(int? val) => _quitineteId = val;

  void incrementQuitineteId(int amount) => quitineteId = quitineteId + amount;

  bool hasQuitineteId() => _quitineteId != null;

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  set tipo(String? val) => _tipo = val;

  bool hasTipo() => _tipo != null;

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

  // "endereco" field.
  String? _endereco;
  String get endereco => _endereco ?? '';
  set endereco(String? val) => _endereco = val;

  bool hasEndereco() => _endereco != null;

  // "aceita_pet" field.
  bool? _aceitaPet;
  bool get aceitaPet => _aceitaPet ?? false;
  set aceitaPet(bool? val) => _aceitaPet = val;

  bool hasAceitaPet() => _aceitaPet != null;

  // "mobilia" field.
  String? _mobilia;
  String get mobilia => _mobilia ?? '';
  set mobilia(String? val) => _mobilia = val;

  bool hasMobilia() => _mobilia != null;

  // "coordenadas" field.
  String? _coordenadas;
  String get coordenadas => _coordenadas ?? '';
  set coordenadas(String? val) => _coordenadas = val;

  bool hasCoordenadas() => _coordenadas != null;

  // "point" field.
  PointStruct? _point;
  PointStruct get point => _point ?? PointStruct();
  set point(PointStruct? val) => _point = val;

  void updatePoint(Function(PointStruct) updateFn) {
    updateFn(_point ??= PointStruct());
  }

  bool hasPoint() => _point != null;

  // "bairro" field.
  String? _bairro;
  String get bairro => _bairro ?? '';
  set bairro(String? val) => _bairro = val;

  bool hasBairro() => _bairro != null;

  // "bairro_id" field.
  int? _bairroId;
  int get bairroId => _bairroId ?? 0;
  set bairroId(int? val) => _bairroId = val;

  void incrementBairroId(int amount) => bairroId = bairroId + amount;

  bool hasBairroId() => _bairroId != null;

  // "cidade" field.
  String? _cidade;
  String get cidade => _cidade ?? '';
  set cidade(String? val) => _cidade = val;

  bool hasCidade() => _cidade != null;

  // "cidade_id" field.
  int? _cidadeId;
  int get cidadeId => _cidadeId ?? 0;
  set cidadeId(int? val) => _cidadeId = val;

  void incrementCidadeId(int amount) => cidadeId = cidadeId + amount;

  bool hasCidadeId() => _cidadeId != null;

  // "total" field.
  int? _total;
  int get total => _total ?? 0;
  set total(int? val) => _total = val;

  void incrementTotal(int amount) => total = total + amount;

  bool hasTotal() => _total != null;

  // "valor_aluguel" field.
  int? _valorAluguel;
  int get valorAluguel => _valorAluguel ?? 0;
  set valorAluguel(int? val) => _valorAluguel = val;

  void incrementValorAluguel(int amount) =>
      valorAluguel = valorAluguel + amount;

  bool hasValorAluguel() => _valorAluguel != null;

  // "valor_aluguel_anterior" field.
  int? _valorAluguelAnterior;
  int get valorAluguelAnterior => _valorAluguelAnterior ?? 0;
  set valorAluguelAnterior(int? val) => _valorAluguelAnterior = val;

  void incrementValorAluguelAnterior(int amount) =>
      valorAluguelAnterior = valorAluguelAnterior + amount;

  bool hasValorAluguelAnterior() => _valorAluguelAnterior != null;

  // "total_anterior" field.
  int? _totalAnterior;
  int get totalAnterior => _totalAnterior ?? 0;
  set totalAnterior(int? val) => _totalAnterior = val;

  void incrementTotalAnterior(int amount) =>
      totalAnterior = totalAnterior + amount;

  bool hasTotalAnterior() => _totalAnterior != null;

  // "data_publicacao" field.
  String? _dataPublicacao;
  String get dataPublicacao => _dataPublicacao ?? '';
  set dataPublicacao(String? val) => _dataPublicacao = val;

  bool hasDataPublicacao() => _dataPublicacao != null;

  // "primeira_foto" field.
  String? _primeiraFoto;
  String get primeiraFoto => _primeiraFoto ?? '';
  set primeiraFoto(String? val) => _primeiraFoto = val;

  bool hasPrimeiraFoto() => _primeiraFoto != null;

  // "anuncio_novo" field.
  bool? _anuncioNovo;
  bool get anuncioNovo => _anuncioNovo ?? false;
  set anuncioNovo(bool? val) => _anuncioNovo = val;

  bool hasAnuncioNovo() => _anuncioNovo != null;

  // "baixou_preco" field.
  bool? _baixouPreco;
  bool get baixouPreco => _baixouPreco ?? false;
  set baixouPreco(bool? val) => _baixouPreco = val;

  bool hasBaixouPreco() => _baixouPreco != null;

  // "em_breve" field.
  bool? _emBreve;
  bool get emBreve => _emBreve ?? false;
  set emBreve(bool? val) => _emBreve = val;

  bool hasEmBreve() => _emBreve != null;

  // "exclusivo" field.
  bool? _exclusivo;
  bool get exclusivo => _exclusivo ?? false;
  set exclusivo(bool? val) => _exclusivo = val;

  bool hasExclusivo() => _exclusivo != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  static ViewQuitinetesStruct fromMap(Map<String, dynamic> data) =>
      ViewQuitinetesStruct(
        quitineteId: castToType<int>(data['quitinete_id']),
        tipo: data['tipo'] as String?,
        metrosQuadrados: castToType<double>(data['metros_quadrados']),
        qntQuartos: castToType<int>(data['qnt_quartos']),
        qntBanheiros: castToType<int>(data['qnt_banheiros']),
        qntVagas: castToType<int>(data['qnt_vagas']),
        endereco: data['endereco'] as String?,
        aceitaPet: data['aceita_pet'] as bool?,
        mobilia: data['mobilia'] as String?,
        coordenadas: data['coordenadas'] as String?,
        point: data['point'] is PointStruct
            ? data['point']
            : PointStruct.maybeFromMap(data['point']),
        bairro: data['bairro'] as String?,
        bairroId: castToType<int>(data['bairro_id']),
        cidade: data['cidade'] as String?,
        cidadeId: castToType<int>(data['cidade_id']),
        total: castToType<int>(data['total']),
        valorAluguel: castToType<int>(data['valor_aluguel']),
        valorAluguelAnterior: castToType<int>(data['valor_aluguel_anterior']),
        totalAnterior: castToType<int>(data['total_anterior']),
        dataPublicacao: data['data_publicacao'] as String?,
        primeiraFoto: data['primeira_foto'] as String?,
        anuncioNovo: data['anuncio_novo'] as bool?,
        baixouPreco: data['baixou_preco'] as bool?,
        emBreve: data['em_breve'] as bool?,
        exclusivo: data['exclusivo'] as bool?,
        status: data['status'] as String?,
      );

  static ViewQuitinetesStruct? maybeFromMap(dynamic data) => data is Map
      ? ViewQuitinetesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'quitinete_id': _quitineteId,
        'tipo': _tipo,
        'metros_quadrados': _metrosQuadrados,
        'qnt_quartos': _qntQuartos,
        'qnt_banheiros': _qntBanheiros,
        'qnt_vagas': _qntVagas,
        'endereco': _endereco,
        'aceita_pet': _aceitaPet,
        'mobilia': _mobilia,
        'coordenadas': _coordenadas,
        'point': _point?.toMap(),
        'bairro': _bairro,
        'bairro_id': _bairroId,
        'cidade': _cidade,
        'cidade_id': _cidadeId,
        'total': _total,
        'valor_aluguel': _valorAluguel,
        'valor_aluguel_anterior': _valorAluguelAnterior,
        'total_anterior': _totalAnterior,
        'data_publicacao': _dataPublicacao,
        'primeira_foto': _primeiraFoto,
        'anuncio_novo': _anuncioNovo,
        'baixou_preco': _baixouPreco,
        'em_breve': _emBreve,
        'exclusivo': _exclusivo,
        'status': _status,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'quitinete_id': serializeParam(
          _quitineteId,
          ParamType.int,
        ),
        'tipo': serializeParam(
          _tipo,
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
        'qnt_banheiros': serializeParam(
          _qntBanheiros,
          ParamType.int,
        ),
        'qnt_vagas': serializeParam(
          _qntVagas,
          ParamType.int,
        ),
        'endereco': serializeParam(
          _endereco,
          ParamType.String,
        ),
        'aceita_pet': serializeParam(
          _aceitaPet,
          ParamType.bool,
        ),
        'mobilia': serializeParam(
          _mobilia,
          ParamType.String,
        ),
        'coordenadas': serializeParam(
          _coordenadas,
          ParamType.String,
        ),
        'point': serializeParam(
          _point,
          ParamType.DataStruct,
        ),
        'bairro': serializeParam(
          _bairro,
          ParamType.String,
        ),
        'bairro_id': serializeParam(
          _bairroId,
          ParamType.int,
        ),
        'cidade': serializeParam(
          _cidade,
          ParamType.String,
        ),
        'cidade_id': serializeParam(
          _cidadeId,
          ParamType.int,
        ),
        'total': serializeParam(
          _total,
          ParamType.int,
        ),
        'valor_aluguel': serializeParam(
          _valorAluguel,
          ParamType.int,
        ),
        'valor_aluguel_anterior': serializeParam(
          _valorAluguelAnterior,
          ParamType.int,
        ),
        'total_anterior': serializeParam(
          _totalAnterior,
          ParamType.int,
        ),
        'data_publicacao': serializeParam(
          _dataPublicacao,
          ParamType.String,
        ),
        'primeira_foto': serializeParam(
          _primeiraFoto,
          ParamType.String,
        ),
        'anuncio_novo': serializeParam(
          _anuncioNovo,
          ParamType.bool,
        ),
        'baixou_preco': serializeParam(
          _baixouPreco,
          ParamType.bool,
        ),
        'em_breve': serializeParam(
          _emBreve,
          ParamType.bool,
        ),
        'exclusivo': serializeParam(
          _exclusivo,
          ParamType.bool,
        ),
        'status': serializeParam(
          _status,
          ParamType.String,
        ),
      }.withoutNulls;

  static ViewQuitinetesStruct fromSerializableMap(Map<String, dynamic> data) =>
      ViewQuitinetesStruct(
        quitineteId: deserializeParam(
          data['quitinete_id'],
          ParamType.int,
          false,
        ),
        tipo: deserializeParam(
          data['tipo'],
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
        endereco: deserializeParam(
          data['endereco'],
          ParamType.String,
          false,
        ),
        aceitaPet: deserializeParam(
          data['aceita_pet'],
          ParamType.bool,
          false,
        ),
        mobilia: deserializeParam(
          data['mobilia'],
          ParamType.String,
          false,
        ),
        coordenadas: deserializeParam(
          data['coordenadas'],
          ParamType.String,
          false,
        ),
        point: deserializeStructParam(
          data['point'],
          ParamType.DataStruct,
          false,
          structBuilder: PointStruct.fromSerializableMap,
        ),
        bairro: deserializeParam(
          data['bairro'],
          ParamType.String,
          false,
        ),
        bairroId: deserializeParam(
          data['bairro_id'],
          ParamType.int,
          false,
        ),
        cidade: deserializeParam(
          data['cidade'],
          ParamType.String,
          false,
        ),
        cidadeId: deserializeParam(
          data['cidade_id'],
          ParamType.int,
          false,
        ),
        total: deserializeParam(
          data['total'],
          ParamType.int,
          false,
        ),
        valorAluguel: deserializeParam(
          data['valor_aluguel'],
          ParamType.int,
          false,
        ),
        valorAluguelAnterior: deserializeParam(
          data['valor_aluguel_anterior'],
          ParamType.int,
          false,
        ),
        totalAnterior: deserializeParam(
          data['total_anterior'],
          ParamType.int,
          false,
        ),
        dataPublicacao: deserializeParam(
          data['data_publicacao'],
          ParamType.String,
          false,
        ),
        primeiraFoto: deserializeParam(
          data['primeira_foto'],
          ParamType.String,
          false,
        ),
        anuncioNovo: deserializeParam(
          data['anuncio_novo'],
          ParamType.bool,
          false,
        ),
        baixouPreco: deserializeParam(
          data['baixou_preco'],
          ParamType.bool,
          false,
        ),
        emBreve: deserializeParam(
          data['em_breve'],
          ParamType.bool,
          false,
        ),
        exclusivo: deserializeParam(
          data['exclusivo'],
          ParamType.bool,
          false,
        ),
        status: deserializeParam(
          data['status'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ViewQuitinetesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ViewQuitinetesStruct &&
        quitineteId == other.quitineteId &&
        tipo == other.tipo &&
        metrosQuadrados == other.metrosQuadrados &&
        qntQuartos == other.qntQuartos &&
        qntBanheiros == other.qntBanheiros &&
        qntVagas == other.qntVagas &&
        endereco == other.endereco &&
        aceitaPet == other.aceitaPet &&
        mobilia == other.mobilia &&
        coordenadas == other.coordenadas &&
        point == other.point &&
        bairro == other.bairro &&
        bairroId == other.bairroId &&
        cidade == other.cidade &&
        cidadeId == other.cidadeId &&
        total == other.total &&
        valorAluguel == other.valorAluguel &&
        valorAluguelAnterior == other.valorAluguelAnterior &&
        totalAnterior == other.totalAnterior &&
        dataPublicacao == other.dataPublicacao &&
        primeiraFoto == other.primeiraFoto &&
        anuncioNovo == other.anuncioNovo &&
        baixouPreco == other.baixouPreco &&
        emBreve == other.emBreve &&
        exclusivo == other.exclusivo &&
        status == other.status;
  }

  @override
  int get hashCode => const ListEquality().hash([
        quitineteId,
        tipo,
        metrosQuadrados,
        qntQuartos,
        qntBanheiros,
        qntVagas,
        endereco,
        aceitaPet,
        mobilia,
        coordenadas,
        point,
        bairro,
        bairroId,
        cidade,
        cidadeId,
        total,
        valorAluguel,
        valorAluguelAnterior,
        totalAnterior,
        dataPublicacao,
        primeiraFoto,
        anuncioNovo,
        baixouPreco,
        emBreve,
        exclusivo,
        status
      ]);
}

ViewQuitinetesStruct createViewQuitinetesStruct({
  int? quitineteId,
  String? tipo,
  double? metrosQuadrados,
  int? qntQuartos,
  int? qntBanheiros,
  int? qntVagas,
  String? endereco,
  bool? aceitaPet,
  String? mobilia,
  String? coordenadas,
  PointStruct? point,
  String? bairro,
  int? bairroId,
  String? cidade,
  int? cidadeId,
  int? total,
  int? valorAluguel,
  int? valorAluguelAnterior,
  int? totalAnterior,
  String? dataPublicacao,
  String? primeiraFoto,
  bool? anuncioNovo,
  bool? baixouPreco,
  bool? emBreve,
  bool? exclusivo,
  String? status,
}) =>
    ViewQuitinetesStruct(
      quitineteId: quitineteId,
      tipo: tipo,
      metrosQuadrados: metrosQuadrados,
      qntQuartos: qntQuartos,
      qntBanheiros: qntBanheiros,
      qntVagas: qntVagas,
      endereco: endereco,
      aceitaPet: aceitaPet,
      mobilia: mobilia,
      coordenadas: coordenadas,
      point: point ?? PointStruct(),
      bairro: bairro,
      bairroId: bairroId,
      cidade: cidade,
      cidadeId: cidadeId,
      total: total,
      valorAluguel: valorAluguel,
      valorAluguelAnterior: valorAluguelAnterior,
      totalAnterior: totalAnterior,
      dataPublicacao: dataPublicacao,
      primeiraFoto: primeiraFoto,
      anuncioNovo: anuncioNovo,
      baixouPreco: baixouPreco,
      emBreve: emBreve,
      exclusivo: exclusivo,
      status: status,
    );

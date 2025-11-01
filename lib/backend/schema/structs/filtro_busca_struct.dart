// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FiltroBuscaStruct extends BaseStruct {
  FiltroBuscaStruct({
    List<String>? tipo,
    double? valorAluguelMax,
    double? valorAluguelMin,
    double? valorTotalMax,
    double? valorTotalMin,
    String? tipoValor,
    int? quartosMax,
    int? quartosMin,
    int? suitesMax,
    int? suitesMin,
    int? banheirosMax,
    int? banheirosMin,
    int? vagasMax,
    int? vagasMin,
    double? metrosQuadradosMax,
    double? metrosQuadradosMin,
    List<int>? bairrosSelecionados,
    bool? aceitaPet,
    bool? temMobilia,
    bool? temPiscina,
    bool? temChurrasqueira,
    bool? temAreaServico,
    bool? temAreaVerde,
    bool? internetInclusa,
    bool? aguaInclusa,
    bool? energiaInclusa,
    bool? exclusivo,
  })  : _tipo = tipo,
        _valorAluguelMax = valorAluguelMax,
        _valorAluguelMin = valorAluguelMin,
        _valorTotalMax = valorTotalMax,
        _valorTotalMin = valorTotalMin,
        _tipoValor = tipoValor,
        _quartosMax = quartosMax,
        _quartosMin = quartosMin,
        _suitesMax = suitesMax,
        _suitesMin = suitesMin,
        _banheirosMax = banheirosMax,
        _banheirosMin = banheirosMin,
        _vagasMax = vagasMax,
        _vagasMin = vagasMin,
        _metrosQuadradosMax = metrosQuadradosMax,
        _metrosQuadradosMin = metrosQuadradosMin,
        _bairrosSelecionados = bairrosSelecionados,
        _aceitaPet = aceitaPet,
        _temMobilia = temMobilia,
        _temPiscina = temPiscina,
        _temChurrasqueira = temChurrasqueira,
        _temAreaServico = temAreaServico,
        _temAreaVerde = temAreaVerde,
        _internetInclusa = internetInclusa,
        _aguaInclusa = aguaInclusa,
        _energiaInclusa = energiaInclusa,
        _exclusivo = exclusivo;

  // "tipo" field.
  List<String>? _tipo;
  List<String> get tipo => _tipo ?? const [];
  set tipo(List<String>? val) => _tipo = val;

  void updateTipo(Function(List<String>) updateFn) {
    updateFn(_tipo ??= []);
  }

  bool hasTipo() => _tipo != null;

  // "valor_aluguel_max" field.
  double? _valorAluguelMax;
  double get valorAluguelMax => _valorAluguelMax ?? 0.0;
  set valorAluguelMax(double? val) => _valorAluguelMax = val;

  void incrementValorAluguelMax(double amount) =>
      valorAluguelMax = valorAluguelMax + amount;

  bool hasValorAluguelMax() => _valorAluguelMax != null;

  // "valor_aluguel_min" field.
  double? _valorAluguelMin;
  double get valorAluguelMin => _valorAluguelMin ?? 0.0;
  set valorAluguelMin(double? val) => _valorAluguelMin = val;

  void incrementValorAluguelMin(double amount) =>
      valorAluguelMin = valorAluguelMin + amount;

  bool hasValorAluguelMin() => _valorAluguelMin != null;

  // "valor_total_max" field.
  double? _valorTotalMax;
  double get valorTotalMax => _valorTotalMax ?? 0.0;
  set valorTotalMax(double? val) => _valorTotalMax = val;

  void incrementValorTotalMax(double amount) =>
      valorTotalMax = valorTotalMax + amount;

  bool hasValorTotalMax() => _valorTotalMax != null;

  // "valor_total_min" field.
  double? _valorTotalMin;
  double get valorTotalMin => _valorTotalMin ?? 0.0;
  set valorTotalMin(double? val) => _valorTotalMin = val;

  void incrementValorTotalMin(double amount) =>
      valorTotalMin = valorTotalMin + amount;

  bool hasValorTotalMin() => _valorTotalMin != null;

  // "tipo_valor" field.
  String? _tipoValor;
  String get tipoValor => _tipoValor ?? '';
  set tipoValor(String? val) => _tipoValor = val;

  bool hasTipoValor() => _tipoValor != null;

  // "quartos_max" field.
  int? _quartosMax;
  int get quartosMax => _quartosMax ?? 0;
  set quartosMax(int? val) => _quartosMax = val;

  void incrementQuartosMax(int amount) => quartosMax = quartosMax + amount;

  bool hasQuartosMax() => _quartosMax != null;

  // "quartos_min" field.
  int? _quartosMin;
  int get quartosMin => _quartosMin ?? 0;
  set quartosMin(int? val) => _quartosMin = val;

  void incrementQuartosMin(int amount) => quartosMin = quartosMin + amount;

  bool hasQuartosMin() => _quartosMin != null;

  // "suites_max" field.
  int? _suitesMax;
  int get suitesMax => _suitesMax ?? 0;
  set suitesMax(int? val) => _suitesMax = val;

  void incrementSuitesMax(int amount) => suitesMax = suitesMax + amount;

  bool hasSuitesMax() => _suitesMax != null;

  // "suites_min" field.
  int? _suitesMin;
  int get suitesMin => _suitesMin ?? 0;
  set suitesMin(int? val) => _suitesMin = val;

  void incrementSuitesMin(int amount) => suitesMin = suitesMin + amount;

  bool hasSuitesMin() => _suitesMin != null;

  // "banheiros_max" field.
  int? _banheirosMax;
  int get banheirosMax => _banheirosMax ?? 0;
  set banheirosMax(int? val) => _banheirosMax = val;

  void incrementBanheirosMax(int amount) =>
      banheirosMax = banheirosMax + amount;

  bool hasBanheirosMax() => _banheirosMax != null;

  // "banheiros_min" field.
  int? _banheirosMin;
  int get banheirosMin => _banheirosMin ?? 0;
  set banheirosMin(int? val) => _banheirosMin = val;

  void incrementBanheirosMin(int amount) =>
      banheirosMin = banheirosMin + amount;

  bool hasBanheirosMin() => _banheirosMin != null;

  // "vagas_max" field.
  int? _vagasMax;
  int get vagasMax => _vagasMax ?? 0;
  set vagasMax(int? val) => _vagasMax = val;

  void incrementVagasMax(int amount) => vagasMax = vagasMax + amount;

  bool hasVagasMax() => _vagasMax != null;

  // "vagas_min" field.
  int? _vagasMin;
  int get vagasMin => _vagasMin ?? 0;
  set vagasMin(int? val) => _vagasMin = val;

  void incrementVagasMin(int amount) => vagasMin = vagasMin + amount;

  bool hasVagasMin() => _vagasMin != null;

  // "metros_quadrados_max" field.
  double? _metrosQuadradosMax;
  double get metrosQuadradosMax => _metrosQuadradosMax ?? 0.0;
  set metrosQuadradosMax(double? val) => _metrosQuadradosMax = val;

  void incrementMetrosQuadradosMax(double amount) =>
      metrosQuadradosMax = metrosQuadradosMax + amount;

  bool hasMetrosQuadradosMax() => _metrosQuadradosMax != null;

  // "metros_quadrados_min" field.
  double? _metrosQuadradosMin;
  double get metrosQuadradosMin => _metrosQuadradosMin ?? 0.0;
  set metrosQuadradosMin(double? val) => _metrosQuadradosMin = val;

  void incrementMetrosQuadradosMin(double amount) =>
      metrosQuadradosMin = metrosQuadradosMin + amount;

  bool hasMetrosQuadradosMin() => _metrosQuadradosMin != null;

  // "bairros_selecionados" field.
  List<int>? _bairrosSelecionados;
  List<int> get bairrosSelecionados => _bairrosSelecionados ?? const [];
  set bairrosSelecionados(List<int>? val) => _bairrosSelecionados = val;

  void updateBairrosSelecionados(Function(List<int>) updateFn) {
    updateFn(_bairrosSelecionados ??= []);
  }

  bool hasBairrosSelecionados() => _bairrosSelecionados != null;

  // "aceita_pet" field.
  bool? _aceitaPet;
  bool get aceitaPet => _aceitaPet ?? false;
  set aceitaPet(bool? val) => _aceitaPet = val;

  bool hasAceitaPet() => _aceitaPet != null;

  // "tem_mobilia" field.
  bool? _temMobilia;
  bool get temMobilia => _temMobilia ?? false;
  set temMobilia(bool? val) => _temMobilia = val;

  bool hasTemMobilia() => _temMobilia != null;

  // "tem_piscina" field.
  bool? _temPiscina;
  bool get temPiscina => _temPiscina ?? false;
  set temPiscina(bool? val) => _temPiscina = val;

  bool hasTemPiscina() => _temPiscina != null;

  // "tem_churrasqueira" field.
  bool? _temChurrasqueira;
  bool get temChurrasqueira => _temChurrasqueira ?? false;
  set temChurrasqueira(bool? val) => _temChurrasqueira = val;

  bool hasTemChurrasqueira() => _temChurrasqueira != null;

  // "tem_area_servico" field.
  bool? _temAreaServico;
  bool get temAreaServico => _temAreaServico ?? false;
  set temAreaServico(bool? val) => _temAreaServico = val;

  bool hasTemAreaServico() => _temAreaServico != null;

  // "tem_area_verde" field.
  bool? _temAreaVerde;
  bool get temAreaVerde => _temAreaVerde ?? false;
  set temAreaVerde(bool? val) => _temAreaVerde = val;

  bool hasTemAreaVerde() => _temAreaVerde != null;

  // "internet_inclusa" field.
  bool? _internetInclusa;
  bool get internetInclusa => _internetInclusa ?? false;
  set internetInclusa(bool? val) => _internetInclusa = val;

  bool hasInternetInclusa() => _internetInclusa != null;

  // "agua_inclusa" field.
  bool? _aguaInclusa;
  bool get aguaInclusa => _aguaInclusa ?? false;
  set aguaInclusa(bool? val) => _aguaInclusa = val;

  bool hasAguaInclusa() => _aguaInclusa != null;

  // "energia_inclusa" field.
  bool? _energiaInclusa;
  bool get energiaInclusa => _energiaInclusa ?? false;
  set energiaInclusa(bool? val) => _energiaInclusa = val;

  bool hasEnergiaInclusa() => _energiaInclusa != null;

  // "exclusivo" field.
  bool? _exclusivo;
  bool get exclusivo => _exclusivo ?? false;
  set exclusivo(bool? val) => _exclusivo = val;

  bool hasExclusivo() => _exclusivo != null;

  static FiltroBuscaStruct fromMap(Map<String, dynamic> data) =>
      FiltroBuscaStruct(
        tipo: getDataList(data['tipo']),
        valorAluguelMax: castToType<double>(data['valor_aluguel_max']),
        valorAluguelMin: castToType<double>(data['valor_aluguel_min']),
        valorTotalMax: castToType<double>(data['valor_total_max']),
        valorTotalMin: castToType<double>(data['valor_total_min']),
        tipoValor: data['tipo_valor'] as String?,
        quartosMax: castToType<int>(data['quartos_max']),
        quartosMin: castToType<int>(data['quartos_min']),
        suitesMax: castToType<int>(data['suites_max']),
        suitesMin: castToType<int>(data['suites_min']),
        banheirosMax: castToType<int>(data['banheiros_max']),
        banheirosMin: castToType<int>(data['banheiros_min']),
        vagasMax: castToType<int>(data['vagas_max']),
        vagasMin: castToType<int>(data['vagas_min']),
        metrosQuadradosMax: castToType<double>(data['metros_quadrados_max']),
        metrosQuadradosMin: castToType<double>(data['metros_quadrados_min']),
        bairrosSelecionados: getDataList(data['bairros_selecionados']),
        aceitaPet: data['aceita_pet'] as bool?,
        temMobilia: data['tem_mobilia'] as bool?,
        temPiscina: data['tem_piscina'] as bool?,
        temChurrasqueira: data['tem_churrasqueira'] as bool?,
        temAreaServico: data['tem_area_servico'] as bool?,
        temAreaVerde: data['tem_area_verde'] as bool?,
        internetInclusa: data['internet_inclusa'] as bool?,
        aguaInclusa: data['agua_inclusa'] as bool?,
        energiaInclusa: data['energia_inclusa'] as bool?,
        exclusivo: data['exclusivo'] as bool?,
      );

  static FiltroBuscaStruct? maybeFromMap(dynamic data) => data is Map
      ? FiltroBuscaStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'tipo': _tipo,
        'valor_aluguel_max': _valorAluguelMax,
        'valor_aluguel_min': _valorAluguelMin,
        'valor_total_max': _valorTotalMax,
        'valor_total_min': _valorTotalMin,
        'tipo_valor': _tipoValor,
        'quartos_max': _quartosMax,
        'quartos_min': _quartosMin,
        'suites_max': _suitesMax,
        'suites_min': _suitesMin,
        'banheiros_max': _banheirosMax,
        'banheiros_min': _banheirosMin,
        'vagas_max': _vagasMax,
        'vagas_min': _vagasMin,
        'metros_quadrados_max': _metrosQuadradosMax,
        'metros_quadrados_min': _metrosQuadradosMin,
        'bairros_selecionados': _bairrosSelecionados,
        'aceita_pet': _aceitaPet,
        'tem_mobilia': _temMobilia,
        'tem_piscina': _temPiscina,
        'tem_churrasqueira': _temChurrasqueira,
        'tem_area_servico': _temAreaServico,
        'tem_area_verde': _temAreaVerde,
        'internet_inclusa': _internetInclusa,
        'agua_inclusa': _aguaInclusa,
        'energia_inclusa': _energiaInclusa,
        'exclusivo': _exclusivo,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'tipo': serializeParam(
          _tipo,
          ParamType.String,
          isList: true,
        ),
        'valor_aluguel_max': serializeParam(
          _valorAluguelMax,
          ParamType.double,
        ),
        'valor_aluguel_min': serializeParam(
          _valorAluguelMin,
          ParamType.double,
        ),
        'valor_total_max': serializeParam(
          _valorTotalMax,
          ParamType.double,
        ),
        'valor_total_min': serializeParam(
          _valorTotalMin,
          ParamType.double,
        ),
        'tipo_valor': serializeParam(
          _tipoValor,
          ParamType.String,
        ),
        'quartos_max': serializeParam(
          _quartosMax,
          ParamType.int,
        ),
        'quartos_min': serializeParam(
          _quartosMin,
          ParamType.int,
        ),
        'suites_max': serializeParam(
          _suitesMax,
          ParamType.int,
        ),
        'suites_min': serializeParam(
          _suitesMin,
          ParamType.int,
        ),
        'banheiros_max': serializeParam(
          _banheirosMax,
          ParamType.int,
        ),
        'banheiros_min': serializeParam(
          _banheirosMin,
          ParamType.int,
        ),
        'vagas_max': serializeParam(
          _vagasMax,
          ParamType.int,
        ),
        'vagas_min': serializeParam(
          _vagasMin,
          ParamType.int,
        ),
        'metros_quadrados_max': serializeParam(
          _metrosQuadradosMax,
          ParamType.double,
        ),
        'metros_quadrados_min': serializeParam(
          _metrosQuadradosMin,
          ParamType.double,
        ),
        'bairros_selecionados': serializeParam(
          _bairrosSelecionados,
          ParamType.int,
          isList: true,
        ),
        'aceita_pet': serializeParam(
          _aceitaPet,
          ParamType.bool,
        ),
        'tem_mobilia': serializeParam(
          _temMobilia,
          ParamType.bool,
        ),
        'tem_piscina': serializeParam(
          _temPiscina,
          ParamType.bool,
        ),
        'tem_churrasqueira': serializeParam(
          _temChurrasqueira,
          ParamType.bool,
        ),
        'tem_area_servico': serializeParam(
          _temAreaServico,
          ParamType.bool,
        ),
        'tem_area_verde': serializeParam(
          _temAreaVerde,
          ParamType.bool,
        ),
        'internet_inclusa': serializeParam(
          _internetInclusa,
          ParamType.bool,
        ),
        'agua_inclusa': serializeParam(
          _aguaInclusa,
          ParamType.bool,
        ),
        'energia_inclusa': serializeParam(
          _energiaInclusa,
          ParamType.bool,
        ),
        'exclusivo': serializeParam(
          _exclusivo,
          ParamType.bool,
        ),
      }.withoutNulls;

  static FiltroBuscaStruct fromSerializableMap(Map<String, dynamic> data) =>
      FiltroBuscaStruct(
        tipo: deserializeParam<String>(
          data['tipo'],
          ParamType.String,
          true,
        ),
        valorAluguelMax: deserializeParam(
          data['valor_aluguel_max'],
          ParamType.double,
          false,
        ),
        valorAluguelMin: deserializeParam(
          data['valor_aluguel_min'],
          ParamType.double,
          false,
        ),
        valorTotalMax: deserializeParam(
          data['valor_total_max'],
          ParamType.double,
          false,
        ),
        valorTotalMin: deserializeParam(
          data['valor_total_min'],
          ParamType.double,
          false,
        ),
        tipoValor: deserializeParam(
          data['tipo_valor'],
          ParamType.String,
          false,
        ),
        quartosMax: deserializeParam(
          data['quartos_max'],
          ParamType.int,
          false,
        ),
        quartosMin: deserializeParam(
          data['quartos_min'],
          ParamType.int,
          false,
        ),
        suitesMax: deserializeParam(
          data['suites_max'],
          ParamType.int,
          false,
        ),
        suitesMin: deserializeParam(
          data['suites_min'],
          ParamType.int,
          false,
        ),
        banheirosMax: deserializeParam(
          data['banheiros_max'],
          ParamType.int,
          false,
        ),
        banheirosMin: deserializeParam(
          data['banheiros_min'],
          ParamType.int,
          false,
        ),
        vagasMax: deserializeParam(
          data['vagas_max'],
          ParamType.int,
          false,
        ),
        vagasMin: deserializeParam(
          data['vagas_min'],
          ParamType.int,
          false,
        ),
        metrosQuadradosMax: deserializeParam(
          data['metros_quadrados_max'],
          ParamType.double,
          false,
        ),
        metrosQuadradosMin: deserializeParam(
          data['metros_quadrados_min'],
          ParamType.double,
          false,
        ),
        bairrosSelecionados: deserializeParam<int>(
          data['bairros_selecionados'],
          ParamType.int,
          true,
        ),
        aceitaPet: deserializeParam(
          data['aceita_pet'],
          ParamType.bool,
          false,
        ),
        temMobilia: deserializeParam(
          data['tem_mobilia'],
          ParamType.bool,
          false,
        ),
        temPiscina: deserializeParam(
          data['tem_piscina'],
          ParamType.bool,
          false,
        ),
        temChurrasqueira: deserializeParam(
          data['tem_churrasqueira'],
          ParamType.bool,
          false,
        ),
        temAreaServico: deserializeParam(
          data['tem_area_servico'],
          ParamType.bool,
          false,
        ),
        temAreaVerde: deserializeParam(
          data['tem_area_verde'],
          ParamType.bool,
          false,
        ),
        internetInclusa: deserializeParam(
          data['internet_inclusa'],
          ParamType.bool,
          false,
        ),
        aguaInclusa: deserializeParam(
          data['agua_inclusa'],
          ParamType.bool,
          false,
        ),
        energiaInclusa: deserializeParam(
          data['energia_inclusa'],
          ParamType.bool,
          false,
        ),
        exclusivo: deserializeParam(
          data['exclusivo'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'FiltroBuscaStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is FiltroBuscaStruct &&
        listEquality.equals(tipo, other.tipo) &&
        valorAluguelMax == other.valorAluguelMax &&
        valorAluguelMin == other.valorAluguelMin &&
        valorTotalMax == other.valorTotalMax &&
        valorTotalMin == other.valorTotalMin &&
        tipoValor == other.tipoValor &&
        quartosMax == other.quartosMax &&
        quartosMin == other.quartosMin &&
        suitesMax == other.suitesMax &&
        suitesMin == other.suitesMin &&
        banheirosMax == other.banheirosMax &&
        banheirosMin == other.banheirosMin &&
        vagasMax == other.vagasMax &&
        vagasMin == other.vagasMin &&
        metrosQuadradosMax == other.metrosQuadradosMax &&
        metrosQuadradosMin == other.metrosQuadradosMin &&
        listEquality.equals(bairrosSelecionados, other.bairrosSelecionados) &&
        aceitaPet == other.aceitaPet &&
        temMobilia == other.temMobilia &&
        temPiscina == other.temPiscina &&
        temChurrasqueira == other.temChurrasqueira &&
        temAreaServico == other.temAreaServico &&
        temAreaVerde == other.temAreaVerde &&
        internetInclusa == other.internetInclusa &&
        aguaInclusa == other.aguaInclusa &&
        energiaInclusa == other.energiaInclusa &&
        exclusivo == other.exclusivo;
  }

  @override
  int get hashCode => const ListEquality().hash([
        tipo,
        valorAluguelMax,
        valorAluguelMin,
        valorTotalMax,
        valorTotalMin,
        tipoValor,
        quartosMax,
        quartosMin,
        suitesMax,
        suitesMin,
        banheirosMax,
        banheirosMin,
        vagasMax,
        vagasMin,
        metrosQuadradosMax,
        metrosQuadradosMin,
        bairrosSelecionados,
        aceitaPet,
        temMobilia,
        temPiscina,
        temChurrasqueira,
        temAreaServico,
        temAreaVerde,
        internetInclusa,
        aguaInclusa,
        energiaInclusa,
        exclusivo
      ]);
}

FiltroBuscaStruct createFiltroBuscaStruct({
  double? valorAluguelMax,
  double? valorAluguelMin,
  double? valorTotalMax,
  double? valorTotalMin,
  String? tipoValor,
  int? quartosMax,
  int? quartosMin,
  int? suitesMax,
  int? suitesMin,
  int? banheirosMax,
  int? banheirosMin,
  int? vagasMax,
  int? vagasMin,
  double? metrosQuadradosMax,
  double? metrosQuadradosMin,
  bool? aceitaPet,
  bool? temMobilia,
  bool? temPiscina,
  bool? temChurrasqueira,
  bool? temAreaServico,
  bool? temAreaVerde,
  bool? internetInclusa,
  bool? aguaInclusa,
  bool? energiaInclusa,
  bool? exclusivo,
}) =>
    FiltroBuscaStruct(
      valorAluguelMax: valorAluguelMax,
      valorAluguelMin: valorAluguelMin,
      valorTotalMax: valorTotalMax,
      valorTotalMin: valorTotalMin,
      tipoValor: tipoValor,
      quartosMax: quartosMax,
      quartosMin: quartosMin,
      suitesMax: suitesMax,
      suitesMin: suitesMin,
      banheirosMax: banheirosMax,
      banheirosMin: banheirosMin,
      vagasMax: vagasMax,
      vagasMin: vagasMin,
      metrosQuadradosMax: metrosQuadradosMax,
      metrosQuadradosMin: metrosQuadradosMin,
      aceitaPet: aceitaPet,
      temMobilia: temMobilia,
      temPiscina: temPiscina,
      temChurrasqueira: temChurrasqueira,
      temAreaServico: temAreaServico,
      temAreaVerde: temAreaVerde,
      internetInclusa: internetInclusa,
      aguaInclusa: aguaInclusa,
      energiaInclusa: energiaInclusa,
      exclusivo: exclusivo,
    );

import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      _cidadeSelecionada = await secureStorage.getInt('ff_cidadeSelecionada') ??
          _cidadeSelecionada;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  bool _sProprietario = false;
  bool get sProprietario => _sProprietario;
  set sProprietario(bool value) {
    _sProprietario = value;
  }

  bool _isSheetOpen = false;
  bool get isSheetOpen => _isSheetOpen;
  set isSheetOpen(bool value) {
    _isSheetOpen = value;
  }

  FiltroBuscaStruct _filtroBusca = FiltroBuscaStruct.fromSerializableMap(jsonDecode(
      '{\"tipo\":\"[\\\"Apartamento\\\",\\\"Casa\\\",\\\"Quitinete\\\"]\",\"valor_aluguel_max\":\"5000.0\",\"valor_aluguel_min\":\"300.0\",\"valor_total_max\":\"5000.0\",\"valor_total_min\":\"300.0\",\"tipo_valor\":\"Valor total\",\"quartos_max\":\"10\",\"quartos_min\":\"0\",\"suites_max\":\"10\",\"suites_min\":\"0\",\"banheiros_max\":\"10\",\"banheiros_min\":\"0\",\"vagas_max\":\"10\",\"vagas_min\":\"0\",\"metros_quadrados_max\":\"1000.0\",\"metros_quadrados_min\":\"20.0\",\"bairros_selecionados\":\"[]\",\"aceita_pet\":\"false\",\"exclusivo\":\"false\"}'));
  FiltroBuscaStruct get filtroBusca => _filtroBusca;
  set filtroBusca(FiltroBuscaStruct value) {
    _filtroBusca = value;
  }

  void updateFiltroBuscaStruct(Function(FiltroBuscaStruct) updateFn) {
    updateFn(_filtroBusca);
  }

  String _filtroOrdem = 'maior_valor';
  String get filtroOrdem => _filtroOrdem;
  set filtroOrdem(String value) {
    _filtroOrdem = value;
  }

  String _selectedDropdownValue = '';
  String get selectedDropdownValue => _selectedDropdownValue;
  set selectedDropdownValue(String value) {
    _selectedDropdownValue = value;
  }

  int _cidadeSelecionada = 1;
  int get cidadeSelecionada => _cidadeSelecionada;
  set cidadeSelecionada(int value) {
    _cidadeSelecionada = value;
    secureStorage.setInt('ff_cidadeSelecionada', value);
  }

  void deleteCidadeSelecionada() {
    secureStorage.delete(key: 'ff_cidadeSelecionada');
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async => (await read(key: key)) == 'true';
  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        return CsvToListConverter()
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: ListToCsvConverter().convert([value]));
}

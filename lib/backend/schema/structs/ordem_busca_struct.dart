// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OrdemBuscaStruct extends BaseStruct {
  OrdemBuscaStruct({
    String? ordem,
  }) : _ordem = ordem;

  // "ordem" field.
  String? _ordem;
  String get ordem => _ordem ?? '';
  set ordem(String? val) => _ordem = val;

  bool hasOrdem() => _ordem != null;

  static OrdemBuscaStruct fromMap(Map<String, dynamic> data) =>
      OrdemBuscaStruct(
        ordem: data['ordem'] as String?,
      );

  static OrdemBuscaStruct? maybeFromMap(dynamic data) => data is Map
      ? OrdemBuscaStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'ordem': _ordem,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'ordem': serializeParam(
          _ordem,
          ParamType.String,
        ),
      }.withoutNulls;

  static OrdemBuscaStruct fromSerializableMap(Map<String, dynamic> data) =>
      OrdemBuscaStruct(
        ordem: deserializeParam(
          data['ordem'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'OrdemBuscaStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OrdemBuscaStruct && ordem == other.ordem;
  }

  @override
  int get hashCode => const ListEquality().hash([ordem]);
}

OrdemBuscaStruct createOrdemBuscaStruct({
  String? ordem,
}) =>
    OrdemBuscaStruct(
      ordem: ordem,
    );

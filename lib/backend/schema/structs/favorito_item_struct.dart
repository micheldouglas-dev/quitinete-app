// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FavoritoItemStruct extends BaseStruct {
  FavoritoItemStruct({
    int? quitineteId,
    String? userId,
    DateTime? dataFavorito,
  })  : _quitineteId = quitineteId,
        _userId = userId,
        _dataFavorito = dataFavorito;

  // "quitineteId" field.
  int? _quitineteId;
  int get quitineteId => _quitineteId ?? 0;
  set quitineteId(int? val) => _quitineteId = val;

  void incrementQuitineteId(int amount) => quitineteId = quitineteId + amount;

  bool hasQuitineteId() => _quitineteId != null;

  // "userId" field.
  String? _userId;
  String get userId => _userId ?? '';
  set userId(String? val) => _userId = val;

  bool hasUserId() => _userId != null;

  // "dataFavorito" field.
  DateTime? _dataFavorito;
  DateTime? get dataFavorito => _dataFavorito;
  set dataFavorito(DateTime? val) => _dataFavorito = val;

  bool hasDataFavorito() => _dataFavorito != null;

  static FavoritoItemStruct fromMap(Map<String, dynamic> data) =>
      FavoritoItemStruct(
        quitineteId: castToType<int>(data['quitineteId']),
        userId: data['userId'] as String?,
        dataFavorito: data['dataFavorito'] as DateTime?,
      );

  static FavoritoItemStruct? maybeFromMap(dynamic data) => data is Map
      ? FavoritoItemStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'quitineteId': _quitineteId,
        'userId': _userId,
        'dataFavorito': _dataFavorito,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'quitineteId': serializeParam(
          _quitineteId,
          ParamType.int,
        ),
        'userId': serializeParam(
          _userId,
          ParamType.String,
        ),
        'dataFavorito': serializeParam(
          _dataFavorito,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static FavoritoItemStruct fromSerializableMap(Map<String, dynamic> data) =>
      FavoritoItemStruct(
        quitineteId: deserializeParam(
          data['quitineteId'],
          ParamType.int,
          false,
        ),
        userId: deserializeParam(
          data['userId'],
          ParamType.String,
          false,
        ),
        dataFavorito: deserializeParam(
          data['dataFavorito'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'FavoritoItemStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FavoritoItemStruct &&
        quitineteId == other.quitineteId &&
        userId == other.userId &&
        dataFavorito == other.dataFavorito;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([quitineteId, userId, dataFavorito]);
}

FavoritoItemStruct createFavoritoItemStruct({
  int? quitineteId,
  String? userId,
  DateTime? dataFavorito,
}) =>
    FavoritoItemStruct(
      quitineteId: quitineteId,
      userId: userId,
      dataFavorito: dataFavorito,
    );

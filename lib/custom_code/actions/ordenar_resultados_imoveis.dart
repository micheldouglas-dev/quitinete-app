// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<List<QuitinetesComFotoRow>> ordenarResultadosImoveis(
  List<QuitinetesComFotoRow> listaQuitinete,
  String tipoOrdenacao,
  String campoValor,
  String campoData,
  bool aceitaPet,
  bool temMobilia,
  bool temPiscina,
  bool temChurrasqueira,
  bool temAreaServico,
  bool temAreaVerde,
  bool internetInclusa,
  bool aguaInclusa,
  bool energiaInclusa,
  bool exclusivo,
) async {
  // PRIMEIRO: Aplicar filtros booleanos
  List<QuitinetesComFotoRow> imoveisFiltrados = listaQuitinete.where((imovel) {
    // Filtros booleanos normais (true = tem a característica)
    if (aceitaPet && (imovel.aceitaPet != true)) return false;
    if (temMobilia && (imovel.temMobilia != true)) return false;
    if (temPiscina && (imovel.temPiscina != true)) return false;
    if (temChurrasqueira && (imovel.temChurrasqueira != true)) return false;
    if (temAreaServico && (imovel.temAreaServico != true)) return false;
    if (temAreaVerde && (imovel.temAreaVerde != true)) return false;
    if (exclusivo && (imovel.exclusivo != true)) return false;

    // Filtros "inclusos" (true = valor deve ser > 0, ou seja, incluído no aluguel com valor especificado)
    if (internetInclusa &&
        (imovel.valorInternet == null || imovel.valorInternet == 0))
      return false;
    if (aguaInclusa && (imovel.valorAgua == null || imovel.valorAgua == 0.0))
      return false;
    if (energiaInclusa &&
        (imovel.valorEnergia == null || imovel.valorEnergia == 0.0))
      return false;

    return true; // Passou em todos os filtros
  }).toList();

  // SEGUNDO: Aplicar ordenação
  switch (tipoOrdenacao.toLowerCase()) {
    case 'menor_valor':
      imoveisFiltrados.sort((a, b) {
        double valorA = _extrairValor(a, campoValor);
        double valorB = _extrairValor(b, campoValor);
        return valorA.compareTo(valorB);
      });
      break;

    case 'maior_valor':
      imoveisFiltrados.sort((a, b) {
        double valorA = _extrairValor(a, campoValor);
        double valorB = _extrairValor(b, campoValor);
        return valorB.compareTo(valorA);
      });
      break;

    case 'mais_recente':
      imoveisFiltrados.sort((a, b) {
        DateTime dataA = _extrairData(a, campoData);
        DateTime dataB = _extrairData(b, campoData);
        return dataB.compareTo(dataA);
      });
      break;

    case 'relevante':
    default:
      // Mantém ordem original
      break;
  }

  return imoveisFiltrados;
}

// Função auxiliar para extrair valor numérico
double _extrairValor(QuitinetesComFotoRow imovel, String campo) {
  try {
    switch (campo) {
      case 'total':
        return imovel.total?.toDouble() ?? 0.0;
      case 'valor_aluguel':
        return imovel.valorAluguel?.toDouble() ?? 0.0;
      default:
        return 0.0;
    }
  } catch (e) {
    return 0.0;
  }
}

// Função auxiliar para extrair data
DateTime _extrairData(QuitinetesComFotoRow imovel, String campo) {
  try {
    switch (campo) {
      case 'data_publicacao':
        return imovel.dataPublicacao ?? DateTime(1970);
      default:
        return DateTime(1970);
    }
  } catch (e) {
    return DateTime(1970);
  }
}

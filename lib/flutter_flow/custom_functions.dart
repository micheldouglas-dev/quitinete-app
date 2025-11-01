import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/auth/supabase_auth/auth_util.dart';

List<LatLng> convertStringsToLatLngList(List<String> strings) {
  List<LatLng> latLngList = [];

  for (String s in strings) {
    final match = RegExp(r'LatLng\(lat: (.*), lng: (.*)\)').firstMatch(s);
    if (match != null) {
      double lat = double.parse(match.group(1)!);
      double lng = double.parse(match.group(2)!);
      latLngList.add(LatLng(lat, lng));
    }
  }

  return latLngList;
}

String latlngToString(LatLng latlng) {
  return latlng.toString();
}

String converterPoint(String latLngString) {
  final latLngMatch =
      RegExp(r'LatLng\(lat: (.*), lng: (.*)\)').firstMatch(latLngString);
  if (latLngMatch == null) throw FormatException("Formato inválido");

  // Captura os grupos correspondentes à latitude e longitude.
  String lat = latLngMatch.group(1)!;
  String lng = latLngMatch.group(2)!;

  // Retorna a string formatada como POINT.
  return "POINT($lng $lat)";
}

String getGreetingMessage() {
  final currentHour = DateTime.now().hour; // Obtém a hora atual
  if (currentHour >= 6 && currentHour < 12) {
    return 'Bom dia, '; // Retorna "Bom dia" para o intervalo de 06:00 às 12:00
  } else if (currentHour >= 12 && currentHour < 18) {
    return 'Boa tarde, '; // Retorna "Boa tarde" para o intervalo de 12:00 às 18:00
  } else {
    return 'Boa noite, '; // Retorna "Boa noite" para o intervalo de 18:00 às 06:00
  }
}

bool isFavoritoLista(
  int quitineteId,
  List<FavoritosRow> favoritos,
) {
  if (favoritos.isEmpty) {
    return false;
  }

  for (var favorito in favoritos) {
    if (favorito.quitineteId == quitineteId) {
      return true;
    }
  }
  return false;
}

bool isValidEmail(String email) {
  if (email == null || email.isEmpty) {
    return false;
  }

  // Expressão regular para validação de email
  final emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  return emailRegex.hasMatch(email);
}

double validarValorMinimo(
  String valorDigitado,
  double valorMaximo,
  double limiteMinimo,
  double limiteMaximo,
) {
  // Parse da string para double, se falhar retorna o limite mínimo
  double valor = double.tryParse(valorDigitado) ?? limiteMinimo;

  // Limita entre os valores definidos
  if (valor < limiteMinimo) {
    return limiteMinimo;
  }
  if (valor > limiteMaximo) {
    return limiteMaximo;
  }

  // Não pode ser maior que o valor máximo selecionado
  if (valor > valorMaximo) {
    return valorMaximo;
  }

  return valor;
}

double validarValorMaximo(
  String valorDigitado,
  double valorMinimo,
  double limiteMinimo,
  double limiteMaximo,
) {
  // Parse da string para double, se falhar retorna o limite máximo
  double valor = double.tryParse(valorDigitado) ?? limiteMaximo;

  // Limita entre os valores definidos
  if (valor < limiteMinimo) {
    return limiteMinimo;
  }
  if (valor > limiteMaximo) {
    return limiteMaximo;
  }

  // Não pode ser menor que o valor mínimo selecionado
  if (valor < valorMinimo) {
    return valorMinimo;
  }

  return valor;
}

String formatarNomesBairros(
  List<int> bairroId,
  List<BairrosStatsRow> bairroNome,
) {
  if (bairroId.isEmpty) return "Todos os bairros";

  try {
    // NOVA LÓGICA: Verificar se todos os bairros estão selecionados
    if (bairroId.length == bairroNome.length) {
      return "Todos os bairros";
    }

    // Criar Map para lookup O(1)
    Map<int, String> bairroMap = {};
    for (var bairro in bairroNome) {
      if (bairro.bairroId != null && bairro.bairroNome != null) {
        bairroMap[bairro.bairroId!] = bairro.bairroNome!;
      }
    }

    // Busca otimizada
    List<String> nomes =
        bairroId.map((id) => bairroMap[id] ?? "Bairro $id").toList();

    // Retorno baseado na quantidade
    switch (nomes.length) {
      case 1:
        return nomes[0];
      case 2:
        return "${nomes[0]} e ${nomes[1]}";
      default:
        return "${nomes.length} bairros selecionados";
    }
  } catch (e) {
    return "${bairroId.length} bairros selecionados";
  }
}

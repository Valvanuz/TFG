import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

DateTime sumarDias(
  DateTime fechaBase,
  int dias,
) {
  return fechaBase.add(Duration(days: dias));
}

String mastitisNivelATexto(int? nivel) {
  switch (nivel) {
    case 0:
      return 'SANO';
    case 1:
      return 'LEVE';
    case 2:
      return 'MODERADO';
    case 3:
      return 'GRAVE';
    case 4:
      return 'PERDIDO';
    default:
      return '—';
  }
}

Color mastitisNivelAColor(int? nivel) {
  switch (nivel) {
    case 0:
      return const Color(0xFF2E7D32); // Verde
    case 1:
      return const Color(0xFFFBC02D); // Amarillo
    case 2:
      return const Color(0xFFFB8C00); // Naranja
    case 3:
      return const Color(0xFFC62828); // Rojo
    case 4:
      return const Color(0xFF757575); // Gris
    default:
      return const Color(0xFF9E9E9E); // Gris claro
  }
}

String getPendiente(String crotal) {
  return crotal.substring(crotal.length - 4);
}

String? limpiaCrotal(String? crotal) {
  if (crotal == null) return "";

  //Pongo texto en mayúsculas
  String texto = crotal.toUpperCase();

  // Busco patrón ES + números aunque estén separados o tengan saltos de línea
  final RegExp crotalExp = RegExp(r'ES\s*\d{8}\s*\d{4}');
  final match =
      crotalExp.firstMatch(texto); //Me quedo con la primera coincidencia

  if (match != null) {
    String crotalEncontrado = match.group(0)!;

    // Quitar espacios, saltos, etc
    crotalEncontrado = crotalEncontrado.replaceAll(RegExp(r'\s+'), '');
    return crotalEncontrado;
  }

  return "";
}

dynamic extraerDatosDAIF(String texto) {
  texto = texto.toUpperCase();
  final Map<String, dynamic> datos = {};

  // CROTAL (ES + 12 dígitos)
  final RegExp crotalExp =
      RegExp(r'N[ÚU]MERO\s*DE\s*IDENTIFICACI[ÓO]N\s*[\n\r\s]*?(ES\d{12})');
  final Match? crotalMatch = crotalExp.firstMatch(texto);
  if (crotalMatch != null) {
    datos['crotal'] = crotalMatch.group(1);
  }

  // FECHA DE NACIMIENTO
  final RegExp fechaNacExp = RegExp(
    r'FECHA\s*DE\s*NACIMIENTO\s*[:\-]?\s*(\d{2}[-/]\d{2}[-/]\d{4})',
  );
  final Match? fechaNacMatch = fechaNacExp.firstMatch(texto);

  if (fechaNacMatch != null) {
    final String fechaStr = fechaNacMatch.group(1)!;
    datos['fechaNacimientoTexto'] = fechaStr;

    // Convertir a DateTime (acepta 05-01-2026 o 05/01/2026)
    final normalizada = fechaStr.replaceAll('-', '/');
    try {
      final parte = normalizada.split('/');
      final dia = int.parse(parte[0]);
      final mes = int.parse(parte[1]);
      final anho = int.parse(parte[2]);
      datos['fechaNacimiento'] = DateTime(anho, mes, dia);
    } catch (_) {}
  }
  // SEXO
  if (texto.contains('SEXO') && texto.contains('HEMBRA')) {
    datos['sexo'] = 'Hembra';
  } else if (texto.contains('SEXO') && texto.contains('MACHO')) {
    datos['sexo'] = 'Macho';
  }

  // RAZA
  final RegExp razaExp = RegExp(
    r'RAZA\s*[:\-]?\s*([A-ZÁÉÍÓÚÜÑ ]+?)(?=\s*(?:PAIS|PAÍS)\b|\n|\r|$)',
  );
  final Match? razaMatch = razaExp.firstMatch(texto);
  if (razaMatch != null) {
    datos['raza'] = razaMatch.group(1)!.trim();
  }

  // MADRE
  final RegExp crotalMadreExp = RegExp(
    r'C[ÓO]DIGO\s*DE\s*LA\s*MADRE\s*[:\-]?\s*[\n\r\s]*?(ES\d{12})',
  );
  final Match? crotalMadreMatch = crotalMadreExp.firstMatch(texto);
  if (crotalMadreMatch != null) {
    datos['crotalMadre'] = crotalMadreMatch.group(1);
  }

  return datos;
}

DateTime? convierteFecha(String? fechaText) {
  if (fechaText == null || fechaText.isEmpty) return null;

  //Si hay separadores - y : asume que es el formato de firestore y lo parsea a DateTime
  try {
    if (fechaText.contains('-') && fechaText.contains(':')) {
      return DateTime.parse(fechaText);
    }

    //Normalizo el formato
    final textoNormalizado = fechaText.replaceAll('-', '/');
    //Parto el texto en tres partes
    final partes = textoNormalizado.split('/');
    if (partes.length != 3) return null;

    //Parseo a int cada parte de la fecha
    final dia = int.parse(partes[0]);
    final mes = int.parse(partes[1]);
    final anho = int.parse(partes[2]);

    //Control de rangos
    if (dia < 1 || dia > 31) return null;
    if (mes < 1 || mes > 12) return null;

    //Creo el DateTime
    final fecha = DateTime(anho, mes, dia);

    return fecha;
  } catch (e) {
    return null;
  }
}

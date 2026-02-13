import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert';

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
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _nombreGanaderia =
          prefs.getString('ff_nombreGanaderia') ?? _nombreGanaderia;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  DocumentReference? _animalSeleccionado;
  DocumentReference? get animalSeleccionado => _animalSeleccionado;
  set animalSeleccionado(DocumentReference? value) {
    _animalSeleccionado = value;
  }

  DocumentReference? _madreSeleccionadaRef;
  DocumentReference? get madreSeleccionadaRef => _madreSeleccionadaRef;
  set madreSeleccionadaRef(DocumentReference? value) {
    _madreSeleccionadaRef = value;
  }

  DocumentReference? _padreSeleccionadoRef;
  DocumentReference? get padreSeleccionadoRef => _padreSeleccionadoRef;
  set padreSeleccionadoRef(DocumentReference? value) {
    _padreSeleccionadoRef = value;
  }

  String _nombreGanaderia = '';
  String get nombreGanaderia => _nombreGanaderia;
  set nombreGanaderia(String value) {
    _nombreGanaderia = value;
    prefs.setString('ff_nombreGanaderia', value);
  }

  List<DocumentReference> _animalesSeleccionados = [];
  List<DocumentReference> get animalesSeleccionados => _animalesSeleccionados;
  set animalesSeleccionados(List<DocumentReference> value) {
    _animalesSeleccionados = value;
  }

  void addToAnimalesSeleccionados(DocumentReference value) {
    animalesSeleccionados.add(value);
  }

  void removeFromAnimalesSeleccionados(DocumentReference value) {
    animalesSeleccionados.remove(value);
  }

  void removeAtIndexFromAnimalesSeleccionados(int index) {
    animalesSeleccionados.removeAt(index);
  }

  void updateAnimalesSeleccionadosAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    animalesSeleccionados[index] = updateFn(_animalesSeleccionados[index]);
  }

  void insertAtIndexInAnimalesSeleccionados(
      int index, DocumentReference value) {
    animalesSeleccionados.insert(index, value);
  }

  List<dynamic> _medicamentosTemporales = [];
  List<dynamic> get medicamentosTemporales => _medicamentosTemporales;
  set medicamentosTemporales(List<dynamic> value) {
    _medicamentosTemporales = value;
  }

  void addToMedicamentosTemporales(dynamic value) {
    medicamentosTemporales.add(value);
  }

  void removeFromMedicamentosTemporales(dynamic value) {
    medicamentosTemporales.remove(value);
  }

  void removeAtIndexFromMedicamentosTemporales(int index) {
    medicamentosTemporales.removeAt(index);
  }

  void updateMedicamentosTemporalesAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    medicamentosTemporales[index] = updateFn(_medicamentosTemporales[index]);
  }

  void insertAtIndexInMedicamentosTemporales(int index, dynamic value) {
    medicamentosTemporales.insert(index, value);
  }

  DocumentReference? _tratamientoRefTemporal;
  DocumentReference? get tratamientoRefTemporal => _tratamientoRefTemporal;
  set tratamientoRefTemporal(DocumentReference? value) {
    _tratamientoRefTemporal = value;
  }

  DocumentReference? _ganaderiaRef;
  DocumentReference? get ganaderiaRef => _ganaderiaRef;
  set ganaderiaRef(DocumentReference? value) {
    _ganaderiaRef = value;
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

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AnimalRecord extends FirestoreRecord {
  AnimalRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "fechaNacimiento" field.
  DateTime? _fechaNacimiento;
  DateTime? get fechaNacimiento => _fechaNacimiento;
  bool hasFechaNacimiento() => _fechaNacimiento != null;

  // "sexo" field.
  String? _sexo;
  String get sexo => _sexo ?? '';
  bool hasSexo() => _sexo != null;

  // "crotal" field.
  String? _crotal;
  String get crotal => _crotal ?? '';
  bool hasCrotal() => _crotal != null;

  // "crotalMadreExterna" field.
  String? _crotalMadreExterna;
  String get crotalMadreExterna => _crotalMadreExterna ?? '';
  bool hasCrotalMadreExterna() => _crotalMadreExterna != null;

  // "crotalPadreExterno" field.
  String? _crotalPadreExterno;
  String get crotalPadreExterno => _crotalPadreExterno ?? '';
  bool hasCrotalPadreExterno() => _crotalPadreExterno != null;

  // "madreSeleccionada" field.
  DocumentReference? _madreSeleccionada;
  DocumentReference? get madreSeleccionada => _madreSeleccionada;
  bool hasMadreSeleccionada() => _madreSeleccionada != null;

  // "padreSeleccionado" field.
  DocumentReference? _padreSeleccionado;
  DocumentReference? get padreSeleccionado => _padreSeleccionado;
  bool hasPadreSeleccionado() => _padreSeleccionado != null;

  // "nombrePadreExterno" field.
  String? _nombrePadreExterno;
  String get nombrePadreExterno => _nombrePadreExterno ?? '';
  bool hasNombrePadreExterno() => _nombrePadreExterno != null;

  // "imagen" field.
  String? _imagen;
  String get imagen => _imagen ?? '';
  bool hasImagen() => _imagen != null;

  // "raza" field.
  String? _raza;
  String get raza => _raza ?? '';
  bool hasRaza() => _raza != null;

  // "fechaUltimoCelo" field.
  DateTime? _fechaUltimoCelo;
  DateTime? get fechaUltimoCelo => _fechaUltimoCelo;
  bool hasFechaUltimoCelo() => _fechaUltimoCelo != null;

  // "fechaUltimoParto" field.
  DateTime? _fechaUltimoParto;
  DateTime? get fechaUltimoParto => _fechaUltimoParto;
  bool hasFechaUltimoParto() => _fechaUltimoParto != null;

  // "fechaPartoEstimado" field.
  DateTime? _fechaPartoEstimado;
  DateTime? get fechaPartoEstimado => _fechaPartoEstimado;
  bool hasFechaPartoEstimado() => _fechaPartoEstimado != null;

  // "numeroPartos" field.
  int? _numeroPartos;
  int get numeroPartos => _numeroPartos ?? 0;
  bool hasNumeroPartos() => _numeroPartos != null;

  // "estadoReproductivo" field.
  String? _estadoReproductivo;
  String get estadoReproductivo => _estadoReproductivo ?? '';
  bool hasEstadoReproductivo() => _estadoReproductivo != null;

  // "fechaProximoCelo" field.
  DateTime? _fechaProximoCelo;
  DateTime? get fechaProximoCelo => _fechaProximoCelo;
  bool hasFechaProximoCelo() => _fechaProximoCelo != null;

  // "fechaFallecimiento" field.
  DateTime? _fechaFallecimiento;
  DateTime? get fechaFallecimiento => _fechaFallecimiento;
  bool hasFechaFallecimiento() => _fechaFallecimiento != null;

  // "fechaVenta" field.
  DateTime? _fechaVenta;
  DateTime? get fechaVenta => _fechaVenta;
  bool hasFechaVenta() => _fechaVenta != null;

  // "imagenURL" field.
  String? _imagenURL;
  String get imagenURL => _imagenURL ?? '';
  bool hasImagenURL() => _imagenURL != null;

  // "pechoDD" field.
  int? _pechoDD;
  int get pechoDD => _pechoDD ?? 0;
  bool hasPechoDD() => _pechoDD != null;

  // "pechoDI" field.
  int? _pechoDI;
  int get pechoDI => _pechoDI ?? 0;
  bool hasPechoDI() => _pechoDI != null;

  // "pechoTD" field.
  int? _pechoTD;
  int get pechoTD => _pechoTD ?? 0;
  bool hasPechoTD() => _pechoTD != null;

  // "pechoTI" field.
  int? _pechoTI;
  int get pechoTI => _pechoTI ?? 0;
  bool hasPechoTI() => _pechoTI != null;

  // "ganaderiaRef" field.
  DocumentReference? _ganaderiaRef;
  DocumentReference? get ganaderiaRef => _ganaderiaRef;
  bool hasGanaderiaRef() => _ganaderiaRef != null;

  // "pendiente" field.
  String? _pendiente;
  String get pendiente => _pendiente ?? '';
  bool hasPendiente() => _pendiente != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _estado = snapshotData['estado'] as String?;
    _fechaNacimiento = snapshotData['fechaNacimiento'] as DateTime?;
    _sexo = snapshotData['sexo'] as String?;
    _crotal = snapshotData['crotal'] as String?;
    _crotalMadreExterna = snapshotData['crotalMadreExterna'] as String?;
    _crotalPadreExterno = snapshotData['crotalPadreExterno'] as String?;
    _madreSeleccionada =
        snapshotData['madreSeleccionada'] as DocumentReference?;
    _padreSeleccionado =
        snapshotData['padreSeleccionado'] as DocumentReference?;
    _nombrePadreExterno = snapshotData['nombrePadreExterno'] as String?;
    _imagen = snapshotData['imagen'] as String?;
    _raza = snapshotData['raza'] as String?;
    _fechaUltimoCelo = snapshotData['fechaUltimoCelo'] as DateTime?;
    _fechaUltimoParto = snapshotData['fechaUltimoParto'] as DateTime?;
    _fechaPartoEstimado = snapshotData['fechaPartoEstimado'] as DateTime?;
    _numeroPartos = castToType<int>(snapshotData['numeroPartos']);
    _estadoReproductivo = snapshotData['estadoReproductivo'] as String?;
    _fechaProximoCelo = snapshotData['fechaProximoCelo'] as DateTime?;
    _fechaFallecimiento = snapshotData['fechaFallecimiento'] as DateTime?;
    _fechaVenta = snapshotData['fechaVenta'] as DateTime?;
    _imagenURL = snapshotData['imagenURL'] as String?;
    _pechoDD = castToType<int>(snapshotData['pechoDD']);
    _pechoDI = castToType<int>(snapshotData['pechoDI']);
    _pechoTD = castToType<int>(snapshotData['pechoTD']);
    _pechoTI = castToType<int>(snapshotData['pechoTI']);
    _ganaderiaRef = snapshotData['ganaderiaRef'] as DocumentReference?;
    _pendiente = snapshotData['pendiente'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('animal');

  static Stream<AnimalRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AnimalRecord.fromSnapshot(s));

  static Future<AnimalRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AnimalRecord.fromSnapshot(s));

  static AnimalRecord fromSnapshot(DocumentSnapshot snapshot) => AnimalRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AnimalRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AnimalRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AnimalRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AnimalRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAnimalRecordData({
  String? nombre,
  String? estado,
  DateTime? fechaNacimiento,
  String? sexo,
  String? crotal,
  String? crotalMadreExterna,
  String? crotalPadreExterno,
  DocumentReference? madreSeleccionada,
  DocumentReference? padreSeleccionado,
  String? nombrePadreExterno,
  String? imagen,
  String? raza,
  DateTime? fechaUltimoCelo,
  DateTime? fechaUltimoParto,
  DateTime? fechaPartoEstimado,
  int? numeroPartos,
  String? estadoReproductivo,
  DateTime? fechaProximoCelo,
  DateTime? fechaFallecimiento,
  DateTime? fechaVenta,
  String? imagenURL,
  int? pechoDD,
  int? pechoDI,
  int? pechoTD,
  int? pechoTI,
  DocumentReference? ganaderiaRef,
  String? pendiente,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'estado': estado,
      'fechaNacimiento': fechaNacimiento,
      'sexo': sexo,
      'crotal': crotal,
      'crotalMadreExterna': crotalMadreExterna,
      'crotalPadreExterno': crotalPadreExterno,
      'madreSeleccionada': madreSeleccionada,
      'padreSeleccionado': padreSeleccionado,
      'nombrePadreExterno': nombrePadreExterno,
      'imagen': imagen,
      'raza': raza,
      'fechaUltimoCelo': fechaUltimoCelo,
      'fechaUltimoParto': fechaUltimoParto,
      'fechaPartoEstimado': fechaPartoEstimado,
      'numeroPartos': numeroPartos,
      'estadoReproductivo': estadoReproductivo,
      'fechaProximoCelo': fechaProximoCelo,
      'fechaFallecimiento': fechaFallecimiento,
      'fechaVenta': fechaVenta,
      'imagenURL': imagenURL,
      'pechoDD': pechoDD,
      'pechoDI': pechoDI,
      'pechoTD': pechoTD,
      'pechoTI': pechoTI,
      'ganaderiaRef': ganaderiaRef,
      'pendiente': pendiente,
    }.withoutNulls,
  );

  return firestoreData;
}

class AnimalRecordDocumentEquality implements Equality<AnimalRecord> {
  const AnimalRecordDocumentEquality();

  @override
  bool equals(AnimalRecord? e1, AnimalRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.estado == e2?.estado &&
        e1?.fechaNacimiento == e2?.fechaNacimiento &&
        e1?.sexo == e2?.sexo &&
        e1?.crotal == e2?.crotal &&
        e1?.crotalMadreExterna == e2?.crotalMadreExterna &&
        e1?.crotalPadreExterno == e2?.crotalPadreExterno &&
        e1?.madreSeleccionada == e2?.madreSeleccionada &&
        e1?.padreSeleccionado == e2?.padreSeleccionado &&
        e1?.nombrePadreExterno == e2?.nombrePadreExterno &&
        e1?.imagen == e2?.imagen &&
        e1?.raza == e2?.raza &&
        e1?.fechaUltimoCelo == e2?.fechaUltimoCelo &&
        e1?.fechaUltimoParto == e2?.fechaUltimoParto &&
        e1?.fechaPartoEstimado == e2?.fechaPartoEstimado &&
        e1?.numeroPartos == e2?.numeroPartos &&
        e1?.estadoReproductivo == e2?.estadoReproductivo &&
        e1?.fechaProximoCelo == e2?.fechaProximoCelo &&
        e1?.fechaFallecimiento == e2?.fechaFallecimiento &&
        e1?.fechaVenta == e2?.fechaVenta &&
        e1?.imagenURL == e2?.imagenURL &&
        e1?.pechoDD == e2?.pechoDD &&
        e1?.pechoDI == e2?.pechoDI &&
        e1?.pechoTD == e2?.pechoTD &&
        e1?.pechoTI == e2?.pechoTI &&
        e1?.ganaderiaRef == e2?.ganaderiaRef &&
        e1?.pendiente == e2?.pendiente;
  }

  @override
  int hash(AnimalRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.estado,
        e?.fechaNacimiento,
        e?.sexo,
        e?.crotal,
        e?.crotalMadreExterna,
        e?.crotalPadreExterno,
        e?.madreSeleccionada,
        e?.padreSeleccionado,
        e?.nombrePadreExterno,
        e?.imagen,
        e?.raza,
        e?.fechaUltimoCelo,
        e?.fechaUltimoParto,
        e?.fechaPartoEstimado,
        e?.numeroPartos,
        e?.estadoReproductivo,
        e?.fechaProximoCelo,
        e?.fechaFallecimiento,
        e?.fechaVenta,
        e?.imagenURL,
        e?.pechoDD,
        e?.pechoDI,
        e?.pechoTD,
        e?.pechoTI,
        e?.ganaderiaRef,
        e?.pendiente
      ]);

  @override
  bool isValidKey(Object? o) => o is AnimalRecord;
}

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MastitisRecord extends FirestoreRecord {
  MastitisRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "animalRef" field.
  DocumentReference? _animalRef;
  DocumentReference? get animalRef => _animalRef;
  bool hasAnimalRef() => _animalRef != null;

  // "fechaDeteccion" field.
  DateTime? _fechaDeteccion;
  DateTime? get fechaDeteccion => _fechaDeteccion;
  bool hasFechaDeteccion() => _fechaDeteccion != null;

  // "nivelDI" field.
  int? _nivelDI;
  int get nivelDI => _nivelDI ?? 0;
  bool hasNivelDI() => _nivelDI != null;

  // "nivelDD" field.
  int? _nivelDD;
  int get nivelDD => _nivelDD ?? 0;
  bool hasNivelDD() => _nivelDD != null;

  // "nivelTI" field.
  int? _nivelTI;
  int get nivelTI => _nivelTI ?? 0;
  bool hasNivelTI() => _nivelTI != null;

  // "nivelTD" field.
  int? _nivelTD;
  int get nivelTD => _nivelTD ?? 0;
  bool hasNivelTD() => _nivelTD != null;

  // "enTratamiento" field.
  bool? _enTratamiento;
  bool get enTratamiento => _enTratamiento ?? false;
  bool hasEnTratamiento() => _enTratamiento != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

  // "tratamientoRef" field.
  DocumentReference? _tratamientoRef;
  DocumentReference? get tratamientoRef => _tratamientoRef;
  bool hasTratamientoRef() => _tratamientoRef != null;

  // "mastitisActiva" field.
  bool? _mastitisActiva;
  bool get mastitisActiva => _mastitisActiva ?? false;
  bool hasMastitisActiva() => _mastitisActiva != null;

  // "fechaFinalizacion" field.
  DateTime? _fechaFinalizacion;
  DateTime? get fechaFinalizacion => _fechaFinalizacion;
  bool hasFechaFinalizacion() => _fechaFinalizacion != null;

  // "ganaderiaRef" field.
  DocumentReference? _ganaderiaRef;
  DocumentReference? get ganaderiaRef => _ganaderiaRef;
  bool hasGanaderiaRef() => _ganaderiaRef != null;

  void _initializeFields() {
    _animalRef = snapshotData['animalRef'] as DocumentReference?;
    _fechaDeteccion = snapshotData['fechaDeteccion'] as DateTime?;
    _nivelDI = castToType<int>(snapshotData['nivelDI']);
    _nivelDD = castToType<int>(snapshotData['nivelDD']);
    _nivelTI = castToType<int>(snapshotData['nivelTI']);
    _nivelTD = castToType<int>(snapshotData['nivelTD']);
    _enTratamiento = snapshotData['enTratamiento'] as bool?;
    _observaciones = snapshotData['observaciones'] as String?;
    _tratamientoRef = snapshotData['tratamientoRef'] as DocumentReference?;
    _mastitisActiva = snapshotData['mastitisActiva'] as bool?;
    _fechaFinalizacion = snapshotData['fechaFinalizacion'] as DateTime?;
    _ganaderiaRef = snapshotData['ganaderiaRef'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('mastitis');

  static Stream<MastitisRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MastitisRecord.fromSnapshot(s));

  static Future<MastitisRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MastitisRecord.fromSnapshot(s));

  static MastitisRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MastitisRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MastitisRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MastitisRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MastitisRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MastitisRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMastitisRecordData({
  DocumentReference? animalRef,
  DateTime? fechaDeteccion,
  int? nivelDI,
  int? nivelDD,
  int? nivelTI,
  int? nivelTD,
  bool? enTratamiento,
  String? observaciones,
  DocumentReference? tratamientoRef,
  bool? mastitisActiva,
  DateTime? fechaFinalizacion,
  DocumentReference? ganaderiaRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'animalRef': animalRef,
      'fechaDeteccion': fechaDeteccion,
      'nivelDI': nivelDI,
      'nivelDD': nivelDD,
      'nivelTI': nivelTI,
      'nivelTD': nivelTD,
      'enTratamiento': enTratamiento,
      'observaciones': observaciones,
      'tratamientoRef': tratamientoRef,
      'mastitisActiva': mastitisActiva,
      'fechaFinalizacion': fechaFinalizacion,
      'ganaderiaRef': ganaderiaRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class MastitisRecordDocumentEquality implements Equality<MastitisRecord> {
  const MastitisRecordDocumentEquality();

  @override
  bool equals(MastitisRecord? e1, MastitisRecord? e2) {
    return e1?.animalRef == e2?.animalRef &&
        e1?.fechaDeteccion == e2?.fechaDeteccion &&
        e1?.nivelDI == e2?.nivelDI &&
        e1?.nivelDD == e2?.nivelDD &&
        e1?.nivelTI == e2?.nivelTI &&
        e1?.nivelTD == e2?.nivelTD &&
        e1?.enTratamiento == e2?.enTratamiento &&
        e1?.observaciones == e2?.observaciones &&
        e1?.tratamientoRef == e2?.tratamientoRef &&
        e1?.mastitisActiva == e2?.mastitisActiva &&
        e1?.fechaFinalizacion == e2?.fechaFinalizacion &&
        e1?.ganaderiaRef == e2?.ganaderiaRef;
  }

  @override
  int hash(MastitisRecord? e) => const ListEquality().hash([
        e?.animalRef,
        e?.fechaDeteccion,
        e?.nivelDI,
        e?.nivelDD,
        e?.nivelTI,
        e?.nivelTD,
        e?.enTratamiento,
        e?.observaciones,
        e?.tratamientoRef,
        e?.mastitisActiva,
        e?.fechaFinalizacion,
        e?.ganaderiaRef
      ]);

  @override
  bool isValidKey(Object? o) => o is MastitisRecord;
}

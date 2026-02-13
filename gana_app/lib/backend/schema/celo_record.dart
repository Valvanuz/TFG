import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CeloRecord extends FirestoreRecord {
  CeloRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "fechaCelo" field.
  DateTime? _fechaCelo;
  DateTime? get fechaCelo => _fechaCelo;
  bool hasFechaCelo() => _fechaCelo != null;

  // "fechaProximoCelo" field.
  DateTime? _fechaProximoCelo;
  DateTime? get fechaProximoCelo => _fechaProximoCelo;
  bool hasFechaProximoCelo() => _fechaProximoCelo != null;

  // "fechaPartoEstimada" field.
  DateTime? _fechaPartoEstimada;
  DateTime? get fechaPartoEstimada => _fechaPartoEstimada;
  bool hasFechaPartoEstimada() => _fechaPartoEstimada != null;

  // "inseminacion" field.
  bool? _inseminacion;
  bool get inseminacion => _inseminacion ?? false;
  bool hasInseminacion() => _inseminacion != null;

  // "toroSeleccionado" field.
  DocumentReference? _toroSeleccionado;
  DocumentReference? get toroSeleccionado => _toroSeleccionado;
  bool hasToroSeleccionado() => _toroSeleccionado != null;

  // "nombreToroExterno" field.
  String? _nombreToroExterno;
  String get nombreToroExterno => _nombreToroExterno ?? '';
  bool hasNombreToroExterno() => _nombreToroExterno != null;

  // "crotalToroExterno" field.
  String? _crotalToroExterno;
  String get crotalToroExterno => _crotalToroExterno ?? '';
  bool hasCrotalToroExterno() => _crotalToroExterno != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _fechaCelo = snapshotData['fechaCelo'] as DateTime?;
    _fechaProximoCelo = snapshotData['fechaProximoCelo'] as DateTime?;
    _fechaPartoEstimada = snapshotData['fechaPartoEstimada'] as DateTime?;
    _inseminacion = snapshotData['inseminacion'] as bool?;
    _toroSeleccionado = snapshotData['toroSeleccionado'] as DocumentReference?;
    _nombreToroExterno = snapshotData['nombreToroExterno'] as String?;
    _crotalToroExterno = snapshotData['crotalToroExterno'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('celo')
          : FirebaseFirestore.instance.collectionGroup('celo');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('celo').doc(id);

  static Stream<CeloRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CeloRecord.fromSnapshot(s));

  static Future<CeloRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CeloRecord.fromSnapshot(s));

  static CeloRecord fromSnapshot(DocumentSnapshot snapshot) => CeloRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CeloRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CeloRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CeloRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CeloRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCeloRecordData({
  DateTime? fechaCelo,
  DateTime? fechaProximoCelo,
  DateTime? fechaPartoEstimada,
  bool? inseminacion,
  DocumentReference? toroSeleccionado,
  String? nombreToroExterno,
  String? crotalToroExterno,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'fechaCelo': fechaCelo,
      'fechaProximoCelo': fechaProximoCelo,
      'fechaPartoEstimada': fechaPartoEstimada,
      'inseminacion': inseminacion,
      'toroSeleccionado': toroSeleccionado,
      'nombreToroExterno': nombreToroExterno,
      'crotalToroExterno': crotalToroExterno,
    }.withoutNulls,
  );

  return firestoreData;
}

class CeloRecordDocumentEquality implements Equality<CeloRecord> {
  const CeloRecordDocumentEquality();

  @override
  bool equals(CeloRecord? e1, CeloRecord? e2) {
    return e1?.fechaCelo == e2?.fechaCelo &&
        e1?.fechaProximoCelo == e2?.fechaProximoCelo &&
        e1?.fechaPartoEstimada == e2?.fechaPartoEstimada &&
        e1?.inseminacion == e2?.inseminacion &&
        e1?.toroSeleccionado == e2?.toroSeleccionado &&
        e1?.nombreToroExterno == e2?.nombreToroExterno &&
        e1?.crotalToroExterno == e2?.crotalToroExterno;
  }

  @override
  int hash(CeloRecord? e) => const ListEquality().hash([
        e?.fechaCelo,
        e?.fechaProximoCelo,
        e?.fechaPartoEstimada,
        e?.inseminacion,
        e?.toroSeleccionado,
        e?.nombreToroExterno,
        e?.crotalToroExterno
      ]);

  @override
  bool isValidKey(Object? o) => o is CeloRecord;
}

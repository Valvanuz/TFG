import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TratamientoRecord extends FirestoreRecord {
  TratamientoRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "animalRef" field.
  DocumentReference? _animalRef;
  DocumentReference? get animalRef => _animalRef;
  bool hasAnimalRef() => _animalRef != null;

  // "tipoTratamiento" field.
  String? _tipoTratamiento;
  String get tipoTratamiento => _tipoTratamiento ?? '';
  bool hasTipoTratamiento() => _tipoTratamiento != null;

  // "fechaInicioTratamiento" field.
  DateTime? _fechaInicioTratamiento;
  DateTime? get fechaInicioTratamiento => _fechaInicioTratamiento;
  bool hasFechaInicioTratamiento() => _fechaInicioTratamiento != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

  // "tratamientoActivo" field.
  bool? _tratamientoActivo;
  bool get tratamientoActivo => _tratamientoActivo ?? false;
  bool hasTratamientoActivo() => _tratamientoActivo != null;

  // "fechaFinTratamiento" field.
  DateTime? _fechaFinTratamiento;
  DateTime? get fechaFinTratamiento => _fechaFinTratamiento;
  bool hasFechaFinTratamiento() => _fechaFinTratamiento != null;

  // "ganaderiaRef" field.
  DocumentReference? _ganaderiaRef;
  DocumentReference? get ganaderiaRef => _ganaderiaRef;
  bool hasGanaderiaRef() => _ganaderiaRef != null;

  void _initializeFields() {
    _animalRef = snapshotData['animalRef'] as DocumentReference?;
    _tipoTratamiento = snapshotData['tipoTratamiento'] as String?;
    _fechaInicioTratamiento =
        snapshotData['fechaInicioTratamiento'] as DateTime?;
    _observaciones = snapshotData['observaciones'] as String?;
    _tratamientoActivo = snapshotData['tratamientoActivo'] as bool?;
    _fechaFinTratamiento = snapshotData['fechaFinTratamiento'] as DateTime?;
    _ganaderiaRef = snapshotData['ganaderiaRef'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('tratamiento');

  static Stream<TratamientoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TratamientoRecord.fromSnapshot(s));

  static Future<TratamientoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TratamientoRecord.fromSnapshot(s));

  static TratamientoRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TratamientoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TratamientoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TratamientoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TratamientoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TratamientoRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTratamientoRecordData({
  DocumentReference? animalRef,
  String? tipoTratamiento,
  DateTime? fechaInicioTratamiento,
  String? observaciones,
  bool? tratamientoActivo,
  DateTime? fechaFinTratamiento,
  DocumentReference? ganaderiaRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'animalRef': animalRef,
      'tipoTratamiento': tipoTratamiento,
      'fechaInicioTratamiento': fechaInicioTratamiento,
      'observaciones': observaciones,
      'tratamientoActivo': tratamientoActivo,
      'fechaFinTratamiento': fechaFinTratamiento,
      'ganaderiaRef': ganaderiaRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class TratamientoRecordDocumentEquality implements Equality<TratamientoRecord> {
  const TratamientoRecordDocumentEquality();

  @override
  bool equals(TratamientoRecord? e1, TratamientoRecord? e2) {
    return e1?.animalRef == e2?.animalRef &&
        e1?.tipoTratamiento == e2?.tipoTratamiento &&
        e1?.fechaInicioTratamiento == e2?.fechaInicioTratamiento &&
        e1?.observaciones == e2?.observaciones &&
        e1?.tratamientoActivo == e2?.tratamientoActivo &&
        e1?.fechaFinTratamiento == e2?.fechaFinTratamiento &&
        e1?.ganaderiaRef == e2?.ganaderiaRef;
  }

  @override
  int hash(TratamientoRecord? e) => const ListEquality().hash([
        e?.animalRef,
        e?.tipoTratamiento,
        e?.fechaInicioTratamiento,
        e?.observaciones,
        e?.tratamientoActivo,
        e?.fechaFinTratamiento,
        e?.ganaderiaRef
      ]);

  @override
  bool isValidKey(Object? o) => o is TratamientoRecord;
}

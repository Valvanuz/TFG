import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DecesosRecord extends FirestoreRecord {
  DecesosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "animalFallecido" field.
  DocumentReference? _animalFallecido;
  DocumentReference? get animalFallecido => _animalFallecido;
  bool hasAnimalFallecido() => _animalFallecido != null;

  // "fechaFallecimiento" field.
  DateTime? _fechaFallecimiento;
  DateTime? get fechaFallecimiento => _fechaFallecimiento;
  bool hasFechaFallecimiento() => _fechaFallecimiento != null;

  // "causa" field.
  String? _causa;
  String get causa => _causa ?? '';
  bool hasCausa() => _causa != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

  void _initializeFields() {
    _animalFallecido = snapshotData['animalFallecido'] as DocumentReference?;
    _fechaFallecimiento = snapshotData['fechaFallecimiento'] as DateTime?;
    _causa = snapshotData['causa'] as String?;
    _observaciones = snapshotData['observaciones'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('decesos');

  static Stream<DecesosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DecesosRecord.fromSnapshot(s));

  static Future<DecesosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DecesosRecord.fromSnapshot(s));

  static DecesosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DecesosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DecesosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DecesosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DecesosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DecesosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDecesosRecordData({
  DocumentReference? animalFallecido,
  DateTime? fechaFallecimiento,
  String? causa,
  String? observaciones,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'animalFallecido': animalFallecido,
      'fechaFallecimiento': fechaFallecimiento,
      'causa': causa,
      'observaciones': observaciones,
    }.withoutNulls,
  );

  return firestoreData;
}

class DecesosRecordDocumentEquality implements Equality<DecesosRecord> {
  const DecesosRecordDocumentEquality();

  @override
  bool equals(DecesosRecord? e1, DecesosRecord? e2) {
    return e1?.animalFallecido == e2?.animalFallecido &&
        e1?.fechaFallecimiento == e2?.fechaFallecimiento &&
        e1?.causa == e2?.causa &&
        e1?.observaciones == e2?.observaciones;
  }

  @override
  int hash(DecesosRecord? e) => const ListEquality().hash(
      [e?.animalFallecido, e?.fechaFallecimiento, e?.causa, e?.observaciones]);

  @override
  bool isValidKey(Object? o) => o is DecesosRecord;
}

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PartoRecord extends FirestoreRecord {
  PartoRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "fechaParto" field.
  DateTime? _fechaParto;
  DateTime? get fechaParto => _fechaParto;
  bool hasFechaParto() => _fechaParto != null;

  // "padreRef" field.
  DocumentReference? _padreRef;
  DocumentReference? get padreRef => _padreRef;
  bool hasPadreRef() => _padreRef != null;

  // "nombreToroExterno" field.
  String? _nombreToroExterno;
  String get nombreToroExterno => _nombreToroExterno ?? '';
  bool hasNombreToroExterno() => _nombreToroExterno != null;

  // "crotalToroExterno" field.
  String? _crotalToroExterno;
  String get crotalToroExterno => _crotalToroExterno ?? '';
  bool hasCrotalToroExterno() => _crotalToroExterno != null;

  // "sexo" field.
  String? _sexo;
  String get sexo => _sexo ?? '';
  bool hasSexo() => _sexo != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _fechaParto = snapshotData['fechaParto'] as DateTime?;
    _padreRef = snapshotData['padreRef'] as DocumentReference?;
    _nombreToroExterno = snapshotData['nombreToroExterno'] as String?;
    _crotalToroExterno = snapshotData['crotalToroExterno'] as String?;
    _sexo = snapshotData['sexo'] as String?;
    _observaciones = snapshotData['observaciones'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('parto')
          : FirebaseFirestore.instance.collectionGroup('parto');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('parto').doc(id);

  static Stream<PartoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PartoRecord.fromSnapshot(s));

  static Future<PartoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PartoRecord.fromSnapshot(s));

  static PartoRecord fromSnapshot(DocumentSnapshot snapshot) => PartoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PartoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PartoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PartoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PartoRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPartoRecordData({
  DateTime? fechaParto,
  DocumentReference? padreRef,
  String? nombreToroExterno,
  String? crotalToroExterno,
  String? sexo,
  String? observaciones,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'fechaParto': fechaParto,
      'padreRef': padreRef,
      'nombreToroExterno': nombreToroExterno,
      'crotalToroExterno': crotalToroExterno,
      'sexo': sexo,
      'observaciones': observaciones,
    }.withoutNulls,
  );

  return firestoreData;
}

class PartoRecordDocumentEquality implements Equality<PartoRecord> {
  const PartoRecordDocumentEquality();

  @override
  bool equals(PartoRecord? e1, PartoRecord? e2) {
    return e1?.fechaParto == e2?.fechaParto &&
        e1?.padreRef == e2?.padreRef &&
        e1?.nombreToroExterno == e2?.nombreToroExterno &&
        e1?.crotalToroExterno == e2?.crotalToroExterno &&
        e1?.sexo == e2?.sexo &&
        e1?.observaciones == e2?.observaciones;
  }

  @override
  int hash(PartoRecord? e) => const ListEquality().hash([
        e?.fechaParto,
        e?.padreRef,
        e?.nombreToroExterno,
        e?.crotalToroExterno,
        e?.sexo,
        e?.observaciones
      ]);

  @override
  bool isValidKey(Object? o) => o is PartoRecord;
}

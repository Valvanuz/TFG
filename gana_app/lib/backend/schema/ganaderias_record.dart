import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GanaderiasRecord extends FirestoreRecord {
  GanaderiasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "propietarioUID" field.
  String? _propietarioUID;
  String get propietarioUID => _propietarioUID ?? '';
  bool hasPropietarioUID() => _propietarioUID != null;

  // "fechaCreacion" field.
  DateTime? _fechaCreacion;
  DateTime? get fechaCreacion => _fechaCreacion;
  bool hasFechaCreacion() => _fechaCreacion != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _propietarioUID = snapshotData['propietarioUID'] as String?;
    _fechaCreacion = snapshotData['fechaCreacion'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('ganaderias');

  static Stream<GanaderiasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => GanaderiasRecord.fromSnapshot(s));

  static Future<GanaderiasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => GanaderiasRecord.fromSnapshot(s));

  static GanaderiasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      GanaderiasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static GanaderiasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      GanaderiasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'GanaderiasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is GanaderiasRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createGanaderiasRecordData({
  String? nombre,
  String? propietarioUID,
  DateTime? fechaCreacion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'propietarioUID': propietarioUID,
      'fechaCreacion': fechaCreacion,
    }.withoutNulls,
  );

  return firestoreData;
}

class GanaderiasRecordDocumentEquality implements Equality<GanaderiasRecord> {
  const GanaderiasRecordDocumentEquality();

  @override
  bool equals(GanaderiasRecord? e1, GanaderiasRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.propietarioUID == e2?.propietarioUID &&
        e1?.fechaCreacion == e2?.fechaCreacion;
  }

  @override
  int hash(GanaderiasRecord? e) => const ListEquality()
      .hash([e?.nombre, e?.propietarioUID, e?.fechaCreacion]);

  @override
  bool isValidKey(Object? o) => o is GanaderiasRecord;
}

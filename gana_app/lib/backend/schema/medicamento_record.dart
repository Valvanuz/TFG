import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MedicamentoRecord extends FirestoreRecord {
  MedicamentoRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "viaAdministracion" field.
  String? _viaAdministracion;
  String get viaAdministracion => _viaAdministracion ?? '';
  bool hasViaAdministracion() => _viaAdministracion != null;

  // "pauta" field.
  String? _pauta;
  String get pauta => _pauta ?? '';
  bool hasPauta() => _pauta != null;

  // "naturaleza" field.
  String? _naturaleza;
  String get naturaleza => _naturaleza ?? '';
  bool hasNaturaleza() => _naturaleza != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _viaAdministracion = snapshotData['viaAdministracion'] as String?;
    _pauta = snapshotData['pauta'] as String?;
    _naturaleza = snapshotData['naturaleza'] as String?;
    _observaciones = snapshotData['observaciones'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('medicamento')
          : FirebaseFirestore.instance.collectionGroup('medicamento');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('medicamento').doc(id);

  static Stream<MedicamentoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MedicamentoRecord.fromSnapshot(s));

  static Future<MedicamentoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MedicamentoRecord.fromSnapshot(s));

  static MedicamentoRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MedicamentoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MedicamentoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MedicamentoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MedicamentoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MedicamentoRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMedicamentoRecordData({
  String? nombre,
  String? viaAdministracion,
  String? pauta,
  String? naturaleza,
  String? observaciones,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'viaAdministracion': viaAdministracion,
      'pauta': pauta,
      'naturaleza': naturaleza,
      'observaciones': observaciones,
    }.withoutNulls,
  );

  return firestoreData;
}

class MedicamentoRecordDocumentEquality implements Equality<MedicamentoRecord> {
  const MedicamentoRecordDocumentEquality();

  @override
  bool equals(MedicamentoRecord? e1, MedicamentoRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.viaAdministracion == e2?.viaAdministracion &&
        e1?.pauta == e2?.pauta &&
        e1?.naturaleza == e2?.naturaleza &&
        e1?.observaciones == e2?.observaciones;
  }

  @override
  int hash(MedicamentoRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.viaAdministracion,
        e?.pauta,
        e?.naturaleza,
        e?.observaciones
      ]);

  @override
  bool isValidKey(Object? o) => o is MedicamentoRecord;
}

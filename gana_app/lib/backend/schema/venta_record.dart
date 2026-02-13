import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VentaRecord extends FirestoreRecord {
  VentaRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "animalVendido" field.
  DocumentReference? _animalVendido;
  DocumentReference? get animalVendido => _animalVendido;
  bool hasAnimalVendido() => _animalVendido != null;

  // "fechaVenta" field.
  DateTime? _fechaVenta;
  DateTime? get fechaVenta => _fechaVenta;
  bool hasFechaVenta() => _fechaVenta != null;

  // "precioVenta" field.
  double? _precioVenta;
  double get precioVenta => _precioVenta ?? 0.0;
  bool hasPrecioVenta() => _precioVenta != null;

  // "comprador" field.
  String? _comprador;
  String get comprador => _comprador ?? '';
  bool hasComprador() => _comprador != null;

  // "guia" field.
  String? _guia;
  String get guia => _guia ?? '';
  bool hasGuia() => _guia != null;

  // "compradorEspecifico" field.
  String? _compradorEspecifico;
  String get compradorEspecifico => _compradorEspecifico ?? '';
  bool hasCompradorEspecifico() => _compradorEspecifico != null;

  void _initializeFields() {
    _animalVendido = snapshotData['animalVendido'] as DocumentReference?;
    _fechaVenta = snapshotData['fechaVenta'] as DateTime?;
    _precioVenta = castToType<double>(snapshotData['precioVenta']);
    _comprador = snapshotData['comprador'] as String?;
    _guia = snapshotData['guia'] as String?;
    _compradorEspecifico = snapshotData['compradorEspecifico'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('venta');

  static Stream<VentaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VentaRecord.fromSnapshot(s));

  static Future<VentaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => VentaRecord.fromSnapshot(s));

  static VentaRecord fromSnapshot(DocumentSnapshot snapshot) => VentaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static VentaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VentaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'VentaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VentaRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createVentaRecordData({
  DocumentReference? animalVendido,
  DateTime? fechaVenta,
  double? precioVenta,
  String? comprador,
  String? guia,
  String? compradorEspecifico,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'animalVendido': animalVendido,
      'fechaVenta': fechaVenta,
      'precioVenta': precioVenta,
      'comprador': comprador,
      'guia': guia,
      'compradorEspecifico': compradorEspecifico,
    }.withoutNulls,
  );

  return firestoreData;
}

class VentaRecordDocumentEquality implements Equality<VentaRecord> {
  const VentaRecordDocumentEquality();

  @override
  bool equals(VentaRecord? e1, VentaRecord? e2) {
    return e1?.animalVendido == e2?.animalVendido &&
        e1?.fechaVenta == e2?.fechaVenta &&
        e1?.precioVenta == e2?.precioVenta &&
        e1?.comprador == e2?.comprador &&
        e1?.guia == e2?.guia &&
        e1?.compradorEspecifico == e2?.compradorEspecifico;
  }

  @override
  int hash(VentaRecord? e) => const ListEquality().hash([
        e?.animalVendido,
        e?.fechaVenta,
        e?.precioVenta,
        e?.comprador,
        e?.guia,
        e?.compradorEspecifico
      ]);

  @override
  bool isValidKey(Object? o) => o is VentaRecord;
}

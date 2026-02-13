import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DocumentoRecord extends FirestoreRecord {
  DocumentoRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "animalRef" field.
  DocumentReference? _animalRef;
  DocumentReference? get animalRef => _animalRef;
  bool hasAnimalRef() => _animalRef != null;

  // "tipoDocumento" field.
  String? _tipoDocumento;
  String get tipoDocumento => _tipoDocumento ?? '';
  bool hasTipoDocumento() => _tipoDocumento != null;

  // "titulo" field.
  String? _titulo;
  String get titulo => _titulo ?? '';
  bool hasTitulo() => _titulo != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "url" field.
  String? _url;
  String get url => _url ?? '';
  bool hasUrl() => _url != null;

  // "urlDescarga" field.
  String? _urlDescarga;
  String get urlDescarga => _urlDescarga ?? '';
  bool hasUrlDescarga() => _urlDescarga != null;

  // "ganaderiaRef" field.
  DocumentReference? _ganaderiaRef;
  DocumentReference? get ganaderiaRef => _ganaderiaRef;
  bool hasGanaderiaRef() => _ganaderiaRef != null;

  void _initializeFields() {
    _animalRef = snapshotData['animalRef'] as DocumentReference?;
    _tipoDocumento = snapshotData['tipoDocumento'] as String?;
    _titulo = snapshotData['titulo'] as String?;
    _fecha = snapshotData['fecha'] as DateTime?;
    _url = snapshotData['url'] as String?;
    _urlDescarga = snapshotData['urlDescarga'] as String?;
    _ganaderiaRef = snapshotData['ganaderiaRef'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('documento');

  static Stream<DocumentoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DocumentoRecord.fromSnapshot(s));

  static Future<DocumentoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DocumentoRecord.fromSnapshot(s));

  static DocumentoRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DocumentoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DocumentoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DocumentoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DocumentoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DocumentoRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDocumentoRecordData({
  DocumentReference? animalRef,
  String? tipoDocumento,
  String? titulo,
  DateTime? fecha,
  String? url,
  String? urlDescarga,
  DocumentReference? ganaderiaRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'animalRef': animalRef,
      'tipoDocumento': tipoDocumento,
      'titulo': titulo,
      'fecha': fecha,
      'url': url,
      'urlDescarga': urlDescarga,
      'ganaderiaRef': ganaderiaRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class DocumentoRecordDocumentEquality implements Equality<DocumentoRecord> {
  const DocumentoRecordDocumentEquality();

  @override
  bool equals(DocumentoRecord? e1, DocumentoRecord? e2) {
    return e1?.animalRef == e2?.animalRef &&
        e1?.tipoDocumento == e2?.tipoDocumento &&
        e1?.titulo == e2?.titulo &&
        e1?.fecha == e2?.fecha &&
        e1?.url == e2?.url &&
        e1?.urlDescarga == e2?.urlDescarga &&
        e1?.ganaderiaRef == e2?.ganaderiaRef;
  }

  @override
  int hash(DocumentoRecord? e) => const ListEquality().hash([
        e?.animalRef,
        e?.tipoDocumento,
        e?.titulo,
        e?.fecha,
        e?.url,
        e?.urlDescarga,
        e?.ganaderiaRef
      ]);

  @override
  bool isValidKey(Object? o) => o is DocumentoRecord;
}

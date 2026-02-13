import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/acciones_ficha_widget.dart';
import '/components/anhade_documento_widget.dart';
import '/components/visor_foto_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'ficha_animal_widget.dart' show FichaAnimalWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FichaAnimalModel extends FlutterFlowModel<FichaAnimalWidget> {
  ///  Local state fields for this page.

  DateTime? hoy;

  String? imagenSubida;

  String? fotoPreview;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  List<CeloRecord>? resultQueryCelo;
  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  List<PartoRecord>? resultQueryParto;
  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  List<VentaRecord>? resultQueryVenta;
  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  List<DecesosRecord>? resultQueryDecesos;
  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  List<DocumentoRecord>? resultQueryDocumentos;
  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  List<TratamientoRecord>? resultQueryTratamientos;
  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  List<MedicamentoRecord>? resultQueryMedicamentos;
  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  List<MastitisRecord>? resultQueryMastitis;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

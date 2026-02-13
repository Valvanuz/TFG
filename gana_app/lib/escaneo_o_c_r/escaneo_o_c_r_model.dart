import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'escaneo_o_c_r_widget.dart' show EscaneoOCRWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EscaneoOCRModel extends FlutterFlowModel<EscaneoOCRWidget> {
  ///  Local state fields for this page.

  String? crotalEscaneado;

  String? crotalOCR;

  ///  State fields for stateful widgets in this page.

  var escaneo = '';
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  AnimalRecord? animalEncontrado;
  bool isDataUploading_uploadDataIt4 = false;
  FFUploadedFile uploadedLocalFile_uploadDataIt4 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Custom Action - leerTextoOCR] action in Container widget.
  String? textoOCR;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  AnimalRecord? animalOCREncontrado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

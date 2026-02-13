import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/components/relleno_automatico_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'anhadir_animal_widget.dart' show AnhadirAnimalWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AnhadirAnimalModel extends FlutterFlowModel<AnhadirAnimalWidget> {
  ///  Local state fields for this page.

  DateTime? fechaNacimientoDT;

  String? textoOCR;

  dynamic datosDAIF;

  String? crotalAuto;

  DateTime? fechaNacAuto;

  String? razaAuto;

  String? sexoAuto;

  String? fechaNacAutoTexto;

  String? crotalMadre;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Firestore Query - Query a collection] action in AnhadirAnimal widget.
  UsuariosRecord? usuarioActual;
  bool isDataUploading_imagenDocumento = false;
  FFUploadedFile uploadedLocalFile_imagenDocumento =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Custom Action - leerTextoOCR] action in Icon widget.
  String? textoocr;
  bool isDataUploading_imagenSubida = false;
  FFUploadedFile uploadedLocalFile_imagenSubida =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_imagenSubida = '';

  bool isDataUploading_uploadDataXe7 = false;
  FFUploadedFile uploadedLocalFile_uploadDataXe7 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for nombre widget.
  FocusNode? nombreFocusNode;
  TextEditingController? nombreTextController;
  String? Function(BuildContext, String?)? nombreTextControllerValidator;
  // State field(s) for crotal widget.
  FocusNode? crotalFocusNode;
  TextEditingController? crotalTextController;
  String? Function(BuildContext, String?)? crotalTextControllerValidator;
  String? _crotalTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Debe tener 14 caracteres';
    }

    if (val.length < 14) {
      return 'Requires at least 14 characters.';
    }
    if (val.length > 14) {
      return 'Maximum 14 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  DateTime? datePicked;
  // State field(s) for raza widget.
  String? razaValue;
  FormFieldController<String>? razaValueController;
  // State field(s) for sexo widget.
  String? sexoValue;
  FormFieldController<String>? sexoValueController;
  // State field(s) for SwitchMadre widget.
  bool? switchMadreValue;
  // State field(s) for crotalMExterna widget.
  FocusNode? crotalMExternaFocusNode;
  TextEditingController? crotalMExternaTextController;
  String? Function(BuildContext, String?)?
      crotalMExternaTextControllerValidator;
  // State field(s) for SwitchPadre widget.
  bool? switchPadreValue;
  // State field(s) for nombrePeXTERNO widget.
  FocusNode? nombrePeXTERNOFocusNode;
  TextEditingController? nombrePeXTERNOTextController;
  String? Function(BuildContext, String?)?
      nombrePeXTERNOTextControllerValidator;
  // State field(s) for crotalPExterno widget.
  FocusNode? crotalPExternoFocusNode;
  TextEditingController? crotalPExternoTextController;
  String? Function(BuildContext, String?)?
      crotalPExternoTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<AnimalRecord>? compruebaCrotales;
  // Stores action output result for [Validate Form] action in Container widget.
  bool? formValidado;

  @override
  void initState(BuildContext context) {
    crotalTextControllerValidator = _crotalTextControllerValidator;
  }

  @override
  void dispose() {
    nombreFocusNode?.dispose();
    nombreTextController?.dispose();

    crotalFocusNode?.dispose();
    crotalTextController?.dispose();

    crotalMExternaFocusNode?.dispose();
    crotalMExternaTextController?.dispose();

    nombrePeXTERNOFocusNode?.dispose();
    nombrePeXTERNOTextController?.dispose();

    crotalPExternoFocusNode?.dispose();
    crotalPExternoTextController?.dispose();
  }
}

import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'anhadir_animal_aut_widget.dart' show AnhadirAnimalAutWidget;
import 'package:flutter/material.dart';

class AnhadirAnimalAutModel extends FlutterFlowModel<AnhadirAnimalAutWidget> {
  ///  Local state fields for this page.

  DateTime? fechaNacimientoDT;

  String? textoOCR;

  dynamic datosDAIF;

  String? crotalAuto;

  DateTime? fechaNacAuto;

  String? razaAuto;

  String? sexoAuto;

  String? madreAuto;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Firestore Query - Query a collection] action in AnhadirAnimalAut widget.
  UsuariosRecord? usuarioActual;
  bool isDataUploading_imagenSubidab = false;
  FFUploadedFile uploadedLocalFile_imagenSubidab =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_imagenSubidab = '';

  bool isDataUploading_uploadDataXe7b = false;
  FFUploadedFile uploadedLocalFile_uploadDataXe7b =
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

  // State field(s) for SwitchMadre widget.
  bool? switchMadreValue;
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

    nombrePeXTERNOFocusNode?.dispose();
    nombrePeXTERNOTextController?.dispose();

    crotalPExternoFocusNode?.dispose();
    crotalPExternoTextController?.dispose();
  }
}

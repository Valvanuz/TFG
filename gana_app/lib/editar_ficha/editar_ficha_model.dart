import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/components/fallecimiento_widget.dart';
import '/components/venta_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'editar_ficha_widget.dart' show EditarFichaWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditarFichaModel extends FlutterFlowModel<EditarFichaWidget> {
  ///  Local state fields for this page.

  DateTime? fechaNacimientoModificada;

  bool imagenEditada = false;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nombreModificado widget.
  FocusNode? nombreModificadoFocusNode;
  TextEditingController? nombreModificadoTextController;
  String? Function(BuildContext, String?)?
      nombreModificadoTextControllerValidator;
  bool isDataUploading_uploadData47h = false;
  FFUploadedFile uploadedLocalFile_uploadData47h =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  String? _textController2Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'crotal is required';
    }

    if (val.length < 14) {
      return '14';
    }

    return null;
  }

  DateTime? datePicked;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for sexoModificado widget.
  String? sexoModificadoValue;
  FormFieldController<String>? sexoModificadoValueController;
  // State field(s) for SwitchMadre widget.
  bool? switchMadreValue;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  // State field(s) for SwitchPadre widget.
  bool? switchPadreValue;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController5;
  String? Function(BuildContext, String?)? textController5Validator;
  // State field(s) for estadoProductivo widget.
  String? estadoProductivoValue;
  FormFieldController<String>? estadoProductivoValueController;
  bool isDataUploading_uploadDataGn4 = false;
  FFUploadedFile uploadedLocalFile_uploadDataGn4 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataGn4 = '';

  @override
  void initState(BuildContext context) {
    textController2Validator = _textController2Validator;
  }

  @override
  void dispose() {
    nombreModificadoFocusNode?.dispose();
    nombreModificadoTextController?.dispose();

    textFieldFocusNode1?.dispose();
    textController2?.dispose();

    textFieldFocusNode2?.dispose();
    textController3?.dispose();

    textFieldFocusNode3?.dispose();
    textController4?.dispose();

    textFieldFocusNode4?.dispose();
    textController5?.dispose();
  }
}

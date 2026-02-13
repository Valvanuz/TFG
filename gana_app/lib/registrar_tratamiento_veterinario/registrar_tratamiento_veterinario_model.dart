import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/medicamento_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'registrar_tratamiento_veterinario_widget.dart'
    show RegistrarTratamientoVeterinarioWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RegistrarTratamientoVeterinarioModel
    extends FlutterFlowModel<RegistrarTratamientoVeterinarioWidget> {
  ///  Local state fields for this page.

  DateTime? fechaTratamiento;

  int? numMedicamentos;

  DocumentReference? animalMastitisRef;

  DocumentReference? tratamientoActual;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  DateTime? datePicked;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  TratamientoRecord? tratamientoCreado;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  TratamientoRecord? tratamientoMastitis;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/rubrica_mastitis_dialogo_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'registrar_episodio_mastitis_widget.dart'
    show RegistrarEpisodioMastitisWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RegistrarEpisodioMastitisModel
    extends FlutterFlowModel<RegistrarEpisodioMastitisWidget> {
  ///  Local state fields for this page.

  DateTime? fechaDeteccion;

  bool ponerEnTratamiento = false;

  int delanteroIzq = 0;

  int delanteroDer = 0;

  int traseroIzq = 0;

  int traseroDer = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in RegistrarEpisodioMastitis widget.
  UsuariosRecord? usuarioActual;
  DateTime? datePicked;
  // State field(s) for DI widget.
  int? diValue;
  FormFieldController<int>? diValueController;
  // State field(s) for DD widget.
  int? ddValue;
  FormFieldController<int>? ddValueController;
  // State field(s) for TI widget.
  int? tiValue;
  FormFieldController<int>? tiValueController;
  // State field(s) for TD widget.
  int? tdValue;
  FormFieldController<int>? tdValueController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for Switch widget.
  bool? switchValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}

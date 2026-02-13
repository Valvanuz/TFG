import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'registrar_parto_widget.dart' show RegistrarPartoWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RegistrarPartoModel extends FlutterFlowModel<RegistrarPartoWidget> {
  ///  Local state fields for this component.

  DateTime? fechaParto;

  String usarCelo = 'No';

  bool padreInterno = false;

  DocumentReference? padreRef;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Firestore Query - Query a collection] action in RegistrarParto widget.
  List<CeloRecord>? ultimoCeloInseminado;
  DateTime? datePicked;
  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController;
  // State field(s) for Switch widget.
  bool? switchValue;
  // State field(s) for nombreToroExt widget.
  FocusNode? nombreToroExtFocusNode;
  TextEditingController? nombreToroExtTextController;
  String? Function(BuildContext, String?)? nombreToroExtTextControllerValidator;
  // State field(s) for crotalToroExt widget.
  FocusNode? crotalToroExtFocusNode;
  TextEditingController? crotalToroExtTextController;
  String? Function(BuildContext, String?)? crotalToroExtTextControllerValidator;
  // State field(s) for sexo widget.
  String? sexoValue;
  FormFieldController<String>? sexoValueController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  // Stores action output result for [Validate Form] action in Container widget.
  bool? formValidado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nombreToroExtFocusNode?.dispose();
    nombreToroExtTextController?.dispose();

    crotalToroExtFocusNode?.dispose();
    crotalToroExtTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController3?.dispose();
  }

  /// Additional helper methods.
  String? get radioButtonValue => radioButtonValueController?.value;
}

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'registrar_celo_widget.dart' show RegistrarCeloWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RegistrarCeloModel extends FlutterFlowModel<RegistrarCeloWidget> {
  ///  Local state fields for this component.

  DateTime? fechaProximoCeloCalculada;

  DateTime? fechaCelo;

  DateTime? fechaAviso;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  DateTime? datePicked;
  // State field(s) for SwitchInseminacion widget.
  bool? switchInseminacionValue;
  // State field(s) for SwitchToro widget.
  bool? switchToroValue;
  // State field(s) for nombreToroExterno widget.
  FocusNode? nombreToroExternoFocusNode;
  TextEditingController? nombreToroExternoTextController;
  String? Function(BuildContext, String?)?
      nombreToroExternoTextControllerValidator;
  // State field(s) for crotalToroExterno widget.
  FocusNode? crotalToroExternoFocusNode;
  TextEditingController? crotalToroExternoTextController;
  String? Function(BuildContext, String?)?
      crotalToroExternoTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nombreToroExternoFocusNode?.dispose();
    nombreToroExternoTextController?.dispose();

    crotalToroExternoFocusNode?.dispose();
    crotalToroExternoTextController?.dispose();
  }
}

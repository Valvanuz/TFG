import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/medicamento_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'detalle_tratamiento_veterinario_widget.dart'
    show DetalleTratamientoVeterinarioWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DetalleTratamientoVeterinarioModel
    extends FlutterFlowModel<DetalleTratamientoVeterinarioWidget> {
  ///  Local state fields for this page.

  DateTime? fechaFin;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  DateTime? datePicked;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

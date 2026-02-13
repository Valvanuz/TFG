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
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'ficha_estado_mamas_widget.dart' show FichaEstadoMamasWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FichaEstadoMamasModel extends FlutterFlowModel<FichaEstadoMamasWidget> {
  ///  Local state fields for this page.

  DateTime? fechaFinalizacion;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  DateTime? datePicked;
  // State field(s) for di widget.
  int? diValue;
  FormFieldController<int>? diValueController;
  // State field(s) for dd widget.
  int? ddValue;
  FormFieldController<int>? ddValueController;
  // State field(s) for ti widget.
  int? tiValue;
  FormFieldController<int>? tiValueController;
  // State field(s) for td widget.
  int? tdValue;
  FormFieldController<int>? tdValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

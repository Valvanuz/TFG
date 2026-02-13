import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'venta_widget.dart' show VentaWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class VentaModel extends FlutterFlowModel<VentaWidget> {
  ///  Local state fields for this component.

  DateTime? fechaVenta;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  DateTime? datePicked;
  // State field(s) for precio widget.
  FocusNode? precioFocusNode;
  TextEditingController? precioTextController;
  String? Function(BuildContext, String?)? precioTextControllerValidator;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for destino widget.
  FocusNode? destinoFocusNode;
  TextEditingController? destinoTextController;
  String? Function(BuildContext, String?)? destinoTextControllerValidator;
  // Stores action output result for [Validate Form] action in Container widget.
  bool? formValidado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    precioFocusNode?.dispose();
    precioTextController?.dispose();

    destinoFocusNode?.dispose();
    destinoTextController?.dispose();
  }
}

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import '/index.dart';
import 'pagina_inicio_widget.dart' show PaginaInicioWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PaginaInicioModel extends FlutterFlowModel<PaginaInicioWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  // State field(s) for contrasenha widget.
  FocusNode? contrasenhaFocusNode;
  TextEditingController? contrasenhaTextController;
  late bool contrasenhaVisibility;
  String? Function(BuildContext, String?)? contrasenhaTextControllerValidator;
  // State field(s) for emailRegistro widget.
  FocusNode? emailRegistroFocusNode;
  TextEditingController? emailRegistroTextController;
  String? Function(BuildContext, String?)? emailRegistroTextControllerValidator;
  // State field(s) for contrasenhaRegistro widget.
  FocusNode? contrasenhaRegistroFocusNode;
  TextEditingController? contrasenhaRegistroTextController;
  late bool contrasenhaRegistroVisibility;
  String? Function(BuildContext, String?)?
      contrasenhaRegistroTextControllerValidator;
  // State field(s) for confirmacionContrasenha widget.
  FocusNode? confirmacionContrasenhaFocusNode;
  TextEditingController? confirmacionContrasenhaTextController;
  late bool confirmacionContrasenhaVisibility;
  String? Function(BuildContext, String?)?
      confirmacionContrasenhaTextControllerValidator;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  GanaderiasRecord? ganaderiaCreada;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  UsuariosRecord? usuCreado;

  @override
  void initState(BuildContext context) {
    contrasenhaVisibility = false;
    contrasenhaRegistroVisibility = false;
    confirmacionContrasenhaVisibility = false;
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    emailFocusNode?.dispose();
    emailTextController?.dispose();

    contrasenhaFocusNode?.dispose();
    contrasenhaTextController?.dispose();

    emailRegistroFocusNode?.dispose();
    emailRegistroTextController?.dispose();

    contrasenhaRegistroFocusNode?.dispose();
    contrasenhaRegistroTextController?.dispose();

    confirmacionContrasenhaFocusNode?.dispose();
    confirmacionContrasenhaTextController?.dispose();
  }
}

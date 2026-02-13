import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'censo_animales_widget.dart' show CensoAnimalesWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:text_search/text_search.dart';

class CensoAnimalesModel extends FlutterFlowModel<CensoAnimalesWidget> {
  ///  Local state fields for this page.

  String sexoFiltro = 'Todos';

  String? busqueda;

  bool buscando = false;

  List<AnimalRecord> listaAnimales = [];
  void addToListaAnimales(AnimalRecord item) => listaAnimales.add(item);
  void removeFromListaAnimales(AnimalRecord item) => listaAnimales.remove(item);
  void removeAtIndexFromListaAnimales(int index) =>
      listaAnimales.removeAt(index);
  void insertAtIndexInListaAnimales(int index, AnimalRecord item) =>
      listaAnimales.insert(index, item);
  void updateListaAnimalesAtIndex(int index, Function(AnimalRecord) updateFn) =>
      listaAnimales[index] = updateFn(listaAnimales[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in CensoAnimales widget.
  UsuariosRecord? usuarioActual;
  // Stores action output result for [Firestore Query - Query a collection] action in CensoAnimales widget.
  List<AnimalRecord>? queryAnimales;
  // State field(s) for nombreGanaderia widget.
  FocusNode? nombreGanaderiaFocusNode;
  TextEditingController? nombreGanaderiaTextController;
  String? Function(BuildContext, String?)?
      nombreGanaderiaTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  List<AnimalRecord> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nombreGanaderiaFocusNode?.dispose();
    nombreGanaderiaTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController2?.dispose();
  }
}

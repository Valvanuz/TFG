import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'mis_recetas_widget.dart' show MisRecetasWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MisRecetasModel extends FlutterFlowModel<MisRecetasWidget> {
  ///  Local state fields for this page.

  List<DocumentReference> recetasSeleccionadas = [];
  void addToRecetasSeleccionadas(DocumentReference item) =>
      recetasSeleccionadas.add(item);
  void removeFromRecetasSeleccionadas(DocumentReference item) =>
      recetasSeleccionadas.remove(item);
  void removeAtIndexFromRecetasSeleccionadas(int index) =>
      recetasSeleccionadas.removeAt(index);
  void insertAtIndexInRecetasSeleccionadas(int index, DocumentReference item) =>
      recetasSeleccionadas.insert(index, item);
  void updateRecetasSeleccionadasAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      recetasSeleccionadas[index] = updateFn(recetasSeleccionadas[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

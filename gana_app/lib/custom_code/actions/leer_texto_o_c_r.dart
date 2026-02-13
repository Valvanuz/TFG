// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:path_provider/path_provider.dart';

// quiero que al darle a un icono se abra la camara, tome una foto y me saque los campos  que ha vistopara ponerlos en un text

import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';

Future<String> leerTextoOCR(FFUploadedFile imagen) async {
  if (imagen.bytes == null) {
    return '';
  }

  // Guardar archivo temporal
  final tempDir = await getTemporaryDirectory();
  final filePath = '${tempDir.path}/temp_image.jpg';
  final file = File(filePath);
  await file.writeAsBytes(imagen.bytes!);

  // Crear recognizer
  final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);

  // Procesar imagen
  final inputImage = InputImage.fromFile(file);
  final RecognizedText recognizedText =
      await textRecognizer.processImage(inputImage);

  // Cerrar recognizer
  textRecognizer.close();

  return recognizedText.text;
}

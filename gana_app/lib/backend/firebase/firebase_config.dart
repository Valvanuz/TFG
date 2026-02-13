import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCp1rjrkYha2u9o_saBK9tv5L2eXldymzU",
            authDomain: "ganaderiaapp-40ff1.firebaseapp.com",
            projectId: "ganaderiaapp-40ff1",
            storageBucket: "ganaderiaapp-40ff1.firebasestorage.app",
            messagingSenderId: "481172964545",
            appId: "1:481172964545:web:d806bd15d808fe493a0040",
            measurementId: "G-RS8TDQGHMR"));
  } else {
    await Firebase.initializeApp();
  }
}

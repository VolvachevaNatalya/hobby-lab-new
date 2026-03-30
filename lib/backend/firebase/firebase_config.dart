import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDmbJ83QJ5CGVsj6bG-idlpRHZQhec3f0A",
            authDomain: "shebeauty-dbc31.firebaseapp.com",
            projectId: "shebeauty-dbc31",
            storageBucket: "shebeauty-dbc31.firebasestorage.app",
            messagingSenderId: "481698479053",
            appId: "1:481698479053:web:0affd6df7657a097ac2284",
            measurementId: "G-4BZDCBJ7NH"));
  } else {
    await Firebase.initializeApp();
  }
}

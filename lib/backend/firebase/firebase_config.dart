import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCV_rrXHpZhUtAcLhzllEGD2CtWYPyH2IA",
            authDomain: "instaclone-1f5d3.firebaseapp.com",
            projectId: "instaclone-1f5d3",
            storageBucket: "instaclone-1f5d3.firebasestorage.app",
            messagingSenderId: "732945270792",
            appId: "1:732945270792:web:4418ea72270e3aa27329bd",
            measurementId: "G-ZXVQ3LRHVV"));
  } else {
    await Firebase.initializeApp();
  }
}

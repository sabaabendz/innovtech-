import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBUyqMVXg17Gtf-eAVJvKKriBS1lk9rQXc",
            authDomain: "innovtech-p6csqu.firebaseapp.com",
            projectId: "innovtech-p6csqu",
            storageBucket: "innovtech-p6csqu.firebasestorage.app",
            messagingSenderId: "1039639794591",
            appId: "1:1039639794591:web:baa14c990dc586bf10e3aa",
            measurementId: "G-9R157M0RTE"));
  } else {
    await Firebase.initializeApp();
  }
}

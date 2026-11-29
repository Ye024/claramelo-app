import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCqf5ymKDRn2AF5SYih-S6QRU6UK0KUkjw",
            authDomain: "claramelo-258f5.firebaseapp.com",
            projectId: "claramelo-258f5",
            storageBucket: "claramelo-258f5.firebasestorage.app",
            messagingSenderId: "1009844263880",
            appId: "1:1009844263880:web:314a515092a1220c2b3efd",
            measurementId: "G-LTX1DQ4B7K"));
  } else {
    await Firebase.initializeApp();
  }
}

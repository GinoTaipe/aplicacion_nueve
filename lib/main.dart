import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: kIsWeb ? const FirebaseOptions(
      apiKey: "AIzaSyDA3WRgS4NyWuJxZH-2R4P3b_jmVdCKHGs",
      authDomain: "ejemplo1-60e98.firebaseapp.com",
      projectId: "ejemplo1-60e98",
      storageBucket: "ejemplo1-60e98.firebasestorage.app",
      messagingSenderId: "486527261776",
      appId: "1:486527261776:web:c91f1fc5d461185ccac555",
    ) : null,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplicación Firestore',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomePage(),
    );
  }
}


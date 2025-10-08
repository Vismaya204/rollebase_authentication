import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:rollebase_authentication/firebase_options.dart';
import 'package:rollebase_authentication/register_screen.dart';

void main() async{await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Register(),debugShowCheckedModeBanner: false,
      
    );
  }
}

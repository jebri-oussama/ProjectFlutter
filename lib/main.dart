import 'package:flutter/material.dart';

import 'pages/signup.dart';
import 'pages/login.dart';
import 'pages/home.dart'; 
import 'pages/bibliotheque.dart';
import 'pages/product_details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Workshops 5GamiX',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginPage(),
        '/signup': (_) => const Signup(),
        '/home': (_) => const Home(),            
        '/bibliotheque': (_) => const Bibliotheque(), 
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'login.dart';
import 'home.dart';
import 'entrega.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Paquexpress',
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),

      // Pantalla inicial
      initialRoute: '/login',

      // Rutas de la app
      routes: {
        '/login': (context) => LoginPage(),
        '/home': (context) => HomePage(),
      },
    );
  }
}
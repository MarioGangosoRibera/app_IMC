import 'package:app/Pantalla_ajustes.dart';
import 'package:app/Pantalla_formulario.dart';
import 'package:app/Pantalla_imc.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App de salud',
      routes: {
        '/': (context) => PantallaFormulario(),
        '/imc': (context) => PantallaIMC(),
        '/ajustes': (context) => PantallaAjustes()
      },
      initialRoute: '/',
    );
  }
}

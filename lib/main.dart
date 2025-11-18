import 'package:flutter/material.dart';

// Importa tus ejercicios

import 'ejercicio_dart_1.dart';
import 'ejercicio_dart_2.dart';
import 'ejercicio_dart_3.dart';
import 'ejercicio_dart_4.dart';
import 'ejercicio_dart_5.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Menú de Ejercicios',
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú de Ejercicios'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Botones de navegación a los ejercicios
          _buildButton(context, "Ejercicio 1: Calculadora IMC", Ejercicio1Page()),
          _buildButton(context, "Ejercicio 2: Validador de Contraseñas", EjercicioDart2()),
          _buildButton(context, "Ejercicio 3: Lista de Tareas", EjercicioDart3()),
          _buildButton(context, "Ejercicio 4: Biblioteca", EjercicioDart4()),
          _buildButton(context, "Ejercicio 5: Carrito de Compras", EjercicioDart5()),
        ],
      ),
    );
  }

  // Método para crear botones
  Widget _buildButton(BuildContext context, String title, Widget screen) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 15),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => screen),
          );
        },
        child: Text(title, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}

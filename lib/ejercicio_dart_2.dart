import 'package:flutter/material.dart';

class EjercicioDart2 extends StatefulWidget {
  const EjercicioDart2({super.key});

  @override
  State<EjercicioDart2> createState() => _EjercicioDart2State();
}

class _EjercicioDart2State extends State<EjercicioDart2> {
  final TextEditingController passwordController = TextEditingController();
  String mensaje = '';

  bool validarContrasena(String password) {
    // Mínimo 8 caracteres, al menos una mayúscula, una minúscula, un número y un carácter especial
    final pattern =
        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$';
    final regex = RegExp(pattern);
    return regex.hasMatch(password);
  }

  void _validar() {
    final password = passwordController.text;
    if (validarContrasena(password)) {
      setState(() {
        mensaje = "✅ Contraseña válida";
      });
    } else {
      setState(() {
        mensaje =
            "❌ Contraseña inválida. Debe tener mínimo 8 caracteres, una mayúscula, una minúscula, un número y un carácter especial.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Validador de Contraseñas'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Ingresa tu contraseña',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _validar,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: const Text('Validar'),
            ),
            const SizedBox(height: 20),
            Text(
              mensaje,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

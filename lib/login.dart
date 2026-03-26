import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'home.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final TextEditingController correo = TextEditingController();
  final TextEditingController password = TextEditingController();

  bool loading = false;

  Future<void> login() async {
    if (correo.text.isEmpty || password.text.isEmpty) {
      mostrarMensaje("Completa todos los campos");
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      var res = await http.post(
        Uri.parse("http://192.168.1.177:8000/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "correo": correo.text,
          "password": password.text
        }),
      );

      print("RESPUESTA API: ${res.body}");

      var data = jsonDecode(res.body);

      if (data["mensaje"] == "Login correcto") {

        mostrarMensaje("Bienvenido ✅");

        // NAVEGACIÓN CORREGIDA
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => HomePage()),
        );

      } else {
        mostrarMensaje("Correo o contraseña incorrectos");
      }

    } catch (e) {
      print("ERROR: $e"); // DEBUG
      mostrarMensaje("Error de conexión con la API");
    }

    setState(() {
      loading = false;
    });
  }

  void mostrarMensaje(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.blueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [

                // TÍTULO
                Text(
                  "Paquexpress",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "Iniciar sesión",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                  ),
                ),

                SizedBox(height: 30),

                // CARD
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                      )
                    ],
                  ),
                  child: Column(
                    children: [

                      // CORREO
                      TextField(
                        controller: correo,
                        decoration: InputDecoration(
                          labelText: "Correo",
                          prefixIcon: Icon(Icons.email),
                          border: OutlineInputBorder(),
                        ),
                      ),

                      SizedBox(height: 15),

                      // PASSWORD
                      TextField(
                        controller: password,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: "Contraseña",
                          prefixIcon: Icon(Icons.lock),
                          border: OutlineInputBorder(),
                        ),
                      ),

                      SizedBox(height: 20),

                      // BOTÓN
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: loading ? null : login,
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 15),
                          ),
                          child: loading
                              ? CircularProgressIndicator(color: Colors.white)
                              : Text("Entrar"),
                        ),
                      ),

                    ],
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
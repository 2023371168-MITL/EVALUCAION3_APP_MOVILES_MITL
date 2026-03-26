import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

class EntregaPage extends StatefulWidget {
  final int paqueteId;

  EntregaPage(this.paqueteId);

  @override
  _EntregaPageState createState() => _EntregaPageState();
}

class _EntregaPageState extends State<EntregaPage> {

  XFile? foto;
  double lat = 0;
  double lon = 0;
  String direccion = "";
  bool loading = false;

  // TOMAR FOTO
  Future<void> tomarFoto() async {
    final picker = ImagePicker();
    foto = await picker.pickImage(source: ImageSource.camera);
    setState(() {});
  }

  // OBTENER GPS + DIRECCIÓN
  Future<void> obtenerGPS() async {

    bool servicio = await Geolocator.isLocationServiceEnabled();
    if (!servicio) {
      mostrar("Activa el GPS");
      return;
    }

    LocationPermission permiso = await Geolocator.checkPermission();
    if (permiso == LocationPermission.denied) {
      permiso = await Geolocator.requestPermission();
    }

    if (permiso == LocationPermission.denied ||
        permiso == LocationPermission.deniedForever) {
      mostrar("Permiso denegado");
      return;
    }

    Position pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.best,
    );

    lat = pos.latitude;
    lon = pos.longitude;

    try {
      List<Placemark> places =
          await placemarkFromCoordinates(lat, lon);

      Placemark p = places[0];

      direccion =
          "${p.street}, ${p.locality}, ${p.country}";
    } catch (e) {
      direccion = "Sin dirección";
    }

    print("LAT: $lat");
    print("LON: $lon");
    print("DIR: $direccion");

    setState(() {});
  }

  // ENVIAR ENTREGA
  Future<void> enviarEntrega() async {

    if (foto == null) {
      mostrar("Toma una foto primero");
      return;
    }

    if (lat == 0 && lon == 0) {
      mostrar("Obtén GPS primero");
      return;
    }

    if (direccion.isEmpty) {
      mostrar("Obtén dirección primero");
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      print("ENVIANDO DIRECCION: $direccion");

      var res = await http.post(
        Uri.parse("http://192.168.1.177:8000/entrega"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "usuario_clave": 1,
          "paquete_clave": widget.paqueteId,
          "foto": "foto.jpg",
          "latitud": lat,
          "longitud": lon,
          "direccion": direccion //  CLAVE
        }),
      );

      print("STATUS: ${res.statusCode}");
      print("RESPUESTA: ${res.body}");

      if (res.statusCode == 200) {
        mostrar("Entrega guardada ✅");
        Navigator.pop(context);
      } else {
        mostrar("Error al guardar");
      }

    } catch (e) {
      print("ERROR: $e");
      mostrar("Error de conexión");
    }

    setState(() {
      loading = false;
    });
  }

  // MENSAJES
  void mostrar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Entregar paquete")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [

              // FOTO
              if (foto != null)
                Image.file(
                  File(foto!.path),
                  height: 150,
                ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: tomarFoto,
                child: Text("📸 Tomar Foto"),
              ),

              SizedBox(height: 10),

              ElevatedButton(
                onPressed: obtenerGPS,
                child: Text("📍 Obtener GPS"),
              ),

              SizedBox(height: 15),

              Text("Lat: $lat"),
              Text("Lon: $lon"),

              SizedBox(height: 10),

              Text(
                "Dirección:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(direccion),

              SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: loading ? null : enviarEntrega,
                  child: loading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text("🚚 Entregar"),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
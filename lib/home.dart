import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'entrega.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List paquetes = [];

  @override
  void initState() {
    super.initState();
    getPaquetes();
  }

  Future<void> getPaquetes() async {
    try {
      var res = await http.get(
        Uri.parse("http://192.168.1.177:8000/paquetes")
      );

      print("DATOS API: ${res.body}");

      var data = jsonDecode(res.body);

      setState(() {
        paquetes = data;
      });

    } catch (e) {
      print("ERROR: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Paquetes")),

      body: paquetes.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: paquetes.length,
              itemBuilder: (context, i) {
                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(paquetes[i]["direccion"]),
                    subtitle: Text("Estado: ${paquetes[i]["estado"]}"),
                    leading: Icon(Icons.local_shipping),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EntregaPage(paquetes[i]["clave"]),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
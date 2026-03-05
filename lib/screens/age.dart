import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AgeScreen extends StatefulWidget {
  const AgeScreen({super.key});

  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> {
  String category = "";
  int age = 0;
  String image = "";

  Future<void> predictAge(String name) async {

  if (name.isEmpty || RegExp(r'[0-9]').hasMatch(name)) {
    setState(() {
      category = "Ingrese un nombre válido";
      age = 0;
      image = "";
    });
    return;
  }

  final response =
      await http.get(Uri.parse("https://api.agify.io/?name=$name"));

  final data = json.decode(response.body);

  setState(() {
    age = data["age"] ?? 0;

    if (age == 0) {
      category = "No se pudo predecir edad";
      image = "";
    } else if (age < 30) {
      category = "Joven";
      image = "assets/images/joven.jpg";
    } else if (age < 60) {
      category = "Adulto";
      image = "assets/images/adulto.jpg";
    } else {
      category = "Anciano";
      image = "assets/images/anciano.jpg";
    }
  });
}

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Edad")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: controller),
            ElevatedButton(
                onPressed: () => predictAge(controller.text),
                child: const Text("Predecir")),
            Text("Edad: $age"),
            Text(category),
            if (image.isNotEmpty) Image.asset(image, height: 100)
          ],
        ),
      ),
    );
  }
}
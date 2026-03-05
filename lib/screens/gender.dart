import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  String result = "";
  Color bgColor = Colors.white;

  Future<void> predictGender(String name) async {
    final response =
        await http.get(Uri.parse("https://api.genderize.io/?name=$name"));

    final data = json.decode(response.body);

    setState(() {
      if (data["gender"] == "male") {
        bgColor = Colors.blue;
        result = "Masculino";
      } else {
        bgColor = Colors.pink;
        result = "Femenino";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(title: const Text("Género")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: controller),
            ElevatedButton(
                onPressed: () => predictGender(controller.text),
                child: const Text("Predecir")),
            Text(result, style: const TextStyle(fontSize: 22))
          ],
        ),
      ),
    );
  }
}
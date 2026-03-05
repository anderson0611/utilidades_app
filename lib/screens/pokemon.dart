import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:audioplayers/audioplayers.dart';

class PokemonScreen extends StatefulWidget {
  const PokemonScreen({super.key});

  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  String image = "";
  String name = "";
  int baseExp = 0;
  List abilities = [];
  String soundUrl = "";
  final player = AudioPlayer();
  TextEditingController controller = TextEditingController();

  Future<void> fetchPokemon(String pokemon) async {
  if (pokemon.isEmpty) return;

  final response = await http.get(
    Uri.parse("https://pokeapi.co/api/v2/pokemon/$pokemon"),
  );

  if (response.statusCode != 200) {
    setState(() {
      name = "Pokémon no encontrado";
      image = "";
      abilities = [];
    });
    return;
  }

  final data = json.decode(response.body);

  setState(() {
    name = data["name"];
    image = data["sprites"]["front_default"] ?? "";
    baseExp = data["base_experience"] ?? 0;
    abilities = data["abilities"];
    soundUrl = data["cries"]["latest"] ?? "";
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pokémon")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: controller),
            ElevatedButton(
              onPressed: () => fetchPokemon(controller.text),
              child: const Text("Buscar"),
            ),
            if (image.isNotEmpty) Image.network(image),
            Text("Nombre: $name"),
            Text("Experiencia base: $baseExp"),
            const SizedBox(height: 10),
            const Text("Habilidades:"),
            for (var ability in abilities)
              Text(ability["ability"]["name"]),
            ElevatedButton(
              onPressed: () {
                player.play(UrlSource(soundUrl));
              },
              child: const Text("Reproducir sonido"),
            )
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'gender.dart';
import 'age.dart';
import 'universities.dart';
import 'weather.dart';
import 'pokemon.dart';
import 'wordpress.dart';
import 'about.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Couteau App")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.asset("assets/images/toolbox.jpg", height: 150),
          const SizedBox(height: 20),
          _button(context, "Predecir Género", const GenderScreen()),
          _button(context, "Predecir Edad", const AgeScreen()),
          _button(context, "Universidades", const UniversityScreen()),
          _button(context, "Clima RD", const WeatherScreen()),
          _button(context, "Pokémon", const PokemonScreen()),
          _button(context, "Noticias WordPress", const WordpressScreen()),
          _button(context, "Acerca de", const AboutScreen()),
        ],
      ),
    );
  }

  Widget _button(BuildContext context, String text, Widget screen) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (_) => screen));
        },
        child: Text(text),
      ),
    );
  }
}
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {

  final TextEditingController controller = TextEditingController();

  String temperature = "";
  String description = "";
  String humidity = "";
  String wind = "";
  String feelsLike = "";

  bool isLoading = false;

  Future<void> fetchWeather(String city) async {
    if (city.isEmpty) return;

    setState(() {
      isLoading = true;
    });

    try {
      final apiKey = "59399f65fbbf3f5c90a22da265119f43"; // 👈 PON TU API KEY AQUI
      final encodedCity = Uri.encodeComponent(city);

      final response = await http.get(
        Uri.parse(
          "https://api.openweathermap.org/data/2.5/weather?q=$encodedCity&appid=$apiKey&units=metric&lang=es",
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        setState(() {
          temperature = data["main"]["temp"].toString();
          feelsLike = data["main"]["feels_like"].toString();
          humidity = data["main"]["humidity"].toString();
          wind = data["wind"]["speed"].toString();
          description = data["weather"][0]["description"];
        });
      } else {
        print("Error: ${response.body}");
      }
    } catch (e) {
      print("Error: $e");
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Clima"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Ciudad",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () => fetchWeather(controller.text),
              child: const Text("Buscar Clima"),
            ),

            const SizedBox(height: 20),

            if (isLoading)
              const CircularProgressIndicator(),

            if (!isLoading && temperature.isNotEmpty)
              Column(
                children: [
                  Text("🌡 Temperatura: $temperature °C",
                      style: const TextStyle(fontSize: 18)),
                  Text("🤒 Sensación térmica: $feelsLike °C",
                      style: const TextStyle(fontSize: 18)),
                  Text("💧 Humedad: $humidity %",
                      style: const TextStyle(fontSize: 18)),
                  Text("🌬 Viento: $wind m/s",
                      style: const TextStyle(fontSize: 18)),
                  Text("🌥 Clima: $description",
                      style: const TextStyle(fontSize: 18)),
                ],
              ),

          ],
        ),
      ),
    );
  }
}
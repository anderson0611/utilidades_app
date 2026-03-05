import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class UniversityScreen extends StatefulWidget {
  const UniversityScreen({super.key});

  @override
  State<UniversityScreen> createState() => _UniversityScreenState();
}

class _UniversityScreenState extends State<UniversityScreen> {

  List universities = [];
  TextEditingController controller = TextEditingController();
  bool loading = false;

  Future<void> fetchUniversities(String country) async {
  try {
    final encodedCountry = Uri.encodeComponent(country);

    final response = await http.get(
      Uri.parse("http://universities.hipolabs.com/search?country=$encodedCountry"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      setState(() {
        universities = data;
      });
    } else {
      print("Error: ${response.statusCode}");
    }
  } catch (e) {
    print("Error: $e");
  }
}

  Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Universidades")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [

            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Country in English",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () => fetchUniversities(controller.text),
              child: const Text("Buscar"),
            ),

            const SizedBox(height: 10),

            if (loading)
              const CircularProgressIndicator(),

            if (!loading && universities.isEmpty)
              const Text("No se encontraron universidades"),

            Expanded(
              child: ListView.builder(
                itemCount: universities.length,
                itemBuilder: (context, index) {

                  return Card(
                    child: ListTile(
                      title: Text(universities[index]["name"] ?? ""),
                      subtitle: Text(
                        (universities[index]["domains"] as List).isNotEmpty
                            ? universities[index]["domains"][0]
                            : "",
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.open_in_new),
                        onPressed: () {
                          if ((universities[index]["web_pages"] as List).isNotEmpty) {
                            openUrl(universities[index]["web_pages"][0]);
                          }
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
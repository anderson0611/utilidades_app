import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class WordpressScreen extends StatefulWidget {
  const WordpressScreen({super.key});

  @override
  State<WordpressScreen> createState() => _WordpressScreenState();
}

class _WordpressScreenState extends State<WordpressScreen> {
  List posts = [];

  Future<void> fetchPosts() async {
    final response = await http.get(Uri.parse(
        "https://kinsta.com/wp-json/wp/v2/posts?per_page=3"));

    final data = json.decode(response.body);

    setState(() {
      posts = data;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

  Future<void> openUrl(String url) async {
    await launchUrl(Uri.parse(url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Noticias WordPress")),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          Image.asset("assets/images/wordpress_logo.jpg", height: 80),
          for (var post in posts)
            Card(
              child: ListTile(
                title: Text(post["title"]["rendered"]),
                subtitle: Text(post["excerpt"]["rendered"]
                    .replaceAll(RegExp(r'<[^>]*>'), "")),
                trailing: IconButton(
                  icon: const Icon(Icons.open_in_new),
                  onPressed: () => openUrl(post["link"]),
                ),
              ),
            )
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Acerca de")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CircleAvatar(
              radius: 70,
              backgroundImage:
                  AssetImage("assets/images/mi_foto.jpg"),
            ),
            SizedBox(height: 20),
            Text("Anderson De la Paz",
                style: TextStyle(fontSize: 22)),
            Text("Email: ander016042@gmail.com"),
            Text("Tel: 809-902-3380"),
            Text("GitHub: github.com/anderson0611"),
          ],
        ),
      ),
    );
  }
}
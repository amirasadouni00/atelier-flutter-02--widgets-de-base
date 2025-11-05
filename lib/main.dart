import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Hello life 😊', style: TextStyle(fontSize: 18)),

              SizedBox(height: 20), // petit espace

              Container(
                margin: EdgeInsets.all(20),
                padding: EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 8, 106, 199),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Text(
                  'Boite stylisée avec Container',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 80, 197, 3),
                    fontSize: 18,
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.all(20),
                padding: EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 199, 8, 126),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Text(
                  'Boite stylisée avec Container',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 3, 136, 197),
                    fontSize: 18,
                  ),
                ),
              ),
              SizedBox(height: 20), // espace avant le Stack

              Stack(
                alignment: Alignment.center,
                children: [
                  Container(width: 200, height: 200, color: Colors.blueAccent),
                  Icon(
                    Icons.star,
                    size: 100,
                    color: const Color.fromARGB(255, 255, 7, 131),
                  ),
                  Text(
                    'Superposé !',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

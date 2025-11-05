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
                  SizedBox(height: 20), // espace avant la Row
                  SizedBox(height: 20), // espace avant la deuxième colonne

                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text('Titre principal', style: TextStyle(fontSize: 22)),
                      SizedBox(height: 20),
                      Text('Sous-titre ou description'),
                      Icon(Icons.thumb_up, color: Colors.green, size: 40),
                    ],
                  ),

                  Container(width: 200, height: 200, color: Colors.blueAccent),
                  Icon(
                    Icons.star,
                    size: 100,
                    color: const Color.fromARGB(255, 7, 255, 48),
                  ),
                  Text(
                    'Superposé !',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.home,
                    color: const Color.fromARGB(255, 223, 6, 96),
                    size: 40,
                  ),
                  Icon(
                    Icons.star,
                    color: const Color.fromARGB(33, 18, 4, 204),
                    size: 40,
                  ),
                  Icon(
                    Icons.settings,
                    color: const Color.fromARGB(255, 165, 1, 1),
                    size: 40,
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

import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          // évite le notch/status bar
          child: SingleChildScrollView(
            // évite l'overflow et permet de scroller
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),

                  const Text('Hello life 😊', style: TextStyle(fontSize: 18)),

                  const SizedBox(height: 20),

                  // Container 1
                  Container(
                    margin: const EdgeInsets.all(20),
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 8, 106, 199),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Text(
                      'Boite stylisée avec Container',
                      style: TextStyle(
                        color: Color.fromARGB(255, 80, 197, 3),
                        fontSize: 18,
                      ),
                    ),
                  ),

                  // Container 2
                  Container(
                    margin: const EdgeInsets.all(20),
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 199, 8, 126),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Text(
                      'Boite stylisée avec Container',
                      style: TextStyle(
                        color: Color.fromARGB(255, 3, 136, 197),
                        fontSize: 18,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Stack superposé
                  Stack(
                    alignment: Alignment.center,
                    children: const [
                      SizedBox(
                        width: 200,
                        height: 200,
                        child: ColoredBox(color: Colors.blueAccent),
                      ),
                      Icon(
                        Icons.star,
                        size: 100,
                        color: Color.fromARGB(255, 7, 255, 48),
                      ),
                      Text(
                        'Superposé !',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Row d'icônes
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: const [
                      Icon(
                        Icons.home,
                        color: Color.fromARGB(255, 223, 6, 96),
                        size: 40,
                      ),
                      Icon(
                        Icons.star,
                        color: Color.fromARGB(33, 18, 4, 204),
                        size: 40,
                      ),
                      Icon(
                        Icons.settings,
                        color: Color.fromARGB(255, 165, 1, 1),
                        size: 40,
                      ),
                      Icon(
                        Icons.hub_sharp,
                        color: Color.fromARGB(33, 18, 4, 204),
                        size: 40,
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Deuxième colonne
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: const [
                      Text('Titre principal', style: TextStyle(fontSize: 22)),
                      SizedBox(height: 20),
                      Text('Sous-titre ou description'),
                      Icon(Icons.thumb_up, color: Colors.green, size: 40),
                    ],
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

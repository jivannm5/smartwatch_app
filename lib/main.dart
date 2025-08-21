//smartwatch

import 'package:flutter/material.dart';
import 'agua.dart';
import 'frutas.dart';
import 'ejercicio.dart';
import 'dormir.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de salud',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Salud'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double vasosTomados = 3;
  double metaVasos = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Actividad diaria
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                color: Colors.teal[100],
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Text(
                        'Actividad diaria',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Icon(
                                Icons.directions_walk,
                                size: 28,
                                color: Colors.teal[800],
                              ),
                              SizedBox(height: 4),
                              Text(
                                '7500 pasos',
                                style: TextStyle(fontSize: 10),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Icon(
                                Icons.local_fire_department,
                                size: 28,
                                color: Colors.orange,
                              ),
                              SizedBox(height: 4),
                              Text('300 kcal', style: TextStyle(fontSize: 10)),
                            ],
                          ),
                          Column(
                            children: [
                              Icon(
                                Icons.bedtime,
                                size: 28,
                                color: Colors.purple,
                              ),
                              SizedBox(height: 4),
                              Text(
                                '7 hrs sueño',
                                style: TextStyle(fontSize: 10),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12),
              // Seguimiento de agua
              GestureDetector(
                onTap: () async {
                  final result = await Navigator.push<double>(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          WaterScreen(vasosIniciales: vasosTomados),
                    ),
                  );
                  if (result != null) {
                    setState(() {
                      vasosTomados = result;
                    });
                  }
                },
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.blue[100],
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Agua diaria',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        LinearProgressIndicator(
                          value: vasosTomados / metaVasos,
                          backgroundColor: Colors.blue[50],
                          color: Colors.blue,
                          minHeight: 6,
                        ),
                        SizedBox(height: 6),
                        Text(
                          '${vasosTomados.toInt()}/${metaVasos.toInt()} vasos',
                          style: TextStyle(fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12),
              // Consejos de salud
              Text(
                'Consejos',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6),
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  children: [
                    _tipCard(context, 'Frutas y verduras', Icons.local_dining),
                    _tipCard(context, 'Ejercicio diario', Icons.fitness_center),
                    _tipCard(context, 'Duerme bien', Icons.bedtime),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tipCard(BuildContext context, String text, IconData icon) {
    return GestureDetector(
      onTap: () {
        if (text == 'Frutas y verduras') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FrutasScreen()),
          );
        } else if (text == 'Ejercicio diario') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const EjercicioScreen()),
          );
        } else if (text == 'Duerme bien') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const DuermeBienScreen()),
          );
        }
      },
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          color: Colors.orange[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 28, color: Colors.orange[800]),
              SizedBox(height: 6),
              Text(
                text,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

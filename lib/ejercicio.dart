import 'package:flutter/material.dart';

class EjercicioScreen extends StatelessWidget {
  const EjercicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Beneficios del ejercicio',
          style: TextStyle(fontSize: 14),
        ),
        backgroundColor: Colors.red[400],
        toolbarHeight: 40, // más compacta para smartwatch
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                '5 beneficios de hacer ejercicio diario:',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6),
              Text(
                '1. Mejora la salud cardiovascular:\nFortalece el corazón y mejora la circulación.',
                style: TextStyle(fontSize: 10),
              ),
              SizedBox(height: 4),
              Text(
                '2. Control de peso:\nAyuda a quemar calorías y mantener un peso saludable.',
                style: TextStyle(fontSize: 10),
              ),
              SizedBox(height: 4),
              Text(
                '3. Fortalecimiento muscular y óseo:\nIncrementa la fuerza y la resistencia de músculos y huesos.',
                style: TextStyle(fontSize: 10),
              ),
              SizedBox(height: 4),
              Text(
                '4. Mejora la salud mental:\nReduce estrés, ansiedad y depresión, aumentando el bienestar general.',
                style: TextStyle(fontSize: 10),
              ),
              SizedBox(height: 4),
              Text(
                '5. Aumento de energía y resistencia:\nMejora la vitalidad y la capacidad para actividades diarias.',
                style: TextStyle(fontSize: 10),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

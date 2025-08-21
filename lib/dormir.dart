import 'package:flutter/material.dart';

class DuermeBienScreen extends StatelessWidget {
  const DuermeBienScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Duerme Bien', style: TextStyle(fontSize: 12)),
        backgroundColor: Colors.deepPurple[400],
        toolbarHeight: 40,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Beneficios de dormir bien:',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6),
              Text(
                '- Mejora la memoria y concentración:\nDormir bien ayuda a procesar y consolidar la información aprendida.',
                style: TextStyle(fontSize: 10),
              ),
              SizedBox(height: 4),
              Text(
                '- Regula el estado de ánimo:\nUn sueño adecuado reduce estrés, ansiedad y riesgo de depresión.',
                style: TextStyle(fontSize: 10),
              ),
              SizedBox(height: 4),
              Text(
                '- Fortalece el sistema inmunológico:\nDurante el sueño, el cuerpo produce células y anticuerpos que combaten enfermedades.',
                style: TextStyle(fontSize: 10),
              ),
              SizedBox(height: 4),
              Text(
                '- Salud cardiovascular:\nDormir correctamente regula la presión arterial y protege el corazón.',
                style: TextStyle(fontSize: 10),
              ),
              SizedBox(height: 4),
              Text(
                '- Control de peso:\nLa falta de sueño afecta hormonas que regulan el apetito, favoreciendo el aumento de peso.',
                style: TextStyle(fontSize: 10),
              ),
              SizedBox(height: 4),
              Text(
                '- Recuperación muscular:\nEl sueño profundo permite reparar músculos y tejidos después del ejercicio.',
                style: TextStyle(fontSize: 10),
              ),
              SizedBox(height: 4),
              Text(
                '- Salud mental:\nDormir lo suficiente mejora el bienestar psicológico y reduce irritabilidad.',
                style: TextStyle(fontSize: 10),
              ),
              SizedBox(height: 4),
              Text(
                '- Longevidad:\nMantener hábitos de sueño saludables puede aumentar la esperanza de vida.',
                style: TextStyle(fontSize: 10),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

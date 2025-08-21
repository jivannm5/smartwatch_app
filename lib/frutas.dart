import 'package:flutter/material.dart';

class FrutasScreen extends StatelessWidget {
  const FrutasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: const [
                Text(
                  'Come frutas y verduras',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  'Recomendaciones:',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8),
                Text(
                  '- Prevención de enfermedades:\n Consumir frutas y verduras reduce el riesgo de enfermedades cardíacas y diabetes.\n'
                  '- Salud digestiva:\n La fibra ayuda a mantener un sistema digestivo saludable.\n'
                  '- Salud cardiovascular:\n Antioxidantes y nutrientes reducen presión arterial y colesterol.\n'
                  '- Control de peso:\n Bajas en calorías y ricas en fibra ayudan a mantener un peso saludable.\n'
                  '- Mejora de la salud mental:\n Pueden impactar positivamente la salud mental.\n'
                  '- Crecimiento y desarrollo:\n Esenciales para niños, aportando nutrientes necesarios.\n'
                  '- Salud ocular:\n Vitamina A y carotenoides protegen la vista.',
                  style: TextStyle(fontSize: 12, color: Colors.black87),
                  textAlign: TextAlign.left,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

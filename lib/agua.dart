import 'package:flutter/material.dart';

class WaterScreen extends StatefulWidget {
  final double vasosIniciales;
  const WaterScreen({super.key, required this.vasosIniciales});

  @override
  State<WaterScreen> createState() => _WaterScreenState();
}

class _WaterScreenState extends State<WaterScreen> {
  late double vasos;

  @override
  void initState() {
    super.initState();
    vasos = widget.vasosIniciales;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.water_drop, size: 50, color: Colors.blue[800]),
                SizedBox(height: 2),
                Text(
                  "${vasos.toInt()} vasos",
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                ),
                Slider(
                  value: vasos,
                  min: 0,
                  max: 20,
                  divisions: 20,
                  activeColor: Colors.blue,
                  onChanged: (value) {
                    setState(() {
                      vasos = value;
                    });
                  },
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, vasos);
                  },
                  child: Text("Guardar"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

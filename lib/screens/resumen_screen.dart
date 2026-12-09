import 'package:flutter/material.dart';
import '../widgets/menu_drawer.dart';
import '../data/datos.dart';

class ResumenScreen extends StatelessWidget {
  const ResumenScreen({super.key});

  Color colorPorHoras(int horas) {
    if (horas <= 10) return Colors.green;
    if (horas <= 15) return Colors.yellow.shade700;
    if (horas <= 20) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resumen'), backgroundColor: Colors.blue),
      drawer: const MenuDrawer(),
      body: ListView.builder(
        itemCount: listaTecnicos.length,
        itemBuilder: (context, index) {
          final t = listaTecnicos[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text('${t.horas} horas - ${t.area}'),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: t.horas / 30,
                    backgroundColor: Colors.grey.shade300,
                    color: colorPorHoras(t.horas),
                    minHeight: 10,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
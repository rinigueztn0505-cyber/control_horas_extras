import 'package:flutter/material.dart';
import '../widgets/menu_drawer.dart';
import '../data/datos.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final totalHoras = listaTecnicos.fold(0, (sum, t) => sum + t.horas);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Control Horas Extras'),
        backgroundColor: Colors.blue,
      ),
      drawer: const MenuDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 5,
              child: ListTile(
                leading: const Icon(Icons.people, color: Colors.blue),
                title: const Text('Total Técnicos'),
                subtitle: Text('${listaTecnicos.length} técnicos'),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 5,
              child: ListTile(
                leading: const Icon(Icons.access_time, color: Colors.orange),
                title: const Text('Total Horas del Mes'),
                subtitle: Text('$totalHoras horas'),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Bienvenido al Control de Horas Extras', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
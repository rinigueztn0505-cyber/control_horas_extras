import 'package:flutter/material.dart';
import '../widgets/menu_drawer.dart';
import '../data/datos.dart';

class TecnicosScreen extends StatelessWidget {
  const TecnicosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Técnicos'), backgroundColor: Colors.blue),
      drawer: const MenuDrawer(),
      body: ListView.builder(
        itemCount: listaTecnicos.length,
        itemBuilder: (context, index) {
          final t = listaTecnicos[index];
          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 4,
            child: ListTile(
              leading: const Icon(Icons.person),
              title: Text(t.nombre),
              subtitle: Text('Área: ${t.area} - ${t.horas} horas'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          );
        },
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../widgets/menu_drawer.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil'), backgroundColor: Colors.blue),
      drawer: const MenuDrawer(),
      body: const Center(
        child: Card(
          margin: EdgeInsets.all(20),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.account_circle, size: 80, color: Colors.blue),
                SizedBox(height: 10),
                Text('Ricardo Iñiguez', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text('Administrador'),
                Text('Control Horas Extras'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
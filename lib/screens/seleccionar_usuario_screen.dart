import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/tecnicos_provider.dart';
import 'home_screen.dart';

class SeleccionarUsuarioScreen extends StatelessWidget {
  const SeleccionarUsuarioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('¿Quién eres?')),
      body: Consumer<TecnicosProvider>(
        builder: (context, provider, _) {
          final tecnicos = provider.todosTecnicos;
          return ListView.builder(
            itemCount: tecnicos.length,
            itemBuilder: (context, index) {
              final t = tecnicos[index];
              final esAdmin = t.rol == 'administrador';
              return ListTile(
                leading: CircleAvatar(
                  child: Text(t.nombre[0]),
                ),
                title: Text(t.nombre),
                subtitle: Text('${t.area} - ${esAdmin ? 'Administrador' : 'Técnico'}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  provider.seleccionarUsuario(t);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
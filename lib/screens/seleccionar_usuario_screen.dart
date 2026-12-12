
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/tecnicos_provider.dart';
import 'home_screen.dart';

class SeleccionarUsuarioScreen extends StatelessWidget {
  const SeleccionarUsuarioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TecnicosProvider>(
      builder: (context, provider, _) {
        final esTecnicoConSesion =
            provider.usuarioActual != null && !provider.esAdministrador;

        if (esTecnicoConSesion) {
          return Scaffold(
            appBar: AppBar(title: const Text('Acceso restringido')),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.lock, size: 48),
                    const SizedBox(height: 16),
                    const Text(
                      'No tienes permiso para cambiar de usuario.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const HomeScreen(),
                          ),
                        );
                      },
                      child: const Text('Volver al inicio'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        final tecnicos = provider.todosTecnicos;

        return Scaffold(
          appBar: AppBar(title: const Text('Ingresa tu usuario')),
         
body: tecnicos.isEmpty
    ? const Center(
        child: Text('No hay usuarios disponibles.'),
      )
    : ListView.builder(
        itemCount: tecnicos.length,
        itemBuilder: (context, index) {
          final t = tecnicos[index];
          final esAdmin = t.rol == 'administrador';

          final etiquetaUsuario =
              '${t.nombre}, área ${t.area}, '
              '${esAdmin ? 'Administrador' : 'Técnico'}. '
              'Doble toque para ingresar.';

          return Semantics(
            button: true,
            label: etiquetaUsuario,
            child: MergeSemantics(
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(
                    t.nombre.isEmpty ? '?' : t.nombre[0].toUpperCase(),
                  ),
                ),
                title: Text(t.nombre),
                subtitle: Text(
                  '${t.area} - ${esAdmin ? 'Administrador' : 'Técnico'}',
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                ),
                onTap: () {
                  provider.seleccionarUsuario(t);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HomeScreen(),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),

        );
      },
    );
  }
}

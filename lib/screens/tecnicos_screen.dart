
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/tecnico.dart';
import '../providers/tecnicos_provider.dart';
import '../widgets/menu_drawer.dart';
import '../widgets/tecnico_form_dialog.dart';
import 'profile_screen.dart';

class TecnicosScreen extends StatelessWidget {
  const TecnicosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Técnicos')),
      drawer: const MenuDrawer(),
      body: Consumer<TecnicosProvider>(
        builder: (context, provider, _) {
          final tecnicos = provider.tecnicosVisibles;
          return ListView.builder(
            itemCount: tecnicos.length,
            itemBuilder: (context, index) {
              final tecnico = tecnicos[index];
              return ListTile(
                leading: const Icon(Icons.person_outline),
                title: Text(
                  tecnico.nombre.isEmpty ? '(sin nombre)' : tecnico.nombre,
                ),
                onTap: () {
                  provider.seleccionarPerfil(tecnico);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfileScreen(),
                    ),
                  );
                },
                trailing: provider.esAdministrador
                    ? PopupMenuButton<String>(
                        onSelected: (valor) {
                          if (valor == 'editar') {
                            _mostrarDialogoEditarTecnico(context, tecnico);
                          }
                          if (valor == 'eliminar') {
                            _confirmarEliminar(context, tecnico);
                          }
                        },
                        itemBuilder: (context) => const [
                          PopupMenuItem(
                            value: 'editar',
                            child: Text('Modificar'),
                          ),
                          PopupMenuItem(
                            value: 'eliminar',
                            child: Text('Eliminar'),
                          ),
                        ],
                      )
                    : null,
              );
            },
          );
        },
      ),
      floatingActionButton:
          Provider.of<TecnicosProvider>(context).esAdministrador
              ? FloatingActionButton(
                  child: const Icon(Icons.add),
                  onPressed: () => _mostrarDialogoAgregarTecnico(context),
                )
              : null,
    );
  }

  void _mostrarDialogoAgregarTecnico(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => TecnicoFormDialog(
        titulo: 'Registrar técnico nuevo',
        textoBoton: 'Guardar',
        onGuardar: (nombre, area) {
          Provider.of<TecnicosProvider>(
            context,
            listen: false,
          ).agregarTecnico(
            Tecnico(
              nombre: nombre,
              area: area,
              horas: 0,
              rol: 'tecnico',
            ),
          );
        },
      ),
    );
  }

  void _mostrarDialogoEditarTecnico(
    BuildContext context,
    Tecnico tecnico,
  ) {
    showDialog(
      context: context,
      builder: (context) => TecnicoFormDialog(
        titulo: 'Modificar técnico',
        nombreInicial: tecnico.nombre,
        areaInicial: tecnico.area,
        textoBoton: 'Guardar cambios',
        onGuardar: (nombre, area) {
          Provider.of<TecnicosProvider>(
            context,
            listen: false,
          ).actualizarTecnico(
            tecnico.nombre,
            Tecnico(
              nombre: nombre,
              area: area,
              horas: tecnico.horas,
              rol: tecnico.rol,
            ),
          );
        },
      ),
    );
  }

  void _confirmarEliminar(BuildContext context, Tecnico tecnico) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar técnico'),
        content: Text(
          '¿Seguro que quieres eliminar a '
          '${tecnico.nombre.isEmpty ? '(sin nombre)' : tecnico.nombre}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Provider.of<TecnicosProvider>(
                context,
                listen: false,
              ).eliminarTecnico(tecnico.nombre);
              Navigator.pop(context);
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}

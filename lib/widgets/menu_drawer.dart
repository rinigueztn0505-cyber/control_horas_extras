import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../providers/tecnicos_provider.dart';

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TecnicosProvider>();
    final esAdmin = provider.esAdministrador;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Semantics(
            header: true,
            child: const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Control Horas Extras',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
          ),
          ListTile(
            leading: const ExcludeSemantics(
              child: Icon(Icons.home),
            ),
            title: const Text('Inicio'),
            onTap: () => context.go('/'),
          ),
          ListTile(
            leading: const ExcludeSemantics(
              child: Icon(Icons.people),
            ),
            title: const Text('Técnicos'),
            onTap: () => context.go('/tecnicos'),
          ),
          ListTile(
            leading: const ExcludeSemantics(
              child: Icon(Icons.bar_chart),
            ),
            title: const Text('Resumen'),
            onTap: () => context.go('/resumen'),
          ),
          ListTile(
            leading: const ExcludeSemantics(
              child: Icon(Icons.calendar_month),
            ),
            title: const Text('Feriados'),
            onTap: () => context.go('/feriados'),
          ),
          ListTile(
            leading: const ExcludeSemantics(
              child: Icon(Icons.add_circle),
            ),
            title: const Text('Registrar Horas'),
            onTap: () => context.go('/registrar'),
          ),
          ListTile(
            leading: const ExcludeSemantics(
              child: Icon(Icons.person),
            ),
            title: const Text('Perfil'),
            onTap: () => context.go('/perfil'),
          ),
          if (esAdmin)
            ListTile(
              leading: const ExcludeSemantics(
                child: Icon(Icons.switch_account),
              ),
              title: const Text('Cambiar usuario'),
              onTap: () => context.go('/seleccionar'),
            ),
          ListTile(
            leading: const ExcludeSemantics(
              child: Icon(Icons.logout),
            ),
            title: const Text('Cerrar sesión'),
            onTap: () {
              context.read<TecnicosProvider>().cerrarSesion();
              context.go('/seleccionar');
            },
          ),
        ],
      ),
    );
  }
}

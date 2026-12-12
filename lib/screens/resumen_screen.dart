import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/tecnicos_provider.dart';
import '../widgets/menu_drawer.dart';
import '../widgets/resumen/resumen_administrador.dart';
import '../widgets/resumen/resumen_tecnico.dart';

class ResumenScreen extends StatelessWidget {
  const ResumenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resumen')),
      drawer: const MenuDrawer(),
      body: Consumer<TecnicosProvider>(
        builder: (context, provider, _) {
          if (provider.esAdministrador) {
            return const ResumenAdministrador();
          }

          return const ResumenTecnico();
        },
      ),
    );
  }
}

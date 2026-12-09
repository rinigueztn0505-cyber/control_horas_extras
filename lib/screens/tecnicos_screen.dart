import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/tecnico.dart';
import '../providers/tecnicos_provider.dart';
import '../widgets/menu_drawer.dart';

class TecnicosScreen extends StatelessWidget {
  const TecnicosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Técnicos')),
      drawer: const MenuDrawer(),
      body: Consumer<TecnicosProvider>(
        builder: (context, provider, _) {
          final tecnicos = provider.tecnicosFiltrados;
          return ListView.builder(
            itemCount: tecnicos.length,
            itemBuilder: (context, index) {
              final t = tecnicos[index];
              return ListTile(
                title: Text(t.nombre),
                subtitle: Text(t.area),
                trailing: Text('${t.horas} horas'),
              );
            },
          );
        },
      ),
      floatingActionButton: Provider.of<TecnicosProvider>(context).esAdministrador
      ? FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          _mostrarDialogoAgregarTecnico(context);
        },
      )
    : null,
    );
  }

  void _mostrarDialogoAgregarTecnico(BuildContext context) {
    final nombreController = TextEditingController();
    String areaSeleccionada = 'RADIO';

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text('Registrar técnico nuevo'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nombreController,
                    decoration: const InputDecoration(labelText: 'Nombre completo'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: areaSeleccionada,
                    items: const [
                      DropdownMenuItem(value: 'RADIO', child: Text('RADIO')),
                      DropdownMenuItem(value: 'WIFI', child: Text('WIFI')),
                    ],
                    onChanged: (valor) {
                      setStateDialog(() {
                        areaSeleccionada = valor ?? 'RADIO';
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final nuevo = Tecnico(
                      nombre: nombreController.text,
                      area: areaSeleccionada,
                      horas: 0,
                      rol: 'tecnico',
                    );
                    Provider.of<TecnicosProvider>(context, listen: false)
                        .agregarTecnico(nuevo);
                    Navigator.pop(context);
                  },
                  child: const Text('Guardar'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
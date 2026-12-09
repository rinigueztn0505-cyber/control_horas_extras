
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/tecnicos_provider.dart';
import '../widgets/menu_drawer.dart';

class FeriadosScreen extends StatefulWidget {
  const FeriadosScreen({super.key});

  @override
  State<FeriadosScreen> createState() => _FeriadosScreenState();
}

class _FeriadosScreenState extends State<FeriadosScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<TecnicosProvider>().cargarFeriados();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Feriados Ecuador 2026')),
      drawer: const MenuDrawer(),
      body: Consumer<TecnicosProvider>(
        builder: (context, provider, _) {
          if (provider.cargandoFeriados) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.errorFeriados != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(provider.errorFeriados!),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => provider.cargarFeriados(),
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }
          if (provider.feriados.isEmpty) {
            return const Center(child: Text('No hay feriados para mostrar'));
          }
          return ListView.builder(
            itemCount: provider.feriados.length,
            itemBuilder: (context, index) {
              final feriado = provider.feriados[index];
              return ListTile(
                title: Text(feriado.nombre),
                subtitle: Text(feriado.fecha),
                trailing: Text(feriado.tipo),
              );
            },
          );
        },
      ),
    );
  }
}
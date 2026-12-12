import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../providers/tecnicos_provider.dart';
import 'registro_resumen_item.dart';

class ResumenTecnico extends StatelessWidget {
  const ResumenTecnico({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TecnicosProvider>();
    final ahora = DateTime.now();
    final tecnico = provider.usuarioActual;

    if (tecnico == null) {
      return const Center(
        child: Text('No hay un usuario seleccionado.'),
      );
    }

    final registros = provider.registrosVisibles
        .where((r) =>
            r.fechaInicio.year == ahora.year &&
            r.fechaInicio.month == ahora.month)
        .toList()
      ..sort((a, b) => b.fechaInicio.compareTo(a.fechaInicio));

    final horas = provider.horasMensuales(tecnico.nombre, ahora);
    final progreso = (horas / 20).clamp(0.0, 1.0).toDouble();
    final color = horas >= 20
        ? Colors.red
        : horas >= 15
            ? Colors.orange
            : Colors.blue;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Mis horas extras',
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 12),
                Text(
                  '${horas.toStringAsFixed(2)} h',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: progreso,
                  minHeight: 10,
                  color: color,
                  backgroundColor: Colors.grey.shade200,
                ),
                const SizedBox(height: 8),
                Text(
                  '${(progreso * 100).toStringAsFixed(0)}% del límite mensual',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Mis registros del mes',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        if (registros.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text('No tienes registros este mes.'),
            ),
          )
        else
          Card(
            child: Column(
              children: registros
                  .map((r) => RegistroResumenItem(registro: r))
                  .toList(),
            ),
          ),
      ],
    );
  }
}

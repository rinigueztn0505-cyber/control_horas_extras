import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../providers/tecnicos_provider.dart';
import 'indicador_resumen.dart';
import 'barra_horas_tecnico.dart';

class ResumenAdministrador extends StatelessWidget {
  const ResumenAdministrador({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TecnicosProvider>();
    final ahora = DateTime.now();

    final tecnicos = provider.todosTecnicos
        .where((t) => t.rol != 'administrador')
        .toList()
      ..sort((a, b) => a.nombre.compareTo(b.nombre));

    final totalHoras = tecnicos.fold<double>(
      0,
      (total, tecnico) =>
          total + provider.horasMensuales(tecnico.nombre, ahora),
    );

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            IndicadorResumen(
              titulo: 'Total de técnicos',
              valor: '${tecnicos.length}',
              icono: Icons.people,
            ),
            IndicadorResumen(
              titulo: 'Horas extras del mes',
              valor: '${totalHoras.toStringAsFixed(2)} h',
              icono: Icons.access_time,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Horas extras por técnico',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 10),
        if (tecnicos.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text('No hay técnicos registrados.'),
            ),
          )
        else
          ...tecnicos.map((tecnico) {
            final horas = provider.horasMensuales(
              tecnico.nombre,
              ahora,
            );

            final registros = provider.registrosVisibles
                .where((r) =>
                    r.tecnico == tecnico.nombre &&
                    r.fechaInicio.year == ahora.year &&
                    r.fechaInicio.month == ahora.month)
                .toList()
              ..sort(
                (a, b) => b.fechaInicio.compareTo(a.fechaInicio),
              );

            return BarraHorasTecnico(
              tecnico: tecnico,
              horas: horas,
              registros: registros,
            );
          }),
      ],
    );
  }
}

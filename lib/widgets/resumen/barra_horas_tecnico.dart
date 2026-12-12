import 'package:material_ui/material_ui.dart';
import '../../models/tecnico.dart';
import '../../models/registro_horas.dart';
import 'registro_resumen_item.dart';

class BarraHorasTecnico extends StatelessWidget {
  final Tecnico tecnico;
  final double horas;
  final List<RegistroHoras> registros;

  const BarraHorasTecnico({
    super.key,
    required this.tecnico,
    required this.horas,
    required this.registros,
  });

  Color _color() {
    if (horas >= 20) return Colors.red;
    if (horas >= 15) return Colors.orange;
    return Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    final color = _color();
    final progreso = (horas / 20).clamp(0.0, 1.0).toDouble();

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(Icons.person, color: color),
        ),
        title: Text(
          tecnico.nombre,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 10, bottom: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${horas.toStringAsFixed(2)} / 20 h',
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${(progreso * 100).toStringAsFixed(0)}%',
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 7),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progreso,
                  minHeight: 9,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
            ],
          ),
        ),
        children: [
          const Divider(height: 1),
          if (registros.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('No hay registros este mes.'),
            )
          else
            ...registros.map(
              (registro) => RegistroResumenItem(registro: registro),
            ),
        ],
      ),
    );
  }
}

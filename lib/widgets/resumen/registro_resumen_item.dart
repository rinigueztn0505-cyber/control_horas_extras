import 'package:material_ui/material_ui.dart';
import '../../models/registro_horas.dart';

class RegistroResumenItem extends StatelessWidget {
  final RegistroHoras registro;

  const RegistroResumenItem({
    super.key,
    required this.registro,
  });

  String _fecha(DateTime fecha) {
    final dia = fecha.day.toString().padLeft(2, '0');
    final mes = fecha.month.toString().padLeft(2, '0');
    return '$dia/$mes/${fecha.year}';
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.calendar_today, size: 20),
      title: Text(_fecha(registro.fechaInicio)),
      subtitle: Text(
        registro.descripcion.isEmpty
            ? 'Caso: ${registro.numeroCaso}'
            : registro.descripcion,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            '${registro.horas.toStringAsFixed(2)} h',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(
            registro.aprobado ? 'Aprobado' : 'Pendiente',
            style: TextStyle(
              fontSize: 11,
              color: registro.aprobado ? Colors.green : Colors.orange,
            ),
          ),
        ],
      ),
    );
  }
}

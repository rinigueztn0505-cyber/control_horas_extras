import 'package:material_ui/material_ui.dart';

class HorasCalculadasCard extends StatelessWidget {
  const HorasCalculadasCard({super.key, required this.texto});
  final String texto;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.blue.shade200)),
      child: Row(
        children: [
          const Icon(Icons.schedule, color: Colors.blue),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Total horas calculadas', style: TextStyle(fontWeight: FontWeight.bold)),
              Text(texto, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Text('Se calcula solo de hora inicio a hora fin'),
            ],
          ),
        ],
      ),
    );
  }
}
import 'package:material_ui/material_ui.dart';

class SugerenciasUsuario extends StatelessWidget {
  const SugerenciasUsuario({super.key, required this.opciones, required this.onTap});
  final List<String> opciones;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    if (opciones.isEmpty) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(top: 4),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(8)),
      child: Column(
        children: opciones.map((o) => ListTile(dense: true, leading: const Icon(Icons.person, size: 20), title: Text(o), onTap: () => onTap(o))).toList(),
      ),
    );
  }
}
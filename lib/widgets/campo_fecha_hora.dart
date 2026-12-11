import 'package:material_ui/material_ui.dart';

class CampoFechaHora extends StatelessWidget {
  const CampoFechaHora({super.key, required this.titulo, required this.valor, required this.icono, required this.onTap});
  final String titulo;
  final String valor;
  final IconData icono;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          child: InputDecorator(
            decoration: InputDecoration(border: const OutlineInputBorder(), suffixIcon: Icon(icono)),
            child: Text(valor),
          ),
        ),
      ],
    );
  }
}
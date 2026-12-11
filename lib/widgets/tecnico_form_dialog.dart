import 'package:material_ui/material_ui.dart';

class TecnicoFormDialog extends StatefulWidget {
  const TecnicoFormDialog({super.key, required this.titulo, this.nombreInicial = '', this.areaInicial = 'RADIO', required this.textoBoton, required this.onGuardar});
  final String titulo;
  final String nombreInicial;
  final String areaInicial;
  final String textoBoton;
  final void Function(String nombre, String area) onGuardar;

  @override
  State<TecnicoFormDialog> createState() => _TecnicoFormDialogState();
}

class _TecnicoFormDialogState extends State<TecnicoFormDialog> {
  late TextEditingController _nombreController;
  late String _area;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nombreController = TextEditingController(text: widget.nombreInicial);
    _area = widget.areaInicial;
  }

  @override
  void dispose() {
    _nombreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.titulo),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nombreController,
              decoration: const InputDecoration(labelText: 'Nombre completo'),
              validator: (value) {
                if (value == null || value.trim().isEmpty) return 'Escribe el nombre';
                if (value.trim().length < 3) return 'El nombre debe tener al menos 3 letras';
                return null;
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _area,
              items: const [
                DropdownMenuItem(value: 'RADIO', child: Text('RADIO')),
                DropdownMenuItem(value: 'WIFI', child: Text('WIFI')),
              ],
              onChanged: (valor) => setState(() => _area = valor ?? 'RADIO'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              widget.onGuardar(_nombreController.text.trim(), _area);
              Navigator.pop(context);
            }
          },
          child: Text(widget.textoBoton),
        ),
      ],
    );
  }
}
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/tecnicos_provider.dart';
import '../models/registro_horas.dart';
import '../widgets/menu_drawer.dart';

class RegistrarHorasScreen extends StatefulWidget {
  const RegistrarHorasScreen({super.key});

  @override
  State<RegistrarHorasScreen> createState() => _RegistrarHorasScreenState();
}

class _RegistrarHorasScreenState extends State<RegistrarHorasScreen> {
  String? _tecnicoSeleccionado;
  String? _areaSeleccionada;
  final _numeroCasoController = TextEditingController();
  final _loginController = TextEditingController();
  final _descripcionController = TextEditingController();

  DateTime? _fechaInicio;
  DateTime? _fechaFin;
  TimeOfDay? _horaInicio;
  TimeOfDay? _horaFin;

  String _formatearFecha(DateTime? f) {
    if (f == null) return 'dd / mm / aaaa';
    return '${f.day.toString().padLeft(2, '0')} / ${f.month.toString().padLeft(2, '0')} / ${f.year}';
  }

  double get _horasCalculadas {
    if (_fechaInicio == null || _fechaFin == null || _horaInicio == null || _horaFin == null) return 0;
    final inicio = DateTime(_fechaInicio!.year, _fechaInicio!.month, _fechaInicio!.day, _horaInicio!.hour, _horaInicio!.minute);
    final fin = DateTime(_fechaFin!.year, _fechaFin!.month, _fechaFin!.day, _horaFin!.hour, _horaFin!.minute);
    if (fin.isBefore(inicio)) return 0;
    return fin.difference(inicio).inMinutes / 60.0;
  }

  String get _horasCalculadasTexto {
    if (_horasCalculadas == 0) return 'Elige fecha y hora de inicio y fin';
    if (_horasCalculadas == _horasCalculadas.truncateToDouble()) {
      return '${_horasCalculadas.toInt()} h';
    }
    return '${_horasCalculadas.toStringAsFixed(1)} h';
  }

  Future<void> _pickFecha(bool esInicio) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (esInicio) {
          _fechaInicio = picked;
        } else {
          _fechaFin = picked;
        }
      });
    }
  }

  Future<void> _pickHora(bool esInicio) async {
    final picked = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (picked != null) {
      setState(() {
        if (esInicio) {
          _horaInicio = picked;
        } else {
          _horaFin = picked;
        }
      });
    }
  }

  void _guardar() {
    if (_tecnicoSeleccionado == null || _areaSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Elige técnico y área')));
      return;
    }
    if (_numeroCasoController.text.isEmpty || _loginController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pon número de caso y login')));
      return;
    }
    if (_fechaInicio == null || _fechaFin == null || _horaInicio == null || _horaFin == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Elige fecha y hora de inicio y fin')));
      return;
    }
    if (_horasCalculadas <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('La hora de fin debe ser después de la hora de inicio')));
      return;
    }

    final registro = RegistroHoras(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      tecnico: _tecnicoSeleccionado!,
      area: _areaSeleccionada!,
      numeroCaso: _numeroCasoController.text,
      login: _loginController.text,
      fechaInicio: _fechaInicio!,
      fechaFin: _fechaFin!,
      horaInicio: _horaInicio!.format(context),
      horaFin: _horaFin!.format(context),
      descripcion: _descripcionController.text,
      horas: _horasCalculadas,
      aprobado: false,
    );

    context.read<TecnicosProvider>().agregarRegistro(registro);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registrado caso ${_numeroCasoController.text} - $_horasCalculadasTexto para $_tecnicoSeleccionado')));

    _numeroCasoController.clear();
    _loginController.clear();
    _descripcionController.clear();
    setState(() {
      _tecnicoSeleccionado = null;
      _areaSeleccionada = null;
      _fechaInicio = null;
      _fechaFin = null;
      _horaInicio = null;
      _horaFin = null;
    });
  }

  @override
  void dispose() {
    _numeroCasoController.dispose();
    _loginController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tecnicos = context.watch<TecnicosProvider>().todosTecnicos;

    return Scaffold(
      appBar: AppBar(title: const Text('Registrar Horas Extras')),
      drawer: const MenuDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Registrar nueva actividad', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('Registro de actividades y horas extras del personal técnico.'),
            const SizedBox(height: 16),
            const Text('Técnico al que se acreditan las horas', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _tecnicoSeleccionado,
              decoration: const InputDecoration(labelText: 'Seleccione un usuario', border: OutlineInputBorder()),
              items: tecnicos.map((t) => DropdownMenuItem(value: t.nombre, child: Text('${t.nombre} - ${t.area}'))).toList(),
              onChanged: (v) => setState(() => _tecnicoSeleccionado = v),
            ),
            const SizedBox(height: 16),
            const Text('Área donde se realizó la actividad', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _areaSeleccionada,
              decoration: const InputDecoration(labelText: 'Seleccione un área', border: OutlineInputBorder()),
              items: const [
                DropdownMenuItem(value: 'RADIO', child: Text('RADIO')),
                DropdownMenuItem(value: 'WIFI', child: Text('WIFI')),
              ],
              onChanged: (v) => setState(() => _areaSeleccionada = v),
            ),
            const SizedBox(height: 16),
            const Text('Número de caso o tarea', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(controller: _numeroCasoController, decoration: const InputDecoration(hintText: 'Ingrese el número de caso', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            const Text('Login', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(controller: _loginController, decoration: const InputDecoration(hintText: 'Ej: riniguez, ctapia', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            const Text('Fecha de inicio', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            InkWell(
              onTap: () => _pickFecha(true),
              child: InputDecorator(
                decoration: const InputDecoration(border: OutlineInputBorder(), suffixIcon: Icon(Icons.calendar_today)),
                child: Text(_formatearFecha(_fechaInicio)),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Fecha de fin', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            InkWell(
              onTap: () => _pickFecha(false),
              child: InputDecorator(
                decoration: const InputDecoration(border: OutlineInputBorder(), suffixIcon: Icon(Icons.calendar_today)),
                child: Text(_formatearFecha(_fechaFin)),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('Hora de inicio', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () => _pickHora(true),
                        child: InputDecorator(
                          decoration: const InputDecoration(border: OutlineInputBorder(), suffixIcon: Icon(Icons.access_time)),
                          child: Text(_horaInicio != null ? _horaInicio!.format(context) : '--:--'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('Hora de fin', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () => _pickHora(false),
                        child: InputDecorator(
                          decoration: const InputDecoration(border: OutlineInputBorder(), suffixIcon: Icon(Icons.access_time)),
                          child: Text(_horaFin != null ? _horaFin!.format(context) : '--:--'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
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
                      Text(_horasCalculadasTexto, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const Text('Se calcula solo de hora inicio a hora fin'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text('Descripción de la actividad realizada', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(controller: _descripcionController, maxLines: 3, decoration: const InputDecoration(hintText: 'Describe lo que se hizo...', border: OutlineInputBorder())),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _guardar, child: const Text('Guardar Horas')),
          ],
        ),
      ),
    );
  }
}
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/tecnicos_provider.dart';
import '../models/registro_horas.dart';
import '../widgets/menu_drawer.dart';
import '../widgets/campo_fecha_hora.dart';
import '../widgets/horas_calculadas_card.dart';
import '../widgets/sugerencias_usuario.dart';
import '../utils/validacion_horario.dart';

class RegistrarHorasScreen extends StatefulWidget {
  const RegistrarHorasScreen({super.key});
  @override
  State<RegistrarHorasScreen> createState() => _RegistrarHorasScreenState();
}

class _RegistrarHorasScreenState extends State<RegistrarHorasScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _tecnicoSeleccionado;
  String? _areaSeleccionada;
  final _loginController = TextEditingController();
  final _numeroCasoController = TextEditingController();
  final _descripcionController = TextEditingController();
  DateTime? _fechaInicio;
  DateTime? _fechaFin;
  TimeOfDay? _horaInicio;
  TimeOfDay? _horaFin;

  Set<String> get _feriadosCache {
  final prov = context.read<TecnicosProvider>();

      return prov.feriados
      .where((f) => f.fecha.length >= 10)
      .map((f) => f.fecha.substring(0, 10))
      .toSet();
  }

  Map<String, String> get _feriadosNombres {
    final prov = context.read<TecnicosProvider>();
    final mapa = <String, String>{};

    for (final f in prov.feriados) {
    if (f.fecha.length >= 10) {
      mapa[f.fecha.substring(0, 10)] = f.nombre;
    }
  }

  return mapa;
  }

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
    if (_horasCalculadas == _horasCalculadas.truncateToDouble()) return '${_horasCalculadas.toInt()} h';
    return '${_horasCalculadas.toStringAsFixed(1)} h';
  }

  Future<void> _pickFecha(bool esInicio) async {
    final picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2024), lastDate: DateTime(2030));
    if (picked != null) setState(() => esInicio ? _fechaInicio = picked : _fechaFin = picked);
  }

  Future<void> _pickHora(bool esInicio) async {
    final picked = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (picked != null) setState(() => esInicio ? _horaInicio = picked : _horaFin = picked);
  }

  Future<void> _guardar() async {
    final prov = context.read<TecnicosProvider>();
    if (!_formKey.currentState!.validate()) return;
    if (_fechaInicio == null || _fechaFin == null || _horaInicio == null || _horaFin == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Elige fecha y hora de inicio y fin')));
      return;
    }
    if (_horasCalculadas <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('La hora de fin debe ser después de la hora de inicio')));
      return;
    }
    final validacion = validarHorarioExtra(fechaInicio: _fechaInicio!, fechaFin: _fechaFin!, horaInicio: _horaInicio!, horaFin: _horaFin!, feriados: _feriadosCache);
    if (!validacion.ok) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(validacion.mensaje!)));
      return;
    }
    final tecnicoFinal = prov.esAdministrador ? _tecnicoSeleccionado! : prov.usuarioActual!.nombre;
    final areaFinal = _areaSeleccionada!;
    final registro = RegistroHoras(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      tecnico: tecnicoFinal,
      area: areaFinal,
      numeroCaso: _numeroCasoController.text.trim(),
      login: _loginController.text.trim(),
      fechaInicio: _fechaInicio!,
      fechaFin: _fechaFin!,
      horaInicio: _horaInicio!.format(context),
      horaFin: _horaFin!.format(context),
      descripcion: _descripcionController.text.trim(),
      horas: _horasCalculadas,
      aprobado: false,
    );
    final guardado = await prov.agregarRegistro(registro);
    if (!mounted) return;
    if (!guardado) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No se guardó, con estas horas pasas el límite de 20 h del mes')));
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registrado caso ${_numeroCasoController.text} - $_horasCalculadasTexto para $tecnicoFinal')));
    _numeroCasoController.clear();
    _loginController.clear();
    _descripcionController.clear();
    setState(() {
      if (prov.esAdministrador) _tecnicoSeleccionado = null;
      _areaSeleccionada = prov.esAdministrador ? null : prov.usuarioActual?.area;
      _fechaInicio = null;
      _fechaFin = null;
      _horaInicio = null;
      _horaFin = null;
    });
  }

  @override
  void dispose() {
    _loginController.dispose();
    _numeroCasoController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<TecnicosProvider>();
    final tecnicos = prov.todosTecnicos;
    final esAdmin = prov.esAdministrador;
    final actual = prov.usuarioActual;
    if (_areaSeleccionada == null && !esAdmin && actual != null) _areaSeleccionada = actual.area;
    final loginsPrevios = prov.registros.map((r) => r.login).toSet().toList();
    final textoLogin = _loginController.text.toLowerCase();
    final sugerenciasLogin = textoLogin.length >= 4 ? loginsPrevios.where((l) => l.toLowerCase().contains(textoLogin)).toList() : <String>[];
    final msgFecha = mensajeFecha(_fechaInicio, _feriadosCache, _feriadosNombres);
    final fechaMes = _fechaInicio ?? DateTime.now();
    final horasMes = actual == null ? 0.0 : prov.horasMensuales(actual.nombre, fechaMes);
    final horasQuedan = actual == null ? 0.0 : prov.horasRestantes(actual.nombre, fechaMes);

    return Scaffold(
      appBar: AppBar(title: const Text('Registrar Horas Extras')),
      drawer: const MenuDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Registrar nueva actividad', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text('Registro de actividades y horas extras del personal técnico.'),
              const SizedBox(height: 16),
              if (!esAdmin && actual != null)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.green.shade200)),
                  child: Row(children: [CircleAvatar(child: Text(actual.nombre[0])), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Registrando como:', style: TextStyle(fontWeight: FontWeight.bold)), Text('${actual.nombre} - ${actual.area}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))]))]),
                ),
              if (esAdmin) ...[
                const Text('Técnico al que se acreditan las horas', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(initialValue: _tecnicoSeleccionado, decoration: const InputDecoration(labelText: 'Seleccione un usuario', border: OutlineInputBorder()), items: tecnicos.map((t) => DropdownMenuItem(value: t.nombre, child: Text('${t.nombre} - ${t.area}'))).toList(), validator: (v) => v == null ? 'Elige un técnico' : null, onChanged: (v) => setState(() => _tecnicoSeleccionado = v)),
                const SizedBox(height: 16),
              ],
              const Text('Área donde se realizó la actividad', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(initialValue: _areaSeleccionada, decoration: const InputDecoration(labelText: 'Seleccione un área', border: OutlineInputBorder()), items: const [DropdownMenuItem(value: 'RADIO', child: Text('RADIO')), DropdownMenuItem(value: 'WIFI', child: Text('WIFI'))], validator: (v) => v == null ? 'Elige un área' : null, onChanged: (v) => setState(() => _areaSeleccionada = v)),
              const SizedBox(height: 16),
              const Text('Login de la actividad', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(controller: _loginController, decoration: const InputDecoration(hintText: 'Login que te pasaron para el soporte', border: OutlineInputBorder()), validator: (v) => (v == null || v.trim().isEmpty) ? 'Escribe el login de la actividad' : (v.contains(' ') ? 'El login no debe tener espacios' : null), onChanged: (_) => setState(() {})),
              SugerenciasUsuario(opciones: sugerenciasLogin, onTap: (s) => setState(() => _loginController.text = s)),
              const SizedBox(height: 16),
              const Text('Número de caso o tarea', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(controller: _numeroCasoController, decoration: const InputDecoration(hintText: 'Ingrese el número de caso', border: OutlineInputBorder()), validator: (v) => (v == null || v.trim().isEmpty) ? 'Escribe el número de caso' : (v.trim().length < 3 ? 'Debe tener al menos 3 caracteres' : null)),
              const SizedBox(height: 16),
              CampoFechaHora(titulo: 'Fecha de inicio', valor: _formatearFecha(_fechaInicio), icono: Icons.calendar_today, onTap: () => _pickFecha(true)),
              if (msgFecha.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 8), child: Text(msgFecha, style: const TextStyle(fontWeight: FontWeight.bold))),
              const SizedBox(height: 16),
              CampoFechaHora(titulo: 'Fecha de fin', valor: _formatearFecha(_fechaFin), icono: Icons.calendar_today, onTap: () => _pickFecha(false)),
              const SizedBox(height: 16),
              Row(children: [Expanded(child: CampoFechaHora(titulo: 'Hora de inicio', valor: _horaInicio != null ? _horaInicio!.format(context) : '--:--', icono: Icons.access_time, onTap: () => _pickHora(true))), const SizedBox(width: 12), Expanded(child: CampoFechaHora(titulo: 'Hora de fin', valor: _horaFin != null ? _horaFin!.format(context) : '--:--', icono: Icons.access_time, onTap: () => _pickHora(false)))]),
              const SizedBox(height: 16),
              HorasCalculadasCard(texto: _horasCalculadasTexto),
              if (!esAdmin && horasMes >= TecnicosProvider.umbralAdvertenciaHoras)
                Padding(padding: const EdgeInsets.only(top: 8), child: Text('Llevas ${horasMes.toStringAsFixed(1)} h este mes, te quedan ${horasQuedan.toStringAsFixed(1)} h', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
              const SizedBox(height: 16),
              const Text('Detalle del trabajo realizado', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(controller: _descripcionController, maxLines: 3, decoration: const InputDecoration(hintText: 'Describe lo que se hizo en el soporte...', border: OutlineInputBorder()), validator: (v) => (v == null || v.trim().isEmpty) ? 'Escribe el detalle del trabajo' : (v.trim().length < 10 ? 'Describe con al menos 10 letras' : null)),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _guardar, child: const Text('Guardar Horas')),
            ],
          ),
        ),
      ),
    );
  }
}
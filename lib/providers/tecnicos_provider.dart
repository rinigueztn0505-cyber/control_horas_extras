
import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/datos.dart';
import '../models/feriado.dart';
import '../models/tecnico.dart';
import '../models/registro_horas.dart';
import '../services/feriado_service.dart';

class TecnicosProvider extends ChangeNotifier {
  static const double limiteMensualHoras = 20.0;
  static const double umbralAdvertenciaHoras = 15.0;

  final List<Tecnico> _tecnicos = List.from(listaTecnicos);
  final List<RegistroHoras> _registros = [];
  String _filtroArea = 'Todas';
  Tecnico? usuarioActual;
  Tecnico? perfilConsultado;
  List<Feriado> _feriados = [];
  bool _cargandoFeriados = false;
  String? _errorFeriados;
  final FeriadoService _feriadoService = FeriadoService();

  bool get esAdministrador => usuarioActual?.rol == 'administrador';
  Tecnico? get perfilVisible =>
      esAdministrador ? perfilConsultado ?? usuarioActual : usuarioActual;

  List<Tecnico> get tecnicosFiltrados => _filtroArea == 'Todas'
      ? _tecnicos : _tecnicos.where((t) => t.area == _filtroArea).toList();

  List<Tecnico> get tecnicosVisibles => esAdministrador
      ? tecnicosFiltrados
      : usuarioActual == null ? [] : [usuarioActual!];

  List<Tecnico> get todosTecnicos => _tecnicos;
  List<RegistroHoras> get registros => registrosVisibles;
  List<RegistroHoras> get registrosVisibles => esAdministrador
      ? _registros
      : _registros.where((r) => r.tecnico == usuarioActual?.nombre).toList();

  String get filtroArea => _filtroArea;
  List<Feriado> get feriados => _feriados;
  bool get cargandoFeriados => _cargandoFeriados;
  String? get errorFeriados => _errorFeriados;
  int get totalTecnicos => tecnicosVisibles.length;
  double get totalHoras => esAdministrador
      ? _tecnicos.fold(0.0, (s, t) => s + t.horas)
      : usuarioActual?.horas ?? 0;

  void seleccionarUsuario(Tecnico tecnico) {
    if (usuarioActual != null && !esAdministrador) return;
    usuarioActual = tecnico;
    perfilConsultado = tecnico;
    notifyListeners();
  }

  void seleccionarPerfil(Tecnico tecnico) {
    if (!esAdministrador && tecnico.nombre != usuarioActual?.nombre) return;
    perfilConsultado = tecnico;
    notifyListeners();
  }

  void cerrarSesion() {
    usuarioActual = null;
    perfilConsultado = null;
    notifyListeners();
  }

  Future<void> cargarFiltroGuardado() async {
    final prefs = await SharedPreferences.getInstance();
    _filtroArea = prefs.getString('filtro_area') ?? 'Todas';
    await _cargarRegistros(prefs);
    await _cargarTecnicos(prefs);
    notifyListeners();
  }

  double _sumarRegistros(String nombre) => _registros
      .where((r) => r.tecnico == nombre)
      .fold(0.0, (s, r) => s + r.horas);

  Future<void> _cargarRegistros(SharedPreferences prefs) async {
    final guardado = prefs.getString('registros_horas');
    if (guardado == null) return;
    try {
      final data = jsonDecode(guardado) as List<dynamic>;
      _registros.addAll(data.map((e) => RegistroHoras.fromJson(e)));
    } catch (_) {
      _registros.clear();
    }
  }

  Future<void> _cargarTecnicos(SharedPreferences prefs) async {
    final guardados = <String, Map<String, dynamic>>{};
    try {
      for (final e in prefs.getStringList('tecnicos_guardados') ?? <String>[]) {
        final item = jsonDecode(e) as Map<String, dynamic>;
        guardados[item['nombre'] as String] = item;
      }
      final antiguos = prefs.getString('horas_tecnicos');
      if (antiguos != null) {
        for (final item in jsonDecode(antiguos) as List<dynamic>) {
          guardados.putIfAbsent(item['nombre'] as String,
              () => Map<String, dynamic>.from(item));
        }
      }
    } catch (_) {}

    for (final item in guardados.values) {
      final nombre = item['nombre'] as String;
      final total = (item['horas'] as num?)?.toDouble() ?? 0;
      final registradas = _sumarRegistros(nombre);
      final inicial = (item['horasIniciales'] as num?)?.toDouble() ??
          (total - registradas).clamp(0.0, double.infinity).toDouble();
      final index = _tecnicos.indexWhere((t) => t.nombre == nombre);
      if (index >= 0) {
        _tecnicos[index]
          ..area = item['area'] as String? ?? _tecnicos[index].area
          ..rol = item['rol'] as String? ?? _tecnicos[index].rol
          ..horasIniciales = inicial
          ..horasRegistradas = registradas;
      } else {
        _tecnicos.add(Tecnico(
          nombre: nombre, area: item['area'] as String? ?? 'RADIO',
          horas: inicial, horasRegistradas: registradas,
          rol: item['rol'] as String? ?? 'tecnico',
        ));
      }
    }
    for (final t in _tecnicos) {
      t.horasRegistradas = _sumarRegistros(t.nombre);
    }
  }

  Future<void> _guardarTecnicos() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('tecnicos_guardados',
        _tecnicos.map((t) => jsonEncode(t.toJson())).toList());
    await prefs.setString('horas_tecnicos', jsonEncode(_tecnicos.map((t) => {
      'nombre': t.nombre, 'area': t.area, 'horas': t.horas, 'rol': t.rol,
    }).toList()));
  }

  Future<void> _guardarRegistros() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('registros_horas',
        jsonEncode(_registros.map((r) => r.toJson()).toList()));
  }

  Future<void> cambiarFiltro(String nuevaArea) async {
    _filtroArea = nuevaArea;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('filtro_area', nuevaArea);
    notifyListeners();
  }

  Future<void> cargarFeriados() async {
    _cargandoFeriados = true;
    _errorFeriados = null;
    notifyListeners();
    try {
      _feriados = await _feriadoService.obtenerFeriadosEcuador(anio: 2026);
    } catch (_) {
      _errorFeriados = 'No se pudieron cargar los feriados. Revisa tu internet.';
    }
    _cargandoFeriados = false;
    notifyListeners();
  }

  Future<void> agregarHoras(String nombre, double horasExtra) async {
    final i = _tecnicos.indexWhere((t) => t.nombre == nombre);
    if (i < 0) return;
    _tecnicos[i].horasIniciales += horasExtra;
    await _guardarTecnicos();
    notifyListeners();
  }

  double horasMensuales(String nombre, DateTime fecha) {
    return _registros
        .where((r) =>
            r.tecnico == nombre &&
            r.fechaInicio.year == fecha.year &&
            r.fechaInicio.month == fecha.month)
        .fold(0.0, (suma, r) => suma + r.horas);
  }

  double horasRestantes(String nombre, DateTime fecha) {
    final restantes = limiteMensualHoras - horasMensuales(nombre, fecha);
    return restantes < 0 ? 0 : restantes;
  }

  Future<bool> agregarRegistro(RegistroHoras registro) async {
    if (!esAdministrador && registro.tecnico != usuarioActual?.nombre) return false;
    if (!esAdministrador) {
      final acumulado = horasMensuales(registro.tecnico, registro.fechaInicio);
      if (acumulado + registro.horas > limiteMensualHoras) return false;
    }
    _registros.insert(0, registro);
    final i = _tecnicos.indexWhere((t) => t.nombre == registro.tecnico);
    if (i >= 0) _tecnicos[i].horasRegistradas = _sumarRegistros(registro.tecnico);
    await _guardarRegistros();
    await _guardarTecnicos();
    notifyListeners();
    return true;
  }

  Future<void> agregarTecnico(Tecnico nuevo) async {
    if (!esAdministrador) return;
    _tecnicos.add(nuevo);
    await _guardarTecnicos();
    notifyListeners();
  }

  Future<void> toggleAprobado(String id) async {
    if (!esAdministrador) return;
    final i = _registros.indexWhere((r) => r.id == id);
    if (i < 0) return;
    _registros[i].aprobado = !_registros[i].aprobado;
    await _guardarRegistros();
    notifyListeners();
  }

  Future<void> eliminarRegistro(String id) async {
    if (!esAdministrador) return;
    final i = _registros.indexWhere((r) => r.id == id);
    if (i < 0) return;
    final nombre = _registros.removeAt(i).tecnico;
    final t = _tecnicos.where((e) => e.nombre == nombre);
    if (t.isNotEmpty) t.first.horasRegistradas = _sumarRegistros(nombre);
    await _guardarRegistros();
    await _guardarTecnicos();
    notifyListeners();
  }

  Future<void> eliminarTecnico(String nombre) async {
    if (!esAdministrador) return;
    _tecnicos.removeWhere((t) => t.nombre == nombre);
    if (perfilConsultado?.nombre == nombre) perfilConsultado = null;
    await _guardarTecnicos();
    notifyListeners();
  }
  Future<void> actualizarTecnico(String anterior, Tecnico actualizado) async {
    if (!esAdministrador) return;
    final i = _tecnicos.indexWhere((t) => t.nombre == anterior);
    if (i < 0) return;
    final actual = _tecnicos[i];
    actualizado
      ..horasIniciales = actual.horasIniciales
      ..horasRegistradas = actual.horasRegistradas;
    if (anterior != actualizado.nombre) {
      for (var j = 0; j < _registros.length; j++) {
        final r = _registros[j];
        if (r.tecnico == anterior) {
          _registros[j] = RegistroHoras(
            id: r.id, tecnico: actualizado.nombre, area: r.area,
            numeroCaso: r.numeroCaso, login: r.login,
            fechaInicio: r.fechaInicio, fechaFin: r.fechaFin,
            horaInicio: r.horaInicio, horaFin: r.horaFin,
            descripcion: r.descripcion, horas: r.horas,
            aprobado: r.aprobado,
          );
        }
      }
      await _guardarRegistros();
    }
    _tecnicos[i] = actualizado;
    if (usuarioActual?.nombre == anterior) usuarioActual = actualizado;
    if (perfilConsultado?.nombre == anterior) perfilConsultado = actualizado;
    await _guardarTecnicos();
    notifyListeners();
  }
}

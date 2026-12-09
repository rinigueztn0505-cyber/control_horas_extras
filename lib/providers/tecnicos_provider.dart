import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/datos.dart';
import '../models/feriado.dart';
import '../models/tecnico.dart';
import '../models/registro_horas.dart';
import '../services/feriado_service.dart';

class TecnicosProvider extends ChangeNotifier {
  final List<Tecnico> _tecnicos = List.from(listaTecnicos);
  String _filtroArea = 'Todas';
  List<RegistroHoras> _registros = [];

  // Quien esta usando la app ahora
  Tecnico? usuarioActual;

  TecnicosProvider() {
    if (_tecnicos.isNotEmpty) {
    usuarioActual = _tecnicos.firstWhere(
      (t) => t.nombre == 'Ricardo Iñiguez',
      orElse: () => _tecnicos.first,
    );
  }
}

  List<Feriado> _feriados = [];
  bool _cargandoFeriados = false;
  String? _errorFeriados;
  final FeriadoService _feriadoService = FeriadoService();

  List<Tecnico> get tecnicosFiltrados {
    if (_filtroArea == 'Todas') return _tecnicos;
    return _tecnicos.where((t) => t.area == _filtroArea).toList();
  }

  List<Tecnico> get todosTecnicos => _tecnicos;
  List<RegistroHoras> get registros => _registros;
  String get filtroArea => _filtroArea;
  List<Feriado> get feriados => _feriados;
  bool get cargandoFeriados => _cargandoFeriados;
  String? get errorFeriados => _errorFeriados;

  // Si el usuario actual es administrador, muestra los botones de admin
  bool get esAdministrador => usuarioActual?.rol == 'administrador';

  void seleccionarUsuario(Tecnico tecnico) {
    usuarioActual = tecnico;
    notifyListeners();
  }

  int get totalTecnicos => tecnicosFiltrados.length;
  double get totalHoras => tecnicosFiltrados.fold(0.0, (sum, t) => sum + t.horas);

  Future<void> cargarFiltroGuardado() async {
    final prefs = await SharedPreferences.getInstance();
    _filtroArea = prefs.getString('filtro_area') ?? 'Todas';
    await _cargarHorasGuardadas(prefs);
    await _cargarRegistros(prefs);
    notifyListeners();
  }

  Future<void> _cargarHorasGuardadas(SharedPreferences prefs) async {
    final guardado = prefs.getString('horas_tecnicos');
    if (guardado == null) return;
    try {
      final List<dynamic> data = jsonDecode(guardado);
      for (final item in data) {
        final index = _tecnicos.indexWhere((t) => t.nombre == item['nombre']);
        if (index != -1) {
          _tecnicos[index].horas = (item['horas'] as num).toDouble();
        } else {
          // Si es un tecnico nuevo que no estaba en listaTecnicos, lo agregamos
          _tecnicos.add(Tecnico(
            nombre: item['nombre'],
            area: item['area'],
            horas: (item['horas'] as num).toDouble(),
            rol: item['rol'] ?? 'tecnico',
          ));
        }
      }
    } catch (_) {}
  }

  Future<void> _guardarHoras() async {
    final prefs = await SharedPreferences.getInstance();
    final data = _tecnicos.map((t) => {'nombre': t.nombre, 'area': t.area, 'horas': t.horas, 'rol': t.rol}).toList();
    await prefs.setString('horas_tecnicos', jsonEncode(data));
  }

  Future<void> _cargarRegistros(SharedPreferences prefs) async {
    final guardado = prefs.getString('registros_horas');
    if (guardado == null) return;
    try {
      final List<dynamic> data = jsonDecode(guardado);
      _registros = data.map((e) => RegistroHoras.fromJson(e)).toList();
    } catch (_) {}
  }

  Future<void> _guardarRegistros() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('registros_horas', jsonEncode(_registros.map((r) => r.toJson()).toList()));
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
    } catch (e) {
      _errorFeriados = 'No se pudieron cargar los feriados. Revisa tu internet.';
    }
    _cargandoFeriados = false;
    notifyListeners();
  }

  Future<void> agregarHoras(String nombreTecnico, double horasExtra) async {
    final index = _tecnicos.indexWhere((t) => t.nombre == nombreTecnico);
    if (index != -1) {
      _tecnicos[index].horas += horasExtra;
      await _guardarHoras();
      notifyListeners();
    }
  }

  Future<void> agregarRegistro(RegistroHoras registro) async {
    _registros.insert(0, registro);
    final index = _tecnicos.indexWhere((t) => t.nombre == registro.tecnico);
    if (index != -1) {
      _tecnicos[index].horas += registro.horas;
    }
    await _guardarRegistros();
    await _guardarHoras();
    notifyListeners();
  }

  // AQUI ESTA EL METODO NUEVO QUE NO ENCONTRABAS
  // Va despues de agregarRegistro y antes de toggleAprobado
  Future<void> agregarTecnico(Tecnico nuevo) async {
    _tecnicos.add(nuevo);
    await _guardarHoras();
    notifyListeners();
  }

  Future<void> toggleAprobado(String id) async {
    final index = _registros.indexWhere((r) => r.id == id);
    if (index != -1) {
      _registros[index].aprobado = !_registros[index].aprobado;
      await _guardarRegistros();
      notifyListeners();
    }
  }

  Future<void> eliminarRegistro(String id) async {
    final index = _registros.indexWhere((r) => r.id == id);
    if (index != -1) {
      final reg = _registros[index];
      final tIndex = _tecnicos.indexWhere((t) => t.nombre == reg.tecnico);
      if (tIndex != -1) {
        _tecnicos[tIndex].horas -= reg.horas;
        if (_tecnicos[tIndex].horas < 0) _tecnicos[tIndex].horas = 0;
      }
      _registros.removeAt(index);
      await _guardarRegistros();
      await _guardarHoras();
      notifyListeners();
    }
  }
}
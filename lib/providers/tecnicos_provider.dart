import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/datos.dart';
import '../models/feriado.dart';
import '../models/tecnico.dart';
import '../services/feriado_service.dart';

class TecnicosProvider extends ChangeNotifier {
  List<Tecnico> _tecnicos = List.from(listaTecnicos);
  String _filtroArea = 'Todas';

  List<Feriado> _feriados = [];
  bool _cargandoFeriados = false;
  String? _errorFeriados;

  final FeriadoService _feriadoService = FeriadoService();

  List<Tecnico> get tecnicosFiltrados {
    if (_filtroArea == 'Todas') return _tecnicos;
    return _tecnicos.where((t) => t.area == _filtroArea).toList();
  }

  List<Tecnico> get todosTecnicos => _tecnicos;
  String get filtroArea => _filtroArea;
  List<Feriado> get feriados => _feriados;
  bool get cargandoFeriados => _cargandoFeriados;
  String? get errorFeriados => _errorFeriados;

  int get totalTecnicos => tecnicosFiltrados.length;
  int get totalHoras =>
      tecnicosFiltrados.fold(0, (sum, t) => sum + t.horas);

  Future<void> cargarFiltroGuardado() async {
    final prefs = await SharedPreferences.getInstance();
    _filtroArea = prefs.getString('filtro_area') ?? 'Todas';
    notifyListeners();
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
}
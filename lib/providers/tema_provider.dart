import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TemaProvider extends ChangeNotifier {
  static const String _claveTema = 'modo_oscuro';

  bool _modoOscuro = false;

  bool get modoOscuro => _modoOscuro;

  Future<void> cargarTema() async {
    final preferencias = await SharedPreferences.getInstance();
    _modoOscuro = preferencias.getBool(_claveTema) ?? false;
    notifyListeners();
  }

  Future<void> cambiarTema(bool activar) async {
    _modoOscuro = activar;
    notifyListeners();

    final preferencias = await SharedPreferences.getInstance();
    await preferencias.setBool(_claveTema, activar);
  }
}


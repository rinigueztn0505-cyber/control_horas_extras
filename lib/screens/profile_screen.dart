
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/tecnicos_provider.dart';
import '../providers/tema_provider.dart';
import '../widgets/menu_drawer.dart';
import 'seleccionar_usuario_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  String _sinTildes(String texto) {
    return texto
        .replaceAll('ñ', 'n')
        .replaceAll('á', 'a')
        .replaceAll('é', 'e')
        .replaceAll('í', 'i')
        .replaceAll('ó', 'o')
        .replaceAll('ú', 'u');
  }

  String _primerNombre(String nombre) {
    final partes = nombre.trim().split(RegExp(r'\s+'));
    if (partes.isEmpty || partes.first.isEmpty) return 'usuario';
    return _sinTildes(partes.first.toLowerCase());
  }

  String _fotoPath(String nombre) =>
      'assets/images/${_primerNombre(nombre)}.jpg';

  String _iniciales(String nombre) {
    final partes = nombre.trim().split(RegExp(r'\s+'));
    if (partes.isEmpty || partes.first.isEmpty) return '?';
    if (partes.length == 1) return partes.first[0].toUpperCase();
    return (partes.first[0] + partes.last[0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<TecnicosProvider>();
    final actual = prov.perfilVisible;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
        backgroundColor: Colors.blue,
      ),
      drawer: const MenuDrawer(),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: actual == null
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.account_circle,
                        size: 80,
                        color: Colors.blue,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'No hay usuario seleccionado',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const SeleccionarUsuarioScreen(),
                          ),
                        ),
                        child: const Text('¿Quién eres?'),
                      ),
                    ],
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ClipOval(
                        child: Image.asset(
                          _fotoPath(actual.nombre),
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return CircleAvatar(
                              radius: 50,
                              backgroundColor:
                                  actual.rol == 'administrador'
                                      ? Colors.blue
                                      : Colors.green,
                              child: Text(
                                _iniciales(actual.nombre),
                                style: const TextStyle(
                                  fontSize: 32,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        actual.nombre,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: actual.rol == 'administrador'
                              ? Colors.blue.shade100
                              : Colors.green.shade100,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          actual.rol == 'administrador'
                              ? 'Administrador'
                              : 'Técnico',
                          style: TextStyle(
                            color: actual.rol == 'administrador'
                                ? Colors.blue.shade900
                                : Colors.green.shade900,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text('Área: ${actual.area}'),
                      Text('Horas extras: ${actual.horas} h'),
                      const SizedBox(height: 12),
                      Consumer<TemaProvider>(
                        builder: (context, tema, child) {
                          return SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('Modo oscuro'),
                            secondary: Icon(
                              tema.modoOscuro
                                  ? Icons.dark_mode
                                  : Icons.light_mode,
                            ),
                            value: tema.modoOscuro,
                            onChanged: (valor) async {
                              await tema.cambiarTema(valor);
                            },
                          );
                        },
                      ),
                      const Text('Control Horas Extras'),
                      const SizedBox(height: 16),
                      if (prov.esAdministrador)
                        OutlinedButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const SeleccionarUsuarioScreen(),
                            ),
                          ),
                          child: const Text('Cambiar usuario'),
                        ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}


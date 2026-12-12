

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../widgets/menu_drawer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _crearAcceso(
    BuildContext context, {
    required String titulo,
    required String descripcion,
    required IconData icono,
    required Color color,
    required String ruta,
  }) {
    return Semantics(
      button: true,
      label: titulo,
      hint: 'Abrir $titulo. $descripcion',
      excludeSemantics: true,
      child: Card(
        elevation: 2,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => context.push(ruta),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icono, color: color, size: 30),
                ),
                const SizedBox(height: 14),
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  descripcion,
                  style: TextStyle(
                    fontSize: 14,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Control de Horas Extras'),
        centerTitle: false,
      ),
      drawer: const MenuDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.blue.shade800,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.access_time_filled,
                    color: Colors.white,
                    size: 38,
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Â¡Bienvenido!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Gestiona las horas extras del equipo '
                    'desde un solo lugar.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 26),
            const Text(
              'Accesos principales',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),

            LayoutBuilder(
              builder: (context, constraints) {
                final ancho = constraints.maxWidth;

                final columnas = ancho >= 700
                    ? 3
                    : ancho >= 380
                        ? 2
                        : 1;

                return GridView.count(
                  crossAxisCount: columnas,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: ancho < 380 ? 2.0 : 1.05,
                  children: [
                    _crearAcceso(
                      context,
                      titulo: 'TÃ©cnicos',
                      descripcion: 'Administrar equipo',
                      icono: Icons.groups,
                      color: Colors.blue,
                      ruta: '/tecnicos',
                    ),
                    _crearAcceso(
                      context,
                      titulo: 'Registrar horas',
                      descripcion: 'Ingresar horas extras',
                      icono: Icons.add_alarm,
                      color: Colors.green,
                      ruta: '/registrar',
                    ),
                    _crearAcceso(
                      context,
                      titulo: 'Resumen',
                      descripcion: 'Consultar estadÃ­sticas',
                      icono: Icons.bar_chart,
                      color: Colors.deepPurple,
                      ruta: '/resumen',
                    ),
                    _crearAcceso(
                      context,
                      titulo: 'Feriados',
                      descripcion: 'Consultar calendario',
                      icono: Icons.calendar_month,
                      color: Colors.orange,
                      ruta: '/feriados',
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
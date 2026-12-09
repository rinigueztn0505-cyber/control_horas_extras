import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'providers/tecnicos_provider.dart';
import 'screens/feriados_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/resumen_screen.dart';
import 'screens/tecnicos_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
        GoRoute(path: '/tecnicos', builder: (context, state) => const TecnicosScreen()),
        GoRoute(path: '/resumen', builder: (context, state) => const ResumenScreen()),
        GoRoute(path: '/feriados', builder: (context, state) => const FeriadosScreen()),
        GoRoute(path: '/perfil', builder: (context, state) => const ProfileScreen()),
      ],
    );

    return ChangeNotifierProvider(
      create: (_) => TecnicosProvider()..cargarFiltroGuardado(),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Control Horas Extras',
        routerConfig: router,
      ),
    );
  }
}
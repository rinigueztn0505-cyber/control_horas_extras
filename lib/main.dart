import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'providers/tecnicos_provider.dart';
import 'providers/tema_provider.dart';
import 'screens/home_screen.dart';
import 'screens/tecnicos_screen.dart';
import 'screens/resumen_screen.dart';
import 'screens/feriados_screen.dart';
import 'screens/registrar_horas_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/seleccionar_usuario_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final provider = TecnicosProvider();
  await provider.cargarFiltroGuardado();

  final temaProvider = TemaProvider();
  await temaProvider.cargarTema();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: provider),
        ChangeNotifierProvider.value(value: temaProvider),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final modoOscuro = context.watch<TemaProvider>().modoOscuro;

    final router = GoRouter(
      initialLocation: '/seleccionar',
      routes: [
        GoRoute(path: '/seleccionar', builder: (context, state) => const SeleccionarUsuarioScreen()),
        GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
        GoRoute(path: '/tecnicos', builder: (context, state) => const TecnicosScreen()),
        GoRoute(path: '/resumen', builder: (context, state) => const ResumenScreen()),
        GoRoute(path: '/feriados', builder: (context, state) => const FeriadosScreen()),
        GoRoute(path: '/registrar', builder: (context, state) => const RegistrarHorasScreen()),
        GoRoute(path: '/perfil', builder: (context, state) => const ProfileScreen()),
      ],
    );

    return MaterialApp.router(
      title: 'Control Horas Extras',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        brightness: Brightness.light,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      themeMode: modoOscuro ? ThemeMode.dark : ThemeMode.light,
    );
  }
}﻿

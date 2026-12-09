class Tecnico {
  final String nombre;
  final String area;
  double horas;
  final String rol; // 'administrador' o 'tecnico'

  Tecnico({
    required this.nombre,
    required this.area,
    required this.horas,
    this.rol = 'tecnico',
  });
}
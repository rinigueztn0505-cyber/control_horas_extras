class Tecnico {
  String nombre;
  String area;
  double horas;
  String rol;

  Tecnico({
    required this.nombre,
    required this.area,
    required this.horas,
    this.rol = 'tecnico',
  });

  // Para guardar en SharedPreferences
  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'area': area,
      'horas': horas,
      'rol': rol,
    };
  }

  // Para leer de SharedPreferences
  factory Tecnico.fromJson(Map<String, dynamic> json) {
    return Tecnico(
      nombre: json['nombre'] as String,
      area: json['area'] as String,
      horas: (json['horas'] as num).toDouble(),
      rol: json['rol'] as String? ?? 'tecnico',
    );
  }
}

class Tecnico {
  String nombre;
  String area;
  String rol;

  double horasIniciales;
  double horasRegistradas;

  // Total acumulado: saldo inicial más registros de HE.
  double get horas => horasIniciales + horasRegistradas;

  // Compatibilidad temporal con el código anterior.
  set horas(double valor) {
    horasIniciales = valor - horasRegistradas;
  }

  Tecnico({
    required this.nombre,
    required this.area,
    required double horas,
    this.rol = 'tecnico',
    double? horasIniciales,
    this.horasRegistradas = 0,
  }) : horasIniciales = horasIniciales ?? horas;

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'area': area,
      'horas': horas,
      'horasIniciales': horasIniciales,
      'horasRegistradas': horasRegistradas,
      'rol': rol,
    };
  }

  factory Tecnico.fromJson(Map<String, dynamic> json) {
    return Tecnico(
      nombre: json['nombre'] as String,
      area: json['area'] as String,
      horas: (json['horas'] as num?)?.toDouble() ?? 0,
      horasIniciales:
          (json['horasIniciales'] as num?)?.toDouble(),
      horasRegistradas:
          (json['horasRegistradas'] as num?)?.toDouble() ?? 0,
      rol: json['rol'] as String? ?? 'tecnico',
    );
  }
}

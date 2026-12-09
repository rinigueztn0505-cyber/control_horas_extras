class RegistroHoras {
  final String id;
  final String tecnico;
  final String area;
  final String numeroCaso;
  final String login;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final String horaInicio;
  final String horaFin;
  final String descripcion;
  final double horas;
  bool aprobado;

  RegistroHoras({
    required this.id,
    required this.tecnico,
    required this.area,
    required this.numeroCaso,
    required this.login,
    required this.fechaInicio,
    required this.fechaFin,
    required this.horaInicio,
    required this.horaFin,
    required this.descripcion,
    required this.horas,
    this.aprobado = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'tecnico': tecnico,
        'area': area,
        'numeroCaso': numeroCaso,
        'login': login,
        'fechaInicio': fechaInicio.toIso8601String(),
        'fechaFin': fechaFin.toIso8601String(),
        'horaInicio': horaInicio,
        'horaFin': horaFin,
        'descripcion': descripcion,
        'horas': horas,
        'aprobado': aprobado,
      };

  factory RegistroHoras.fromJson(Map<String, dynamic> json) {
    return RegistroHoras(
      id: json['id'],
      tecnico: json['tecnico'],
      area: json['area'],
      numeroCaso: json['numeroCaso'],
      login: json['login'],
      fechaInicio: DateTime.parse(json['fechaInicio']),
      fechaFin: DateTime.parse(json['fechaFin']),
      horaInicio: json['horaInicio'],
      horaFin: json['horaFin'],
      descripcion: json['descripcion'],
      horas: (json['horas'] as num).toDouble(),
      aprobado: json['aprobado'] ?? false,
    );
  }
}
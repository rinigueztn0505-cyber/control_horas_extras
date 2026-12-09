class Feriado {
  final String fecha;
  final String nombre;
  final String tipo;
  final bool esFeriadoNacional;

  Feriado({
    required this.fecha,
    required this.nombre,
    required this.tipo,
    required this.esFeriadoNacional,
  });

  factory Feriado.fromJson(Map<String, dynamic> json) {
    return Feriado(
      fecha: json['date'] as String? ?? '',
      nombre: json['localName'] as String? ?? json['name'] as String? ?? 'Feriado',
      tipo: json['types'] != null && (json['types'] as List).isNotEmpty
          ? (json['types'] as List).first.toString()
          : 'Public',
      esFeriadoNacional: json['global'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': fecha,
      'localName': nombre,
      'types': [tipo],
      'global': esFeriadoNacional,
    };
  }
}
import 'package:material_ui/material_ui.dart';

class ResultadoValidacion {
  const ResultadoValidacion({required this.ok, this.mensaje});
  final bool ok;
  final String? mensaje;
}

String _fechaKey(DateTime f) => '${f.year.toString().padLeft(4, '0')}-${f.month.toString().padLeft(2, '0')}-${f.day.toString().padLeft(2, '0')}';

bool esFeriado(DateTime f, Set<String> feriados) => feriados.contains(_fechaKey(f));
bool esFinDeSemana(DateTime f) => f.weekday == DateTime.saturday || f.weekday == DateTime.sunday;

String mensajeFecha(DateTime? f, Set<String> feriados, Map<String, String> nombres) {
  if (f == null) return '';
  if (esFeriado(f, feriados)) return '🎉 FERIADO: ${nombres[_fechaKey(f)] ?? 'Feriado'} - Todo el día cuenta como hora extra.';
  if (esFinDeSemana(f)) return '📅 Fin de semana - Todo el día cuenta como hora extra.';
  return '💼 Día laboral - Solo se permite horas extras de 17:30 a 08:30.';
}


ResultadoValidacion validarHorarioExtra({
  required DateTime fechaInicio,
  required DateTime fechaFin,
  required TimeOfDay horaInicio,
  required TimeOfDay horaFin,
  required Set<String> feriados,
}) {
  final inicioMin = horaInicio.hour * 60 + horaInicio.minute;
  final finMin = horaFin.hour * 60 + horaFin.minute;

  final inicio = DateTime(
    fechaInicio.year,
    fechaInicio.month,
    fechaInicio.day,
    horaInicio.hour,
    horaInicio.minute,
  );

  final fin = DateTime(
    fechaFin.year,
    fechaFin.month,
    fechaFin.day,
    horaFin.hour,
    horaFin.minute,
  );

  if (!fin.isAfter(inicio)) {
    return const ResultadoValidacion(
      ok: false,
      mensaje: 'La fecha y hora de fin deben ser posteriores al inicio.',
    );
  }

  final primerDia = DateTime(
    fechaInicio.year,
    fechaInicio.month,
    fechaInicio.day,
  );

  final ultimoDia = DateTime(
    fechaFin.year,
    fechaFin.month,
    fechaFin.day,
  );

  for (
    var dia = primerDia;
    !dia.isAfter(ultimoDia);
    dia = dia.add(const Duration(days: 1))
  ) {
    final esInicio = dia == primerDia;
    final esFin = dia == ultimoDia;

    final tramoInicio = esInicio ? inicioMin : 0;
    final tramoFin = esFin ? finMin : 1440;

    if (tramoInicio == tramoFin) continue;

    final diaLibre = esFeriado(dia, feriados) ||
        esFinDeSemana(dia);

    if (diaLibre) continue;

    final enMadrugada =
        tramoInicio >= 0 && tramoFin <= 510;

    final enNoche =
        tramoInicio >= 1050 && tramoFin <= 1440;

    if (!enMadrugada && !enNoche) {
      return const ResultadoValidacion(
        ok: false,
        mensaje:
            'De lunes a viernes solo se permiten horas extras de 17:30 a 08:30.',
      );
    }
  }

  return const ResultadoValidacion(ok: true);
}

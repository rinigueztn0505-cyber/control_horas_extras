import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/feriado.dart';

class FeriadoService {
  Future<List<Feriado>> obtenerFeriadosEcuador({int anio = 2026}) async {
    final url = Uri.parse(
      'https://date.nager.at/api/v3/PublicHolidays/$anio/EC',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data
          .map((e) => Feriado.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Error al cargar feriados: ${response.statusCode}');
    }
  }
}
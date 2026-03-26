import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:gestion_dormitorios/data/models/reporte_model.dart';
import 'package:gestion_dormitorios/config/api_config.dart';

abstract class ReporteRemoteDataSource {
  Future<List<ReporteModel>> getReportes(String usuarioID);
  Future<bool> crearReporte(ReporteModel reporte);
}

class ReporteRemoteDataSourceImpl implements ReporteRemoteDataSource {
  final http.Client client;
  ReporteRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ReporteModel>> getReportes(String usuarioID) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/reportes/usuario/$usuarioID");
    final response = await client.get(url);

    if (response.statusCode == 200) {
      final List decoded = json.decode(response.body)['data'];
      return decoded.map((item) => ReporteModel.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar reportes');
    }
  }

  @override
  Future<bool> crearReporte(ReporteModel reporte) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/reportes");
    final response = await client.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(reporte.toJson()),
    );
    return response.statusCode == 201;
  }
}
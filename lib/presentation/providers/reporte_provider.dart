import 'package:flutter/material.dart';
import 'package:gestion_dormitorios/domain/entities/reporte.dart';
import 'package:gestion_dormitorios/data/datasources/reporte_remote_datasource.dart';

class ReporteProvider extends ChangeNotifier {
  final ReporteRemoteDataSource dataSource;
  ReporteProvider({required this.dataSource});

  List<Reporte> _reportes = [];
  bool _isLoading = false;

  List<Reporte> get reportes => _reportes;
  bool get isLoading => _isLoading;

  Future<void> fetchReportes(String usuarioID) async {
    _isLoading = true;
    notifyListeners();
    try {
      _reportes = await dataSource.getReportes(usuarioID);
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

import 'package:gestion_dormitorios/domain/entities/reporte.dart';

class ReporteModel extends Reporte {
  ReporteModel({
    required super.id,
    required super.usuarioID,
    required super.titulo,
    required super.descripcion,
    required super.fecha,
    required super.estado,
  });

  // Mapea el JSON de tu API de Node.js a la Entidad
  factory ReporteModel.fromJson(Map<String, dynamic> json) {
    return ReporteModel(
      id: json['idReporte']?.toString() ?? '',
      usuarioID: json['usuarioID']?.toString() ?? '',
      titulo: json['titulo'] ?? '',
      descripcion: json['descripcion'] ?? '',
      fecha: json['fecha'] ?? '',
      estado: json['estado'] ?? 'Pendiente',
    );
  }

  // Convierte el objeto a JSON para enviarlo al servidor (crear reporte)
  Map<String, dynamic> toJson() {
    return {
      'usuarioID': usuarioID,
      'titulo': titulo,
      'descripcion': descripcion,
      'estado': estado,
    };
  }
}
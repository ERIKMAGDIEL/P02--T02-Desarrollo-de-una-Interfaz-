class Reporte {
  final String id;
  final String usuarioID;
  final String titulo;
  final String descripcion;
  final String fecha;
  final String estado; // Ejemplo: 'Pendiente', 'Resuelto'

  Reporte({
    required this.id,
    required this.usuarioID,
    required this.titulo,
    required this.descripcion,
    required this.fecha,
    required this.estado,
  });
}
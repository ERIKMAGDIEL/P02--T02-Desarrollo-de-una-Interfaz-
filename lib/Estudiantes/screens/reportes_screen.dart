import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart'; // Asegúrate de tener intl en pubspec.yaml

// RUTAS ABSOLUTAS CORREGIDAS
import 'package:gestion_dormitorios/domain/entities/reporte.dart';
import 'package:gestion_dormitorios/presentation/providers/reporte_provider.dart';
import 'package:gestion_dormitorios/providers/user_provider.dart';

class ReportesAlumnoScreen extends StatefulWidget {
  const ReportesAlumnoScreen({super.key});

  @override
  State<ReportesAlumnoScreen> createState() => _ReportesAlumnoScreenState();
}

class _ReportesAlumnoScreenState extends State<ReportesAlumnoScreen> {
  
  @override
  void initState() {
    super.initState();
    // Usamos el Provider para cargar los datos al iniciar
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      if (userProvider.user != null) {
        // Llamamos al método del nuevo ReporteProvider
        Provider.of<ReporteProvider>(context, listen: false)
            .cargarReportes(userProvider.user!.usuarioID);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Escuchamos los cambios en el ReporteProvider
    final reporteProvider = Provider.of<ReporteProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Reportes'),
        centerTitle: true,
      ),
      body: reporteProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : reporteProvider.reportes.isEmpty
              ? const Center(child: Text('No tienes reportes registrados.'))
              : LayoutBuilder(
                  builder: (context, constraints) {
                    const double breakpoint = 600.0;
                    if (constraints.maxWidth < breakpoint) {
                      return _buildPhoneLayout(reporteProvider.reportes);
                    } else {
                      return _buildTabletLayout(reporteProvider.reportes, constraints.maxWidth);
                    }
                  },
                ),
    );
  }

  Widget _buildPhoneLayout(List<Reporte> reportes) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: reportes.length,
      itemBuilder: (context, index) => _buildReporteCard(context, reportes[index]),
    );
  }

  Widget _buildTabletLayout(List<Reporte> reportes, double width) {
    final crossAxisCount = (width / 350).floor().clamp(2, 4);
    return GridView.builder(
      padding: const EdgeInsets.all(24),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        childAspectRatio: 1.8,
      ),
      itemCount: reportes.length,
      itemBuilder: (context, index) => _buildReporteCard(context, reportes[index]),
    );
  }

  Widget _buildReporteCard(BuildContext context, Reporte reporte) {
    // Manejo de fecha string desde la Entidad
    String fechaMostrar = reporte.fecha;
    try {
      DateTime tempDate = DateTime.parse(reporte.fecha);
      fechaMostrar = DateFormat('dd/MM/yyyy').format(tempDate);
    } catch (_) {}

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Fecha: $fechaMostrar',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                _buildStatusBadge(reporte.estado),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              reporte.titulo, // Cambiado de motivo a titulo (Entidad)
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              reporte.descripcion, // Cambiado de descripcion (Entidad)
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String estado) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: estado.toLowerCase() == 'aprobado' ? Colors.green[100] : Colors.orange[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        estado,
        style: TextStyle(
          color: estado.toLowerCase() == 'aprobado' ? Colors.green[800] : Colors.orange[800],
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
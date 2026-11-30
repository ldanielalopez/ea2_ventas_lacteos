import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/producto_provider.dart';
import '../providers/venta_provider.dart';
import '../utils/formatos.dart';
import '../widgets/tarjeta_resumen.dart';
import 'productos_page.dart';
import 'venta_form_page.dart';
import 'ventas_page.dart';

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  void _navegar(BuildContext context, Widget destino) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => destino),
    );
  }

  @override
  Widget build(BuildContext context) {
    final productoProvider = context.watch<ProductoProvider>();
    final ventaProvider = context.watch<VentaProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      appBar: AppBar(
        title: const Text('Ventas - Lácteos'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Resumen del día',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B5E20),
              ),
            ),
            const SizedBox(height: 12),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: TarjetaResumen(
                      titulo: 'Productos activos',
                      valor: '${productoProvider.totalActivos}',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TarjetaResumen(
                      titulo: 'Stock bajo / Agotados',
                      valor: '${productoProvider.conStockBajo}',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: TarjetaResumen(
                titulo: 'Total vendido hoy',
                valor: formatoPesos(ventaProvider.totalHoy),
                tituloArriba: true,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Accesos rápidos',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B5E20),
              ),
            ),
            const SizedBox(height: 12),
            _BotonAcceso(
              titulo: 'Productos',
              subtitulo: 'Gestionar catálogo e inventario',
              icono: Icons.category_outlined,
              onTap: () => _navegar(context, const ProductosPage()),
            ),
            const SizedBox(height: 10),
            _BotonAcceso(
              titulo: 'Registrar venta',
              subtitulo: 'Nueva venta y descuento de stock',
              icono: Icons.shopping_cart_outlined,
              onTap: () => _navegar(context, const VentaFormPage()),
            ),
            const SizedBox(height: 10),
            _BotonAcceso(
              titulo: 'Historial de ventas',
              subtitulo: 'Consultar ventas realizadas',
              icono: Icons.history,
              onTap: () => _navegar(context, const VentasPage()),
            ),
          ],
        ),
      ),
    );
  }
}

class _BotonAcceso extends StatelessWidget {
  final String titulo;
  final String subtitulo;
  final IconData icono;
  final VoidCallback onTap;

  const _BotonAcceso({
    required this.titulo,
    required this.subtitulo,
    required this.icono,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.green.shade100),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFA5D6A7),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icono, color: const Color(0xFF1B5E20)),
        ),
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitulo),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
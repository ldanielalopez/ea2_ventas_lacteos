import 'package:flutter/foundation.dart';

import '../database/database_helper.dart';
import '../models/venta.dart';
import '../utils/formatos.dart';
import 'producto_provider.dart';

class VentaProvider extends ChangeNotifier {
  List _historial = [];
  double _totalHoy = 0;
  double _totalGeneral = 0;
  bool _cargando = false;

  List get historial => _historial;
  double get totalHoy => _totalHoy;
  double get totalGeneral => _totalGeneral;
  bool get cargando => _cargando;

  Future<void> cargarVentas() async {
    _cargando = true;
    notifyListeners();

    _historial = await DatabaseHelper.obtenerHistorialVentas();
    _totalHoy = await DatabaseHelper.totalVendidoEnFecha(fechaHoy());
    _totalGeneral = await DatabaseHelper.totalVendidoGeneral();

    _cargando = false;
    notifyListeners();
  }

  Future<void> registrarVenta(
    Venta venta,
    ProductoProvider productoProvider,
  ) async {
    await DatabaseHelper.registrarVenta(venta);
    await cargarVentas();
    await productoProvider.cargarProductos();
  }
}

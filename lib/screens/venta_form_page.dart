import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../database/database_helper.dart';
import '../models/producto.dart';
import '../models/venta.dart';
import '../providers/producto_provider.dart';
import '../providers/venta_provider.dart';
import '../utils/formatos.dart';
import '../utils/validadores.dart';

class VentaFormPage extends StatefulWidget {
  const VentaFormPage({super.key});

  @override
  State<VentaFormPage> createState() => _VentaFormPageState();
}

class _VentaFormPageState extends State<VentaFormPage> {
  static const List<String> _mediosPago = [
    'Efectivo',
    'Transferencia',
  ];

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _cantidadCtrl = TextEditingController(text: '1');

  List<Producto> _productosDisponibles = [];
  Producto? _productoSeleccionado;
  String _medioPago = _mediosPago.first;
  bool _cargandoProductos = true;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    _cargarProductosDisponibles();
  }

  @override
  void dispose() {
    _cantidadCtrl.dispose();
    super.dispose();
  }

  Future<void> _cargarProductosDisponibles() async {
    final List<Producto> lista = await DatabaseHelper.obtenerProductosParaVenta();
    if (!mounted) return;
    setState(() {
      _productosDisponibles = lista;
      if (lista.isNotEmpty) {
        _productoSeleccionado = lista.first;
      }
      _cargandoProductos = false;
    });
  }

  int get _cantidadActual {
    final int? valor = int.tryParse(_cantidadCtrl.text.trim());
    return (valor != null && valor > 0) ? valor : 0;
  }

  double get _totalAPagar {
    if (_productoSeleccionado == null) return 0;
    return _productoSeleccionado!.precio * _cantidadActual;
  }

  InputDecoration _decoracionCampo(String etiqueta, {String? helper}) {
    return InputDecoration(
      labelText: etiqueta,
      helperText: helper,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade600),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2),
      ),
    );
  }

  Future<void> _confirmarVenta() async {
    if (_productoSeleccionado == null) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() => _guardando = true);

    final Producto producto = _productoSeleccionado!;
    final int cantidad = int.parse(_cantidadCtrl.text.trim());
    final double total = producto.precio * cantidad;

    final Venta venta = Venta(
      productoId: producto.id!,
      cantidad: cantidad,
      precioUnitario: producto.precio,
      total: total,
      medioPago: _medioPago,
      fecha: fechaHoy(),
    );

    try {
      final VentaProvider ventaProvider = context.read<VentaProvider>();
      final ProductoProvider productoProvider = context.read<ProductoProvider>();

      await ventaProvider.registrarVenta(venta, productoProvider);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Venta registrada correctamente'),
          backgroundColor: Color(0xFF2E7D32),
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: const Color(0xFFC62828),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _guardando = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      appBar: AppBar(
        title: const Text('Registrar venta'),
      ),
      body: _cargandoProductos
          ? const Center(child: CircularProgressIndicator())
          : _productosDisponibles.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      'No hay productos activos con stock disponible para vender.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DropdownButtonFormField<Producto>(
                          initialValue: _productoSeleccionado,
                          isExpanded: true,
                          decoration: _decoracionCampo(
                            'Producto',
                            helper:
                                'Solo productos activos con stock disponible',
                          ),
                          items: _productosDisponibles
                              .map(
                                (p) => DropdownMenuItem<Producto>(
                                  value: p,
                                  child: Text(
                                    '${p.nombre} - ${p.unidadMedida} - ${formatoPesos(p.precio)} (Disp: ${p.stock})',
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (nuevo) {
                            if (nuevo != null) {
                              setState(() => _productoSeleccionado = nuevo);
                            }
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _cantidadCtrl,
                          keyboardType: TextInputType.number,
                          decoration: _decoracionCampo('Cantidad'),
                          onChanged: (_) => setState(() {}),
                          validator: (valor) => validarCantidad(
                            valor,
                            _productoSeleccionado?.stock ?? 0,
                          ),
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          initialValue: _medioPago,
                          decoration: _decoracionCampo(
                            'Medio de pago',
                            helper: 'Opciones: Efectivo · Transferencia',
                          ),
                          items: _mediosPago
                              .map(
                                (medio) => DropdownMenuItem<String>(
                                  value: medio,
                                  child: Text(medio),
                                ),
                              )
                              .toList(),
                          onChanged: (valor) {
                            if (valor != null) {
                              setState(() => _medioPago = valor);
                            }
                          },
                        ),
                        const SizedBox(height: 22),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2E7D32),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Total a pagar',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                formatoPesos(_totalAPagar),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (_productoSeleccionado != null) ...[
                                const SizedBox(height: 6),
                                Text(
                                  '$_cantidadActual × ${formatoPesos(_productoSeleccionado!.precio)} · ${_productoSeleccionado!.nombre} ${_productoSeleccionado!.unidadMedida}',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                        FilledButton(
                          onPressed: _guardando ? null : _confirmarVenta,
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF2E7D32),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: const StadiumBorder(),
                          ),
                          child: _guardando
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text(
                                  'Confirmar venta',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
    );
  }
}
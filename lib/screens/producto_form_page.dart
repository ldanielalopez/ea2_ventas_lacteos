import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/producto.dart';
import '../providers/producto_provider.dart';
import '../utils/validadores.dart';

class ProductoFormPage extends StatefulWidget {
  final Producto? producto;

  const ProductoFormPage({super.key, this.producto});

  @override
  State<ProductoFormPage> createState() => _ProductoFormPageState();
}

class _ProductoFormPageState extends State<ProductoFormPage> {
  static const List<String> _categorias = [
    'Yogur',
    'Leches',
    'Queso',
    'Postres',
  ];

  static const List<String> _unidades = [
    'unidad',
    'litro',
    'gramos',
    'kg',
    'ml',
  ];

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombreCtrl;
  late final TextEditingController _precioCtrl;
  late final TextEditingController _stockCtrl;

  late String _categoria;
  late String _unidadMedida;
  late bool _activo;
  bool _guardando = false;

  bool get _esEdicion => widget.producto != null;

  @override
  void initState() {
    super.initState();
    final Producto? p = widget.producto;
    _nombreCtrl = TextEditingController(text: p?.nombre ?? '');
    _precioCtrl = TextEditingController(
      text: p != null
          ? (p.precio == p.precio.roundToDouble()
              ? p.precio.toStringAsFixed(0)
              : p.precio.toString())
          : '',
    );
    _stockCtrl = TextEditingController(
      text: p != null ? '${p.stock}' : '',
    );
    _categoria = (p != null && _categorias.contains(p.categoria))
        ? p.categoria
        : _categorias.first;
    _unidadMedida = (p != null && _unidades.contains(p.unidadMedida))
        ? p.unidadMedida
        : _unidades.first;
    _activo = p?.activo ?? true;
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _precioCtrl.dispose();
    _stockCtrl.dispose();
    super.dispose();
  }

  InputDecoration _decoracionCampo(String etiqueta, {String? hint}) {
    return InputDecoration(
      labelText: etiqueta,
      hintText: hint,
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

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _guardando = true);

    final Producto producto = Producto(
      id: widget.producto?.id,
      nombre: _nombreCtrl.text.trim(),
      categoria: _categoria,
      precio: double.parse(_precioCtrl.text.trim()),
      stock: int.parse(_stockCtrl.text.trim()),
      unidadMedida: _unidadMedida,
      activo: _activo,
    );

    try {
      final ProductoProvider provider = context.read<ProductoProvider>();
      if (_esEdicion) {
        await provider.actualizarProducto(producto);
      } else {
        await provider.agregarProducto(producto);
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _esEdicion
                ? 'Producto actualizado correctamente'
                : 'Producto guardado correctamente',
          ),
          backgroundColor: const Color(0xFF2E7D32),
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      final String mensaje = e.toString().contains('UNIQUE')
          ? 'Ya existe un producto con ese nombre'
          : e.toString().replaceFirst('Exception: ', '');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(mensaje),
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
        title: Text(_esEdicion ? 'Editar producto' : 'Nuevo producto'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nombreCtrl,
                textCapitalization: TextCapitalization.sentences,
                decoration: _decoracionCampo(
                  'Nombre del producto',
                  hint: 'Ej. Kéfir',
                ),
                validator: validarNombre,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _categoria,
                decoration: _decoracionCampo('Categoría'),
                items: _categorias
                    .map(
                      (cat) => DropdownMenuItem<String>(
                        value: cat,
                        child: Text(cat),
                      ),
                    )
                    .toList(),
                onChanged: (valor) {
                  if (valor != null) {
                    setState(() => _categoria = valor);
                  }
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _unidadMedida,
                decoration: _decoracionCampo('Unidad de medida'),
                items: _unidades
                    .map(
                      (unidad) => DropdownMenuItem<String>(
                        value: unidad,
                        child: Text(unidad),
                      ),
                    )
                    .toList(),
                onChanged: (valor) {
                  if (valor != null) {
                    setState(() => _unidadMedida = valor);
                  }
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _precioCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: _decoracionCampo(
                  'Precio (\$)',
                  hint: 'Ej. 11000',
                ),
                validator: validarPrecio,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _stockCtrl,
                keyboardType: TextInputType.number,
                decoration: _decoracionCampo(
                  _esEdicion ? 'Stock disponible' : 'Stock inicial',
                  hint: 'Ej. 12',
                ),
                validator: validarStock,
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 0,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(color: Colors.green.shade100),
                ),
                child: SwitchListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  activeThumbColor: Colors.white,
                  activeTrackColor: const Color(0xFF2E7D32),
                  title: const Text(
                    'Producto activo',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text(
                    'Visible en el catálogo y disponible para venta',
                    style: TextStyle(fontSize: 12),
                  ),
                  value: _activo,
                  onChanged: (valor) => setState(() => _activo = valor),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _guardando ? null : _guardar,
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
                        'Guardar producto',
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
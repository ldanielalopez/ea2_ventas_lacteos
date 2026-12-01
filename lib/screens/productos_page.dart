import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/producto.dart';
import '../providers/producto_provider.dart';
import '../utils/formatos.dart';
import '../widgets/etiqueta_stock.dart';
import 'producto_form_page.dart';

class ProductosPage extends StatefulWidget {
  const ProductosPage({super.key});

  @override
  State<ProductosPage> createState() => _ProductosPageState();
}

class _ProductosPageState extends State<ProductosPage> {
  static const List<String> _categorias = [
    'Todos',
    'Yogur',
    'Leches',
    'Queso',
    'Postres',
  ];

  final TextEditingController _busquedaCtrl = TextEditingController();
  String _categoriaSeleccionada = 'Todos';

  @override
  void dispose() {
    _busquedaCtrl.dispose();
    super.dispose();
  }

  Future<void> _abrirFormulario({Producto? producto}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductoFormPage(producto: producto),
      ),
    );
    if (!mounted) return;
    final String filtroActual = _busquedaCtrl.text.trim();
    if (filtroActual.isNotEmpty) {
      await context.read<ProductoProvider>().cargarProductos(
            filtro: filtroActual,
          );
    }
  }

  Future<void> _confirmarEliminacion(Producto producto) async {
    final bool? confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar producto'),
        content: Text(
          '¿Deseas eliminar "${producto.nombre}" del catálogo?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC62828),
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmar != true || !mounted) return;

    try {
      final ProductoProvider provider = context.read<ProductoProvider>();
      await provider.eliminarProducto(producto.id!);

      final String filtroActual = _busquedaCtrl.text.trim();
      if (filtroActual.isNotEmpty) {
        await provider.cargarProductos(filtro: filtroActual);
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Producto eliminado correctamente'),
          backgroundColor: Color(0xFF2E7D32),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: const Color(0xFFC62828),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ProductoProvider provider = context.watch<ProductoProvider>();
    final List<Producto> productosFiltrados = _categoriaSeleccionada == 'Todos'
        ? provider.productos
        : provider.productos
            .where((p) => p.categoria == _categoriaSeleccionada)
            .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      appBar: AppBar(
        title: const Text('Productos'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
            child: TextField(
              controller: _busquedaCtrl,
              onChanged: (valor) {
                setState(() {});
                context.read<ProductoProvider>().cargarProductos(
                      filtro: valor.trim(),
                    );
              },
              decoration: InputDecoration(
                hintText: 'Buscar producto por nombre...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: _busquedaCtrl.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close, color: Colors.grey),
                        onPressed: () {
                          _busquedaCtrl.clear();
                          setState(() {});
                          context.read<ProductoProvider>().cargarProductos();
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Colors.green.shade100),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Colors.green.shade100),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(
                    color: Color(0xFF2E7D32),
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categorias.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final String categoria = _categorias[index];
                final bool seleccionada = _categoriaSeleccionada == categoria;

                return ChoiceChip(
                  label: Text(categoria),
                  selected: seleccionada,
                  showCheckmark: false,
                  selectedColor: const Color(0xFF2E7D32),
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    color: seleccionada ? Colors.white : Colors.black87,
                    fontWeight:
                        seleccionada ? FontWeight.bold : FontWeight.normal,
                  ),
                  side: BorderSide(
                    color: seleccionada
                        ? const Color(0xFF2E7D32)
                        : Colors.green.shade100,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  onSelected: (_) {
                    setState(() => _categoriaSeleccionada = categoria);
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: provider.cargando
                ? const Center(child: CircularProgressIndicator())
                : productosFiltrados.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            _busquedaCtrl.text.isNotEmpty ||
                                    _categoriaSeleccionada != 'Todos'
                                ? 'No se encontraron productos con ese filtro'
                                : 'No hay productos registrados.\nPresiona + para agregar uno.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
                        itemCount: productosFiltrados.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final Producto producto = productosFiltrados[index];
                          return _TarjetaProducto(
                            producto: producto,
                            onTap: () => _abrirFormulario(producto: producto),
                            onEliminar: () => _confirmarEliminacion(producto),
                          );
                        },
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        onPressed: () => _abrirFormulario(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _TarjetaProducto extends StatelessWidget {
  final Producto producto;
  final VoidCallback onTap;
  final VoidCallback onEliminar;

  const _TarjetaProducto({
    required this.producto,
    required this.onTap,
    required this.onEliminar,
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
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      producto.nombre,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Categoría: ${producto.categoria}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 10,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          formatoPesos(producto.precio),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B5E20),
                          ),
                        ),
                        EtiquetaStock(stock: producto.stock),
                        if (!producto.activo)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Inactivo',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Eliminar producto',
                icon: Icon(
                  Icons.delete_outline,
                  color: Colors.blueGrey.shade600,
                ),
                onPressed: onEliminar,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
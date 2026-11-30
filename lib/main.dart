import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/producto_provider.dart';
import 'providers/venta_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProductoProvider()..cargarProductos(),
        ),
        ChangeNotifierProvider(
          create: (_) => VentaProvider()..cargarVentas(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ventas - Lácteos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2E7D32),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Ventas - Lácteos')),
        body: const Center(child: Text('Base configurada correctamente')),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class EtiquetaStock extends StatelessWidget {
  final int stock;

  const EtiquetaStock({super.key, required this.stock});

  @override
  Widget build(BuildContext context) {
    final String texto;
    final Color colorTexto;
    final Color colorFondo;

    if (stock == 0) {
      texto = 'Agotado (0)';
      colorTexto = const Color(0xFFC62828);
      colorFondo = const Color(0xFFFFEBEE);
    } else if (stock <= 5) {
      texto = 'Stock bajo ($stock)';
      colorTexto = const Color(0xFFEF6C00);
      colorFondo = const Color(0xFFFFF3E0);
    } else {
      texto = 'Disponible ($stock)';
      colorTexto = const Color(0xFF2E7D32);
      colorFondo = const Color(0xFFE8F5E9);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: colorFondo,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        texto,
        style: TextStyle(
          color: colorTexto,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

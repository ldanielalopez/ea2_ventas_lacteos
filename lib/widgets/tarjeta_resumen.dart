import 'package:flutter/material.dart';

class TarjetaResumen extends StatelessWidget {
  final String titulo;
  final String valor;
  final bool tituloArriba;

  const TarjetaResumen({
    super.key,
    required this.titulo,
    required this.valor,
    this.tituloArriba = false,
  });

  @override
  Widget build(BuildContext context) {
    final Widget textoTitulo = Text(
      titulo,
      style: TextStyle(
        fontSize: 13,
        color: Colors.grey.shade700,
      ),
    );

    final Widget textoValor = Text(
      valor,
      style: const TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: Color(0xFF1B5E20),
      ),
    );

    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.green.shade100),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: tituloArriba
              ? [
                  textoTitulo,
                  const SizedBox(height: 6),
                  textoValor,
                ]
              : [
                  textoValor,
                  const SizedBox(height: 6),
                  textoTitulo,
                ],
        ),
      ),
    );
  }
}
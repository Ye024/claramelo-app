// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/material.dart';

class AdminSalesChart extends StatelessWidget {
  const AdminSalesChart({
    super.key,
    this.width,
    this.height,
    this.pendientes = 0,
    this.enPreparacion = 0,
    this.enCamino = 0,
    this.entregados = 0,
    this.totalVentas = 0.0,
  });

  final double? width;
  final double? height;
  final int? pendientes;
  final int? enPreparacion;
  final int? enCamino;
  final int? entregados;
  final double? totalVentas;

  @override
  Widget build(BuildContext context) {
    final p = (pendientes ?? 0) < 0 ? 0 : (pendientes ?? 0);
    final ep = (enPreparacion ?? 0) < 0 ? 0 : (enPreparacion ?? 0);
    final ec = (enCamino ?? 0) < 0 ? 0 : (enCamino ?? 0);
    final en = (entregados ?? 0) < 0 ? 0 : (entregados ?? 0);
    final ventas = totalVentas ?? 0.0;

    final maxVal = [p, ep, ec, en, 1].reduce((a, b) => a > b ? a : b);
    final totalPedidos = p + ep + ec + en;

    final items = [
      ('Pendientes', p, const Color(0xFFC87F4E)),
      ('Preparación', ep, const Color(0xFFB05007)),
      ('En camino', ec, const Color(0xFF8C4A27)),
      ('Entregados', en, const Color(0xFF542617)),
    ];

    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF0E7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1DBCA), width: 1.5),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth =
              constraints.maxWidth.isFinite ? constraints.maxWidth : 320.0;
          return FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: maxWidth,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Resumen de Pedidos',
                          style: TextStyle(
                            color: Color(0xFF542617),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8F0E0),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFC87F4E)),
                        ),
                        child: Text(
                          '₡${ventas.toStringAsFixed(0)}',
                          style: const TextStyle(
                            color: Color(0xFFB05007),
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...items.map((item) {
                    final label = item.$1;
                    final count = item.$2;
                    final color = item.$3;
                    final ratio = count / maxVal;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 84,
                            child: Text(
                              label,
                              style: const TextStyle(
                                color: Color(0xFF542617),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              height: 14,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF1DBCA),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              alignment: Alignment.centerLeft,
                              child: FractionallySizedBox(
                                widthFactor: ratio.clamp(0.0, 1.0),
                                child: Container(
                                  height: 14,
                                  decoration: BoxDecoration(
                                    color: color,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 28,
                            child: Text(
                              '$count',
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                color: Color(0xFF542617),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const Divider(color: Color(0xFFF1DBCA), height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total pedidos: $totalPedidos',
                        style: const TextStyle(
                          color: Color(0xFFC87F4E),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Ventas: ₡${ventas.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: Color(0xFF542617),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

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

class OrderStatusStepper extends StatelessWidget {
  const OrderStatusStepper({
    super.key,
    this.width,
    this.height,
    this.estado = 'pendiente',
  });

  final double? width;
  final double? height;
  final String? estado;

  int _resolveStep(String normalized) {
    if (normalized.contains('entregado')) return 3;
    if (normalized.contains('camino')) return 2;
    if (normalized.contains('prepar')) return 1;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final normalized = (estado ?? 'pendiente').trim().toLowerCase();
    final isCancelled = normalized.contains('cancel');

    if (isCancelled) {
      return Container(
        width: width,
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F0E0),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFB05007), width: 1.5),
        ),
        child: const Center(
          child: Row(
            children: [
              Icon(
                Icons.cancel_outlined,
                color: Color(0xFFB05007),
                size: 24,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pedido Cancelado',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Color(0xFF542617),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Este pedido fue cancelado y no continuará en proceso.',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Color(0xFFC87F4E),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    final currentStep = _resolveStep(normalized);
    const labels = ['Pendiente', 'Preparando', 'En camino', 'Entregado'];
    const icons = [
      Icons.receipt_long_rounded,
      Icons.bakery_dining_rounded,
      Icons.delivery_dining_rounded,
      Icons.check_circle_rounded,
    ];

    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF0E7),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFF1DBCA), width: 1.2),
      ),
      child: Center(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(labels.length * 2 - 1, (index) {
            if (index.isOdd) {
              final stepLeft = index ~/ 2;
              final activeLine = stepLeft < currentStep;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Container(
                    height: 3,
                    decoration: BoxDecoration(
                      color: activeLine
                          ? const Color(0xFFB05007)
                          : const Color(0xFFF1DBCA),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              );
            }

            final step = index ~/ 2;
            final isCompleted = step < currentStep;
            final isCurrent = step == currentStep;
            final isActive = isCompleted || isCurrent;

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive
                        ? const Color(0xFFB05007)
                        : const Color(0xFFF8F0E0),
                    border: Border.all(
                      color: isCurrent
                          ? const Color(0xFF542617)
                          : isActive
                              ? const Color(0xFFB05007)
                              : const Color(0xFFC87F4E),
                      width: isCurrent ? 2 : 1.2,
                    ),
                  ),
                  child: Icon(
                    icons[step],
                    size: 16,
                    color: isActive
                        ? const Color(0xFFFFFFFF)
                        : const Color(0xFFC87F4E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  labels[step],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10.5,
                    height: 1.1,
                    fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
                    color: isActive
                        ? const Color(0xFF542617)
                        : const Color(0xFFC87F4E),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}

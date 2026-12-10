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
import 'package:qr_flutter/qr_flutter.dart';

class ClarameloQrSinpe extends StatelessWidget {
  const ClarameloQrSinpe({
    super.key,
    this.width,
    this.height,
    this.codigo = 'CLARAMELO-SINPE',
    this.monto = 0.0,
    this.titulo = 'Pago SINPE Móvil',
  });

  final double? width;
  final double? height;
  final String? codigo;
  final double? monto;
  final String? titulo;

  @override
  Widget build(BuildContext context) {
    final safeCodigo = (codigo == null || codigo!.trim().isEmpty)
        ? 'CLARAMELO-SINPE'
        : codigo!;
    final safeMonto = monto ?? 0.0;
    final safeTitulo = (titulo == null || titulo!.trim().isEmpty)
        ? 'Pago SINPE Móvil'
        : titulo!;
    final qrPayload = '$safeCodigo|CRC:${safeMonto.toStringAsFixed(0)}';

    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF0E7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1DBCA), width: 1.5),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth =
              constraints.maxWidth.isFinite ? constraints.maxWidth : 320.0;
          return Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: SizedBox(
                width: maxWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      safeTitulo,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF542617),
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFF1DBCA)),
                      ),
                      child: QrImageView(
                        data: qrPayload,
                        version: QrVersions.auto,
                        size: 136,
                        backgroundColor: const Color(0xFFFFFFFF),
                        eyeStyle: const QrEyeStyle(
                          eyeShape: QrEyeShape.square,
                          color: Color(0xFF542617),
                        ),
                        dataModuleStyle: const QrDataModuleStyle(
                          dataModuleShape: QrDataModuleShape.square,
                          color: Color(0xFF542617),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F0E0),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFC87F4E)),
                      ),
                      child: Text(
                        'Monto: ₡${safeMonto.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: Color(0xFFB05007),
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      safeCodigo,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFFC87F4E),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

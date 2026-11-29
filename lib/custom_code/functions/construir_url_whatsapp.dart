import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

String construirUrlWhatsapp(
  String? nombre,
  String? resumen,
  double? total,
  String? metodoPago,
  String? direccion,
) {
  final mensaje = '¡Hola Claramelo! Quiero confirmar mi pedido:\n'
      'Cliente: ${nombre ?? 'Cliente'}\n'
      'Productos: ${resumen ?? ''}\n'
      'Total: ₡${(total ?? 0.0).toStringAsFixed(0)}\n'
      'Método de pago: ${metodoPago ?? 'Por definir'}\n'
      'Dirección: ${direccion ?? 'Por definir'}';
  return 'https://wa.me/50688888888?text=${Uri.encodeComponent(mensaje)}';
}

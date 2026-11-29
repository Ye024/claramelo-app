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

List<ProductosRecord> filtrarProductos(
  List<ProductosRecord> productos,
  String texto,
  String categoria,
) {
  final lista = productos;
  final t = texto.toLowerCase().trim();

  return lista.where((p) {
    final coincideTexto = t.isEmpty || p.nombre.toLowerCase().contains(t);
    final coincideCategoria = categoria == 'Todos' ||
        categoria.trim().isEmpty ||
        p.categoria == categoria;
    return coincideTexto && coincideCategoria;
  }).toList();
}

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'admin_panel_widget.dart' show AdminPanelWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AdminPanelModel extends FlutterFlowModel<AdminPanelWidget> {
  ///  Local state fields for this page.

  List<PedidosRecord> pedidosLista = [];
  void addToPedidosLista(PedidosRecord item) => pedidosLista.add(item);
  void removeFromPedidosLista(PedidosRecord item) => pedidosLista.remove(item);
  void removeAtIndexFromPedidosLista(int index) => pedidosLista.removeAt(index);
  void insertAtIndexInPedidosLista(int index, PedidosRecord item) =>
      pedidosLista.insert(index, item);
  void updatePedidosListaAtIndex(int index, Function(PedidosRecord) updateFn) =>
      pedidosLista[index] = updateFn(pedidosLista[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in AdminPanel widget.
  List<PedidosRecord>? pedidosRes;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

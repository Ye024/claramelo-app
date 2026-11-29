import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'iniciar_sesion_widget.dart' show IniciarSesionWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class IniciarSesionModel extends FlutterFlowModel<IniciarSesionWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for correoLogin widget.
  FocusNode? correoLoginFocusNode;
  TextEditingController? correoLoginTextController;
  String? Function(BuildContext, String?)? correoLoginTextControllerValidator;
  // State field(s) for contraLogin widget.
  late FocusNode contraLoginPasswordVisibilityFocusNode;
  FocusNode? contraLoginFocusNode;
  TextEditingController? contraLoginTextController;
  late bool contraLoginVisibility;
  String? Function(BuildContext, String?)? contraLoginTextControllerValidator;

  @override
  void initState(BuildContext context) {
    contraLoginPasswordVisibilityFocusNode = FocusNode();
    contraLoginVisibility = false;
  }

  @override
  void dispose() {
    correoLoginFocusNode?.dispose();
    correoLoginTextController?.dispose();

    contraLoginFocusNode?.dispose();
    contraLoginTextController?.dispose();
    contraLoginPasswordVisibilityFocusNode.dispose();
  }
}

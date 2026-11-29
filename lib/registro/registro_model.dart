import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'registro_widget.dart' show RegistroWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RegistroModel extends FlutterFlowModel<RegistroWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nombreRegistro widget.
  FocusNode? nombreRegistroFocusNode;
  TextEditingController? nombreRegistroTextController;
  String? Function(BuildContext, String?)?
      nombreRegistroTextControllerValidator;
  String? _nombreRegistroTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'i9azrwch' /* Ingresa tu nombre completo */,
      );
    }

    return null;
  }

  // State field(s) for correoRegistro widget.
  FocusNode? correoRegistroFocusNode;
  TextEditingController? correoRegistroTextController;
  String? Function(BuildContext, String?)?
      correoRegistroTextControllerValidator;
  String? _correoRegistroTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'p3uwevnz' /* Ingresa un correo electrónico ... */,
      );
    }
    return null;
  }

  // State field(s) for contraRegistro widget.
  late FocusNode contraRegistroPasswordVisibilityFocusNode;
  FocusNode? contraRegistroFocusNode;
  TextEditingController? contraRegistroTextController;
  late bool contraRegistroVisibility;
  String? Function(BuildContext, String?)?
      contraRegistroTextControllerValidator;
  String? _contraRegistroTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (val.length < 6) {
      return FFLocalizations.of(context).getText(
        's318ls0n' /* La contraseña debe tener al me... */,
      );
    }

    return null;
  }

  // State field(s) for confirmarContraRegistro widget.
  late FocusNode confirmarContraRegistroPasswordVisibilityFocusNode;
  FocusNode? confirmarContraRegistroFocusNode;
  TextEditingController? confirmarContraRegistroTextController;
  late bool confirmarContraRegistroVisibility;
  String? Function(BuildContext, String?)?
      confirmarContraRegistroTextControllerValidator;
  String? _confirmarContraRegistroTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'itl8ikko' /* Confirma tu contraseña */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    nombreRegistroTextControllerValidator =
        _nombreRegistroTextControllerValidator;
    correoRegistroTextControllerValidator =
        _correoRegistroTextControllerValidator;
    contraRegistroPasswordVisibilityFocusNode = FocusNode();
    contraRegistroVisibility = false;
    contraRegistroTextControllerValidator =
        _contraRegistroTextControllerValidator;
    confirmarContraRegistroPasswordVisibilityFocusNode = FocusNode();
    confirmarContraRegistroVisibility = false;
    confirmarContraRegistroTextControllerValidator =
        _confirmarContraRegistroTextControllerValidator;
  }

  @override
  void dispose() {
    nombreRegistroFocusNode?.dispose();
    nombreRegistroTextController?.dispose();

    correoRegistroFocusNode?.dispose();
    correoRegistroTextController?.dispose();

    contraRegistroFocusNode?.dispose();
    contraRegistroTextController?.dispose();
    contraRegistroPasswordVisibilityFocusNode.dispose();
    confirmarContraRegistroFocusNode?.dispose();
    confirmarContraRegistroTextController?.dispose();
    confirmarContraRegistroPasswordVisibilityFocusNode.dispose();
  }
}

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'admin_cupones_widget.dart' show AdminCuponesWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AdminCuponesModel extends FlutterFlowModel<AdminCuponesWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  // State field(s) for codigoInput widget.
  FocusNode? codigoInputFocusNode;
  TextEditingController? codigoInputTextController;
  String? Function(BuildContext, String?)? codigoInputTextControllerValidator;
  String? _codigoInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'bhnmopiz' /* Ingresa el código del cupón */,
      );
    }

    return null;
  }

  // State field(s) for descCuponInput widget.
  FocusNode? descCuponInputFocusNode;
  TextEditingController? descCuponInputTextController;
  String? Function(BuildContext, String?)?
      descCuponInputTextControllerValidator;
  String? _descCuponInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'szq0z6wv' /* Ingresa la descripción del cup... */,
      );
    }

    return null;
  }

  // State field(s) for porcentajeInput widget.
  FocusNode? porcentajeInputFocusNode;
  TextEditingController? porcentajeInputTextController;
  String? Function(BuildContext, String?)?
      porcentajeInputTextControllerValidator;
  String? _porcentajeInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        't8lbof2i' /* Ingresa el porcentaje de descu... */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  CuponesRecord? document;
  // State field(s) for nombreCatInput widget.
  FocusNode? nombreCatInputFocusNode;
  TextEditingController? nombreCatInputTextController;
  String? Function(BuildContext, String?)?
      nombreCatInputTextControllerValidator;
  String? _nombreCatInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ht5yueh1' /* Ingresa el nombre de la catego... */,
      );
    }

    return null;
  }

  // State field(s) for descCatInput widget.
  FocusNode? descCatInputFocusNode;
  TextEditingController? descCatInputTextController;
  String? Function(BuildContext, String?)? descCatInputTextControllerValidator;
  String? _descCatInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'vykglvge' /* Ingresa la descripción de la c... */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  CategoriasRecord? document2;

  @override
  void initState(BuildContext context) {
    codigoInputTextControllerValidator = _codigoInputTextControllerValidator;
    descCuponInputTextControllerValidator =
        _descCuponInputTextControllerValidator;
    porcentajeInputTextControllerValidator =
        _porcentajeInputTextControllerValidator;
    nombreCatInputTextControllerValidator =
        _nombreCatInputTextControllerValidator;
    descCatInputTextControllerValidator = _descCatInputTextControllerValidator;
  }

  @override
  void dispose() {
    codigoInputFocusNode?.dispose();
    codigoInputTextController?.dispose();

    descCuponInputFocusNode?.dispose();
    descCuponInputTextController?.dispose();

    porcentajeInputFocusNode?.dispose();
    porcentajeInputTextController?.dispose();

    nombreCatInputFocusNode?.dispose();
    nombreCatInputTextController?.dispose();

    descCatInputFocusNode?.dispose();
    descCatInputTextController?.dispose();
  }
}

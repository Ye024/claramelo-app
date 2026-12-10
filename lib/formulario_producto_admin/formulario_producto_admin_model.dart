import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import 'formulario_producto_admin_widget.dart'
    show FormularioProductoAdminWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FormularioProductoAdminModel
    extends FlutterFlowModel<FormularioProductoAdminWidget> {
  ///  Local state fields for this page.

  String? imagenSubida = '';

  bool? disponibleVal = true;

  String? categoriaVal = 'Postres';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - Read Document] action in FormularioProductoAdmin widget.
  ProductosRecord? prodActual;
  // State field(s) for nombreProdInput widget.
  FocusNode? nombreProdInputFocusNode;
  TextEditingController? nombreProdInputTextController;
  String? Function(BuildContext, String?)?
      nombreProdInputTextControllerValidator;
  String? _nombreProdInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'hwqqc8bu' /* Ingresa el nombre del producto */,
      );
    }

    return null;
  }

  // State field(s) for descripcionProdInput widget.
  FocusNode? descripcionProdInputFocusNode;
  TextEditingController? descripcionProdInputTextController;
  String? Function(BuildContext, String?)?
      descripcionProdInputTextControllerValidator;
  String? _descripcionProdInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '8czwdfgr' /* Ingresa la descripción del pro... */,
      );
    }

    return null;
  }

  // State field(s) for precioProdInput widget.
  FocusNode? precioProdInputFocusNode;
  TextEditingController? precioProdInputTextController;
  String? Function(BuildContext, String?)?
      precioProdInputTextControllerValidator;
  String? _precioProdInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'gjibfour' /* Ingresa el precio en colones */,
      );
    }

    return null;
  }

  // State field(s) for porcionesProdInput widget.
  FocusNode? porcionesProdInputFocusNode;
  TextEditingController? porcionesProdInputTextController;
  String? Function(BuildContext, String?)?
      porcionesProdInputTextControllerValidator;
  String? _porcionesProdInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'g68le281' /* Ingresa la cantidad de porcion... */,
      );
    }

    return null;
  }

  // State field(s) for categoriaProdDropdown widget.
  String? categoriaProdDropdownValue;
  FormFieldController<String>? categoriaProdDropdownValueController;
  // State field(s) for disponibleToggle widget.
  bool? disponibleToggleValue;
  bool isDataUploading_fotoProductoCloud = false;
  FFUploadedFile uploadedLocalFile_fotoProductoCloud =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (UploadToCloudinary)] action in Button widget.
  ApiCallResponse? cloudProdRes;
  // State field(s) for urlImagenProdInput widget.
  FocusNode? urlImagenProdInputFocusNode;
  TextEditingController? urlImagenProdInputTextController;
  String? Function(BuildContext, String?)?
      urlImagenProdInputTextControllerValidator;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ProductosRecord? document;

  @override
  void initState(BuildContext context) {
    nombreProdInputTextControllerValidator =
        _nombreProdInputTextControllerValidator;
    descripcionProdInputTextControllerValidator =
        _descripcionProdInputTextControllerValidator;
    precioProdInputTextControllerValidator =
        _precioProdInputTextControllerValidator;
    porcionesProdInputTextControllerValidator =
        _porcionesProdInputTextControllerValidator;
  }

  @override
  void dispose() {
    nombreProdInputFocusNode?.dispose();
    nombreProdInputTextController?.dispose();

    descripcionProdInputFocusNode?.dispose();
    descripcionProdInputTextController?.dispose();

    precioProdInputFocusNode?.dispose();
    precioProdInputTextController?.dispose();

    porcionesProdInputFocusNode?.dispose();
    porcionesProdInputTextController?.dispose();

    urlImagenProdInputFocusNode?.dispose();
    urlImagenProdInputTextController?.dispose();
  }
}

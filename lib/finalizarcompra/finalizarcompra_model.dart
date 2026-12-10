import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'finalizarcompra_widget.dart' show FinalizarcompraWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FinalizarcompraModel extends FlutterFlowModel<FinalizarcompraWidget> {
  ///  Local state fields for this page.

  double? descuentoPorcentaje = 0.0;

  String? cuponAplicado = '';

  String? comprobanteUrl = '';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nombreCliente widget.
  FocusNode? nombreClienteFocusNode;
  TextEditingController? nombreClienteTextController;
  String? Function(BuildContext, String?)? nombreClienteTextControllerValidator;
  String? _nombreClienteTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        't2nss1np' /* Ingresa tu nombre completo */,
      );
    }

    return null;
  }

  // State field(s) for telefonoCliente widget.
  FocusNode? telefonoClienteFocusNode;
  TextEditingController? telefonoClienteTextController;
  String? Function(BuildContext, String?)?
      telefonoClienteTextControllerValidator;
  String? _telefonoClienteTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'xfnasb2t' /* Ingresa tu teléfono */,
      );
    }

    return null;
  }

  // State field(s) for direccionCliente widget.
  FocusNode? direccionClienteFocusNode;
  TextEditingController? direccionClienteTextController;
  String? Function(BuildContext, String?)?
      direccionClienteTextControllerValidator;
  String? _direccionClienteTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'sv274hsk' /* Ingresa la dirección de entreg... */,
      );
    }

    return null;
  }

  // State field(s) for notasCliente widget.
  FocusNode? notasClienteFocusNode;
  TextEditingController? notasClienteTextController;
  String? Function(BuildContext, String?)? notasClienteTextControllerValidator;
  // State field(s) for codigoCupon widget.
  FocusNode? codigoCuponFocusNode;
  TextEditingController? codigoCuponTextController;
  String? Function(BuildContext, String?)? codigoCuponTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  CuponesRecord? cuponDoc;
  // State field(s) for metodoPagoDropdown widget.
  String? metodoPagoDropdownValue;
  FormFieldController<String>? metodoPagoDropdownValueController;
  bool isDataUploading_comprobanteCloud = false;
  FFUploadedFile uploadedLocalFile_comprobanteCloud =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (UploadToCloudinary)] action in Button widget.
  ApiCallResponse? cloudCompRes;
  // State field(s) for urlComprobanteInput widget.
  FocusNode? urlComprobanteInputFocusNode;
  TextEditingController? urlComprobanteInputTextController;
  String? Function(BuildContext, String?)?
      urlComprobanteInputTextControllerValidator;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  PedidosRecord? pedidoCreado;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  HistorialEstadosRecord? document;

  @override
  void initState(BuildContext context) {
    nombreClienteTextControllerValidator =
        _nombreClienteTextControllerValidator;
    telefonoClienteTextControllerValidator =
        _telefonoClienteTextControllerValidator;
    direccionClienteTextControllerValidator =
        _direccionClienteTextControllerValidator;
  }

  @override
  void dispose() {
    nombreClienteFocusNode?.dispose();
    nombreClienteTextController?.dispose();

    telefonoClienteFocusNode?.dispose();
    telefonoClienteTextController?.dispose();

    direccionClienteFocusNode?.dispose();
    direccionClienteTextController?.dispose();

    notasClienteFocusNode?.dispose();
    notasClienteTextController?.dispose();

    codigoCuponFocusNode?.dispose();
    codigoCuponTextController?.dispose();

    urlComprobanteInputFocusNode?.dispose();
    urlComprobanteInputTextController?.dispose();
  }
}

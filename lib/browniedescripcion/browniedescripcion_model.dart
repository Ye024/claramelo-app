import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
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
import 'browniedescripcion_widget.dart' show BrowniedescripcionWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BrowniedescripcionModel
    extends FlutterFlowModel<BrowniedescripcionWidget> {
  ///  Local state fields for this page.

  int? cantidad = 1;

  String? tamanoSeleccionado = '';

  String? coberturaSeleccionada = '';

  int? calificacionNueva = 5;

  String? fotoResenaUrl = '';

  double? precioCalculado = 0.0;

  ///  State fields for stateful widgets in this page.

  // State field(s) for tamanoChips widget.
  FormFieldController<List<String>>? tamanoChipsValueController;
  String? get tamanoChipsValue =>
      tamanoChipsValueController?.value?.firstOrNull;
  set tamanoChipsValue(String? val) =>
      tamanoChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for coberturaChips widget.
  FormFieldController<List<String>>? coberturaChipsValueController;
  String? get coberturaChipsValue =>
      coberturaChipsValueController?.value?.firstOrNull;
  set coberturaChipsValue(String? val) =>
      coberturaChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for comentarioResena widget.
  FocusNode? comentarioResenaFocusNode;
  TextEditingController? comentarioResenaTextController;
  String? Function(BuildContext, String?)?
      comentarioResenaTextControllerValidator;
  bool isDataUploading_fotoResenaCloud = false;
  FFUploadedFile uploadedLocalFile_fotoResenaCloud =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (UploadToCloudinary)] action in Button widget.
  ApiCallResponse? cloudResenaRes;
  // State field(s) for urlFotoResenaInput widget.
  FocusNode? urlFotoResenaInputFocusNode;
  TextEditingController? urlFotoResenaInputTextController;
  String? Function(BuildContext, String?)?
      urlFotoResenaInputTextControllerValidator;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  ProductosRecord? prodResena;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ResenasRecord? document;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    comentarioResenaFocusNode?.dispose();
    comentarioResenaTextController?.dispose();

    urlFotoResenaInputFocusNode?.dispose();
    urlFotoResenaInputTextController?.dispose();
  }
}

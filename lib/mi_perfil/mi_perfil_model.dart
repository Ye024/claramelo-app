import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'mi_perfil_widget.dart' show MiPerfilWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MiPerfilModel extends FlutterFlowModel<MiPerfilWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_avatarCloud = false;
  FFUploadedFile uploadedLocalFile_avatarCloud =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (UploadToCloudinary)] action in Button widget.
  ApiCallResponse? cloudAvatarRes;
  // State field(s) for urlAvatarInput widget.
  FocusNode? urlAvatarInputFocusNode;
  TextEditingController? urlAvatarInputTextController;
  String? Function(BuildContext, String?)?
      urlAvatarInputTextControllerValidator;
  // State field(s) for nombrePerfil widget.
  FocusNode? nombrePerfilFocusNode;
  TextEditingController? nombrePerfilTextController;
  String? Function(BuildContext, String?)? nombrePerfilTextControllerValidator;
  String? _nombrePerfilTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '5061ywmm' /* Ingresa tu nombre */,
      );
    }

    return null;
  }

  // State field(s) for telefonoPerfil widget.
  FocusNode? telefonoPerfilFocusNode;
  TextEditingController? telefonoPerfilTextController;
  String? Function(BuildContext, String?)?
      telefonoPerfilTextControllerValidator;

  @override
  void initState(BuildContext context) {
    nombrePerfilTextControllerValidator = _nombrePerfilTextControllerValidator;
  }

  @override
  void dispose() {
    urlAvatarInputFocusNode?.dispose();
    urlAvatarInputTextController?.dispose();

    nombrePerfilFocusNode?.dispose();
    nombrePerfilTextController?.dispose();

    telefonoPerfilFocusNode?.dispose();
    telefonoPerfilTextController?.dispose();
  }
}

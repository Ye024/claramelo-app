import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Collection notificaciones
class NotificacionesRecord extends FirestoreRecord {
  NotificacionesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "usuario_uid" field.
  String? _usuarioUid;
  String get usuarioUid => _usuarioUid ?? '';
  bool hasUsuarioUid() => _usuarioUid != null;

  // "titulo" field.
  String? _titulo;
  String get titulo => _titulo ?? '';
  bool hasTitulo() => _titulo != null;

  // "mensaje" field.
  String? _mensaje;
  String get mensaje => _mensaje ?? '';
  bool hasMensaje() => _mensaje != null;

  // "leida" field.
  bool? _leida;
  bool get leida => _leida ?? false;
  bool hasLeida() => _leida != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "pedido_ref" field.
  DocumentReference? _pedidoRef;
  DocumentReference? get pedidoRef => _pedidoRef;
  bool hasPedidoRef() => _pedidoRef != null;

  void _initializeFields() {
    _usuarioUid = snapshotData['usuario_uid'] as String?;
    _titulo = snapshotData['titulo'] as String?;
    _mensaje = snapshotData['mensaje'] as String?;
    _leida = snapshotData['leida'] as bool?;
    _fecha = snapshotData['fecha'] as DateTime?;
    _pedidoRef = snapshotData['pedido_ref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('notificaciones');

  static Stream<NotificacionesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NotificacionesRecord.fromSnapshot(s));

  static Future<NotificacionesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => NotificacionesRecord.fromSnapshot(s));

  static NotificacionesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NotificacionesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NotificacionesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NotificacionesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NotificacionesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NotificacionesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createNotificacionesRecordData({
  String? usuarioUid,
  String? titulo,
  String? mensaje,
  bool? leida,
  DateTime? fecha,
  DocumentReference? pedidoRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'usuario_uid': usuarioUid,
      'titulo': titulo,
      'mensaje': mensaje,
      'leida': leida,
      'fecha': fecha,
      'pedido_ref': pedidoRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class NotificacionesRecordDocumentEquality
    implements Equality<NotificacionesRecord> {
  const NotificacionesRecordDocumentEquality();

  @override
  bool equals(NotificacionesRecord? e1, NotificacionesRecord? e2) {
    return e1?.usuarioUid == e2?.usuarioUid &&
        e1?.titulo == e2?.titulo &&
        e1?.mensaje == e2?.mensaje &&
        e1?.leida == e2?.leida &&
        e1?.fecha == e2?.fecha &&
        e1?.pedidoRef == e2?.pedidoRef;
  }

  @override
  int hash(NotificacionesRecord? e) => const ListEquality().hash(
      [e?.usuarioUid, e?.titulo, e?.mensaje, e?.leida, e?.fecha, e?.pedidoRef]);

  @override
  bool isValidKey(Object? o) => o is NotificacionesRecord;
}

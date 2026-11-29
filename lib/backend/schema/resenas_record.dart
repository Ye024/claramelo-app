import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Collection resenas
class ResenasRecord extends FirestoreRecord {
  ResenasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "producto_ref" field.
  DocumentReference? _productoRef;
  DocumentReference? get productoRef => _productoRef;
  bool hasProductoRef() => _productoRef != null;

  // "producto_nombre" field.
  String? _productoNombre;
  String get productoNombre => _productoNombre ?? '';
  bool hasProductoNombre() => _productoNombre != null;

  // "usuario_uid" field.
  String? _usuarioUid;
  String get usuarioUid => _usuarioUid ?? '';
  bool hasUsuarioUid() => _usuarioUid != null;

  // "usuario_nombre" field.
  String? _usuarioNombre;
  String get usuarioNombre => _usuarioNombre ?? '';
  bool hasUsuarioNombre() => _usuarioNombre != null;

  // "calificacion" field.
  int? _calificacion;
  int get calificacion => _calificacion ?? 0;
  bool hasCalificacion() => _calificacion != null;

  // "comentario" field.
  String? _comentario;
  String get comentario => _comentario ?? '';
  bool hasComentario() => _comentario != null;

  // "imagen_url" field.
  String? _imagenUrl;
  String get imagenUrl => _imagenUrl ?? '';
  bool hasImagenUrl() => _imagenUrl != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  void _initializeFields() {
    _productoRef = snapshotData['producto_ref'] as DocumentReference?;
    _productoNombre = snapshotData['producto_nombre'] as String?;
    _usuarioUid = snapshotData['usuario_uid'] as String?;
    _usuarioNombre = snapshotData['usuario_nombre'] as String?;
    _calificacion = castToType<int>(snapshotData['calificacion']);
    _comentario = snapshotData['comentario'] as String?;
    _imagenUrl = snapshotData['imagen_url'] as String?;
    _fecha = snapshotData['fecha'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('resenas');

  static Stream<ResenasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ResenasRecord.fromSnapshot(s));

  static Future<ResenasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ResenasRecord.fromSnapshot(s));

  static ResenasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ResenasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ResenasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ResenasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ResenasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ResenasRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createResenasRecordData({
  DocumentReference? productoRef,
  String? productoNombre,
  String? usuarioUid,
  String? usuarioNombre,
  int? calificacion,
  String? comentario,
  String? imagenUrl,
  DateTime? fecha,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'producto_ref': productoRef,
      'producto_nombre': productoNombre,
      'usuario_uid': usuarioUid,
      'usuario_nombre': usuarioNombre,
      'calificacion': calificacion,
      'comentario': comentario,
      'imagen_url': imagenUrl,
      'fecha': fecha,
    }.withoutNulls,
  );

  return firestoreData;
}

class ResenasRecordDocumentEquality implements Equality<ResenasRecord> {
  const ResenasRecordDocumentEquality();

  @override
  bool equals(ResenasRecord? e1, ResenasRecord? e2) {
    return e1?.productoRef == e2?.productoRef &&
        e1?.productoNombre == e2?.productoNombre &&
        e1?.usuarioUid == e2?.usuarioUid &&
        e1?.usuarioNombre == e2?.usuarioNombre &&
        e1?.calificacion == e2?.calificacion &&
        e1?.comentario == e2?.comentario &&
        e1?.imagenUrl == e2?.imagenUrl &&
        e1?.fecha == e2?.fecha;
  }

  @override
  int hash(ResenasRecord? e) => const ListEquality().hash([
        e?.productoRef,
        e?.productoNombre,
        e?.usuarioUid,
        e?.usuarioNombre,
        e?.calificacion,
        e?.comentario,
        e?.imagenUrl,
        e?.fecha
      ]);

  @override
  bool isValidKey(Object? o) => o is ResenasRecord;
}

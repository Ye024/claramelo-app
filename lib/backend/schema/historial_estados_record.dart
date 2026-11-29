import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Collection historial_estados
class HistorialEstadosRecord extends FirestoreRecord {
  HistorialEstadosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "pedido_ref" field.
  DocumentReference? _pedidoRef;
  DocumentReference? get pedidoRef => _pedidoRef;
  bool hasPedidoRef() => _pedidoRef != null;

  // "estado_anterior" field.
  String? _estadoAnterior;
  String get estadoAnterior => _estadoAnterior ?? '';
  bool hasEstadoAnterior() => _estadoAnterior != null;

  // "estado_nuevo" field.
  String? _estadoNuevo;
  String get estadoNuevo => _estadoNuevo ?? '';
  bool hasEstadoNuevo() => _estadoNuevo != null;

  // "actualizado_por" field.
  String? _actualizadoPor;
  String get actualizadoPor => _actualizadoPor ?? '';
  bool hasActualizadoPor() => _actualizadoPor != null;

  // "comentario" field.
  String? _comentario;
  String get comentario => _comentario ?? '';
  bool hasComentario() => _comentario != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  void _initializeFields() {
    _pedidoRef = snapshotData['pedido_ref'] as DocumentReference?;
    _estadoAnterior = snapshotData['estado_anterior'] as String?;
    _estadoNuevo = snapshotData['estado_nuevo'] as String?;
    _actualizadoPor = snapshotData['actualizado_por'] as String?;
    _comentario = snapshotData['comentario'] as String?;
    _fecha = snapshotData['fecha'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('historial_estados');

  static Stream<HistorialEstadosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HistorialEstadosRecord.fromSnapshot(s));

  static Future<HistorialEstadosRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => HistorialEstadosRecord.fromSnapshot(s));

  static HistorialEstadosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      HistorialEstadosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HistorialEstadosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HistorialEstadosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HistorialEstadosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HistorialEstadosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createHistorialEstadosRecordData({
  DocumentReference? pedidoRef,
  String? estadoAnterior,
  String? estadoNuevo,
  String? actualizadoPor,
  String? comentario,
  DateTime? fecha,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'pedido_ref': pedidoRef,
      'estado_anterior': estadoAnterior,
      'estado_nuevo': estadoNuevo,
      'actualizado_por': actualizadoPor,
      'comentario': comentario,
      'fecha': fecha,
    }.withoutNulls,
  );

  return firestoreData;
}

class HistorialEstadosRecordDocumentEquality
    implements Equality<HistorialEstadosRecord> {
  const HistorialEstadosRecordDocumentEquality();

  @override
  bool equals(HistorialEstadosRecord? e1, HistorialEstadosRecord? e2) {
    return e1?.pedidoRef == e2?.pedidoRef &&
        e1?.estadoAnterior == e2?.estadoAnterior &&
        e1?.estadoNuevo == e2?.estadoNuevo &&
        e1?.actualizadoPor == e2?.actualizadoPor &&
        e1?.comentario == e2?.comentario &&
        e1?.fecha == e2?.fecha;
  }

  @override
  int hash(HistorialEstadosRecord? e) => const ListEquality().hash([
        e?.pedidoRef,
        e?.estadoAnterior,
        e?.estadoNuevo,
        e?.actualizadoPor,
        e?.comentario,
        e?.fecha
      ]);

  @override
  bool isValidKey(Object? o) => o is HistorialEstadosRecord;
}

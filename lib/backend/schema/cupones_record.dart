import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Collection cupones
class CuponesRecord extends FirestoreRecord {
  CuponesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "codigo" field.
  String? _codigo;
  String get codigo => _codigo ?? '';
  bool hasCodigo() => _codigo != null;

  // "descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "porcentaje_descuento" field.
  double? _porcentajeDescuento;
  double get porcentajeDescuento => _porcentajeDescuento ?? 0.0;
  bool hasPorcentajeDescuento() => _porcentajeDescuento != null;

  // "activo" field.
  bool? _activo;
  bool get activo => _activo ?? false;
  bool hasActivo() => _activo != null;

  // "fecha_expiracion" field.
  DateTime? _fechaExpiracion;
  DateTime? get fechaExpiracion => _fechaExpiracion;
  bool hasFechaExpiracion() => _fechaExpiracion != null;

  void _initializeFields() {
    _codigo = snapshotData['codigo'] as String?;
    _descripcion = snapshotData['descripcion'] as String?;
    _porcentajeDescuento =
        castToType<double>(snapshotData['porcentaje_descuento']);
    _activo = snapshotData['activo'] as bool?;
    _fechaExpiracion = snapshotData['fecha_expiracion'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('cupones');

  static Stream<CuponesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CuponesRecord.fromSnapshot(s));

  static Future<CuponesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CuponesRecord.fromSnapshot(s));

  static CuponesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CuponesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CuponesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CuponesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CuponesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CuponesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createCuponesRecordData({
  String? codigo,
  String? descripcion,
  double? porcentajeDescuento,
  bool? activo,
  DateTime? fechaExpiracion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'codigo': codigo,
      'descripcion': descripcion,
      'porcentaje_descuento': porcentajeDescuento,
      'activo': activo,
      'fecha_expiracion': fechaExpiracion,
    }.withoutNulls,
  );

  return firestoreData;
}

class CuponesRecordDocumentEquality implements Equality<CuponesRecord> {
  const CuponesRecordDocumentEquality();

  @override
  bool equals(CuponesRecord? e1, CuponesRecord? e2) {
    return e1?.codigo == e2?.codigo &&
        e1?.descripcion == e2?.descripcion &&
        e1?.porcentajeDescuento == e2?.porcentajeDescuento &&
        e1?.activo == e2?.activo &&
        e1?.fechaExpiracion == e2?.fechaExpiracion;
  }

  @override
  int hash(CuponesRecord? e) => const ListEquality().hash([
        e?.codigo,
        e?.descripcion,
        e?.porcentajeDescuento,
        e?.activo,
        e?.fechaExpiracion
      ]);

  @override
  bool isValidKey(Object? o) => o is CuponesRecord;
}

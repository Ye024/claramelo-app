import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Collection variantes_producto
class VariantesProductoRecord extends FirestoreRecord {
  VariantesProductoRecord._(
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

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  bool hasTipo() => _tipo != null;

  // "nombre_opcion" field.
  String? _nombreOpcion;
  String get nombreOpcion => _nombreOpcion ?? '';
  bool hasNombreOpcion() => _nombreOpcion != null;

  // "precio_extra" field.
  double? _precioExtra;
  double get precioExtra => _precioExtra ?? 0.0;
  bool hasPrecioExtra() => _precioExtra != null;

  // "obligatoria" field.
  bool? _obligatoria;
  bool get obligatoria => _obligatoria ?? false;
  bool hasObligatoria() => _obligatoria != null;

  // "disponible" field.
  bool? _disponible;
  bool get disponible => _disponible ?? false;
  bool hasDisponible() => _disponible != null;

  void _initializeFields() {
    _productoRef = snapshotData['producto_ref'] as DocumentReference?;
    _productoNombre = snapshotData['producto_nombre'] as String?;
    _tipo = snapshotData['tipo'] as String?;
    _nombreOpcion = snapshotData['nombre_opcion'] as String?;
    _precioExtra = castToType<double>(snapshotData['precio_extra']);
    _obligatoria = snapshotData['obligatoria'] as bool?;
    _disponible = snapshotData['disponible'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('variantes_producto');

  static Stream<VariantesProductoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VariantesProductoRecord.fromSnapshot(s));

  static Future<VariantesProductoRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => VariantesProductoRecord.fromSnapshot(s));

  static VariantesProductoRecord fromSnapshot(DocumentSnapshot snapshot) =>
      VariantesProductoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static VariantesProductoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VariantesProductoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'VariantesProductoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VariantesProductoRecord &&
      reference.path == other.reference.path;
}

Map<String, dynamic> createVariantesProductoRecordData({
  DocumentReference? productoRef,
  String? productoNombre,
  String? tipo,
  String? nombreOpcion,
  double? precioExtra,
  bool? obligatoria,
  bool? disponible,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'producto_ref': productoRef,
      'producto_nombre': productoNombre,
      'tipo': tipo,
      'nombre_opcion': nombreOpcion,
      'precio_extra': precioExtra,
      'obligatoria': obligatoria,
      'disponible': disponible,
    }.withoutNulls,
  );

  return firestoreData;
}

class VariantesProductoRecordDocumentEquality
    implements Equality<VariantesProductoRecord> {
  const VariantesProductoRecordDocumentEquality();

  @override
  bool equals(VariantesProductoRecord? e1, VariantesProductoRecord? e2) {
    return e1?.productoRef == e2?.productoRef &&
        e1?.productoNombre == e2?.productoNombre &&
        e1?.tipo == e2?.tipo &&
        e1?.nombreOpcion == e2?.nombreOpcion &&
        e1?.precioExtra == e2?.precioExtra &&
        e1?.obligatoria == e2?.obligatoria &&
        e1?.disponible == e2?.disponible;
  }

  @override
  int hash(VariantesProductoRecord? e) => const ListEquality().hash([
        e?.productoRef,
        e?.productoNombre,
        e?.tipo,
        e?.nombreOpcion,
        e?.precioExtra,
        e?.obligatoria,
        e?.disponible
      ]);

  @override
  bool isValidKey(Object? o) => o is VariantesProductoRecord;
}

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Collection productos
class ProductosRecord extends FirestoreRecord {
  ProductosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "precio" field.
  double? _precio;
  double get precio => _precio ?? 0.0;
  bool hasPrecio() => _precio != null;

  // "porciones" field.
  String? _porciones;
  String get porciones => _porciones ?? '';
  bool hasPorciones() => _porciones != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  bool hasCategoria() => _categoria != null;

  // "imagen" field.
  String? _imagen;
  String get imagen => _imagen ?? '';
  bool hasImagen() => _imagen != null;

  // "disponible" field.
  bool? _disponible;
  bool get disponible => _disponible ?? false;
  bool hasDisponible() => _disponible != null;

  // "destacado" field.
  bool? _destacado;
  bool get destacado => _destacado ?? false;
  bool hasDestacado() => _destacado != null;

  // "opciones_tamano" field.
  List<String>? _opcionesTamano;
  List<String> get opcionesTamano => _opcionesTamano ?? const [];
  bool hasOpcionesTamano() => _opcionesTamano != null;

  // "opciones_cobertura" field.
  List<String>? _opcionesCobertura;
  List<String> get opcionesCobertura => _opcionesCobertura ?? const [];
  bool hasOpcionesCobertura() => _opcionesCobertura != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _descripcion = snapshotData['descripcion'] as String?;
    _precio = castToType<double>(snapshotData['precio']);
    _porciones = snapshotData['porciones'] as String?;
    _categoria = snapshotData['categoria'] as String?;
    _imagen = snapshotData['imagen'] as String?;
    _disponible = snapshotData['disponible'] as bool?;
    _destacado = snapshotData['destacado'] as bool?;
    _opcionesTamano = getDataList(snapshotData['opciones_tamano']);
    _opcionesCobertura = getDataList(snapshotData['opciones_cobertura']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('productos');

  static Stream<ProductosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProductosRecord.fromSnapshot(s));

  static Future<ProductosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProductosRecord.fromSnapshot(s));

  static ProductosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProductosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProductosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProductosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProductosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProductosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createProductosRecordData({
  String? nombre,
  String? descripcion,
  double? precio,
  String? porciones,
  String? categoria,
  String? imagen,
  bool? disponible,
  bool? destacado,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
      'porciones': porciones,
      'categoria': categoria,
      'imagen': imagen,
      'disponible': disponible,
      'destacado': destacado,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProductosRecordDocumentEquality implements Equality<ProductosRecord> {
  const ProductosRecordDocumentEquality();

  @override
  bool equals(ProductosRecord? e1, ProductosRecord? e2) {
    const listEquality = ListEquality();
    return e1?.nombre == e2?.nombre &&
        e1?.descripcion == e2?.descripcion &&
        e1?.precio == e2?.precio &&
        e1?.porciones == e2?.porciones &&
        e1?.categoria == e2?.categoria &&
        e1?.imagen == e2?.imagen &&
        e1?.disponible == e2?.disponible &&
        e1?.destacado == e2?.destacado &&
        listEquality.equals(e1?.opcionesTamano, e2?.opcionesTamano) &&
        listEquality.equals(e1?.opcionesCobertura, e2?.opcionesCobertura);
  }

  @override
  int hash(ProductosRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.descripcion,
        e?.precio,
        e?.porciones,
        e?.categoria,
        e?.imagen,
        e?.disponible,
        e?.destacado,
        const ListEquality().hash(e?.opcionesTamano),
        const ListEquality().hash(e?.opcionesCobertura)
      ]);

  @override
  bool isValidKey(Object? o) => o is ProductosRecord;
}

// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct ItemCarrito
class ItemCarritoStruct extends FFFirebaseStruct {
  ItemCarritoStruct({
    /// ItemCarrito.nombre
    String? nombre,

    /// ItemCarrito.precio
    double? precio,

    /// ItemCarrito.cantidad
    int? cantidad,

    /// ItemCarrito.imagen
    String? imagen,

    /// ItemCarrito.opciones
    String? opciones,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _nombre = nombre,
        _precio = precio,
        _cantidad = cantidad,
        _imagen = imagen,
        _opciones = opciones,
        super(firestoreUtilData);

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  // "precio" field.
  double? _precio;
  double get precio => _precio ?? 0.0;
  set precio(double? val) => _precio = val;

  void incrementPrecio(double amount) => precio = precio + amount;

  bool hasPrecio() => _precio != null;

  // "cantidad" field.
  int? _cantidad;
  int get cantidad => _cantidad ?? 0;
  set cantidad(int? val) => _cantidad = val;

  void incrementCantidad(int amount) => cantidad = cantidad + amount;

  bool hasCantidad() => _cantidad != null;

  // "imagen" field.
  String? _imagen;
  String get imagen => _imagen ?? '';
  set imagen(String? val) => _imagen = val;

  bool hasImagen() => _imagen != null;

  // "opciones" field.
  String? _opciones;
  String get opciones => _opciones ?? '';
  set opciones(String? val) => _opciones = val;

  bool hasOpciones() => _opciones != null;

  static ItemCarritoStruct fromMap(Map<String, dynamic> data) =>
      ItemCarritoStruct(
        nombre: data['nombre'] as String?,
        precio: castToType<double>(data['precio']),
        cantidad: castToType<int>(data['cantidad']),
        imagen: data['imagen'] as String?,
        opciones: data['opciones'] as String?,
      );

  static ItemCarritoStruct? maybeFromMap(dynamic data) => data is Map
      ? ItemCarritoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'nombre': _nombre,
        'precio': _precio,
        'cantidad': _cantidad,
        'imagen': _imagen,
        'opciones': _opciones,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
        'precio': serializeParam(
          _precio,
          ParamType.double,
        ),
        'cantidad': serializeParam(
          _cantidad,
          ParamType.int,
        ),
        'imagen': serializeParam(
          _imagen,
          ParamType.String,
        ),
        'opciones': serializeParam(
          _opciones,
          ParamType.String,
        ),
      }.withoutNulls;

  static ItemCarritoStruct fromSerializableMap(Map<String, dynamic> data) =>
      ItemCarritoStruct(
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
        precio: deserializeParam(
          data['precio'],
          ParamType.double,
          false,
        ),
        cantidad: deserializeParam(
          data['cantidad'],
          ParamType.int,
          false,
        ),
        imagen: deserializeParam(
          data['imagen'],
          ParamType.String,
          false,
        ),
        opciones: deserializeParam(
          data['opciones'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ItemCarritoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ItemCarritoStruct &&
        nombre == other.nombre &&
        precio == other.precio &&
        cantidad == other.cantidad &&
        imagen == other.imagen &&
        opciones == other.opciones;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([nombre, precio, cantidad, imagen, opciones]);
}

ItemCarritoStruct createItemCarritoStruct({
  String? nombre,
  double? precio,
  int? cantidad,
  String? imagen,
  String? opciones,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ItemCarritoStruct(
      nombre: nombre,
      precio: precio,
      cantidad: cantidad,
      imagen: imagen,
      opciones: opciones,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ItemCarritoStruct? updateItemCarritoStruct(
  ItemCarritoStruct? itemCarrito, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    itemCarrito
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addItemCarritoStructData(
  Map<String, dynamic> firestoreData,
  ItemCarritoStruct? itemCarrito,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (itemCarrito == null) {
    return;
  }
  if (itemCarrito.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && itemCarrito.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final itemCarritoData =
      getItemCarritoFirestoreData(itemCarrito, forFieldValue);
  final nestedData =
      itemCarritoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = itemCarrito.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getItemCarritoFirestoreData(
  ItemCarritoStruct? itemCarrito, [
  bool forFieldValue = false,
]) {
  if (itemCarrito == null) {
    return {};
  }
  final firestoreData = mapToFirestore(itemCarrito.toMap());

  // Add any Firestore field values
  mapToFirestore(itemCarrito.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getItemCarritoListFirestoreData(
  List<ItemCarritoStruct>? itemCarritos,
) =>
    itemCarritos?.map((e) => getItemCarritoFirestoreData(e, true)).toList() ??
    [];

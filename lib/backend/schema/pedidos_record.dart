import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Collection pedidos
class PedidosRecord extends FirestoreRecord {
  PedidosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "usuario_uid" field.
  String? _usuarioUid;
  String get usuarioUid => _usuarioUid ?? '';
  bool hasUsuarioUid() => _usuarioUid != null;

  // "cliente_email" field.
  String? _clienteEmail;
  String get clienteEmail => _clienteEmail ?? '';
  bool hasClienteEmail() => _clienteEmail != null;

  // "nombre_cliente" field.
  String? _nombreCliente;
  String get nombreCliente => _nombreCliente ?? '';
  bool hasNombreCliente() => _nombreCliente != null;

  // "telefono" field.
  String? _telefono;
  String get telefono => _telefono ?? '';
  bool hasTelefono() => _telefono != null;

  // "direccion_entrega" field.
  String? _direccionEntrega;
  String get direccionEntrega => _direccionEntrega ?? '';
  bool hasDireccionEntrega() => _direccionEntrega != null;

  // "metodo_pago" field.
  String? _metodoPago;
  String get metodoPago => _metodoPago ?? '';
  bool hasMetodoPago() => _metodoPago != null;

  // "resumen_productos" field.
  String? _resumenProductos;
  String get resumenProductos => _resumenProductos ?? '';
  bool hasResumenProductos() => _resumenProductos != null;

  // "monto_total" field.
  double? _montoTotal;
  double get montoTotal => _montoTotal ?? 0.0;
  bool hasMontoTotal() => _montoTotal != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "fecha_pedido" field.
  DateTime? _fechaPedido;
  DateTime? get fechaPedido => _fechaPedido;
  bool hasFechaPedido() => _fechaPedido != null;

  // "descuento" field.
  double? _descuento;
  double get descuento => _descuento ?? 0.0;
  bool hasDescuento() => _descuento != null;

  // "cupon_aplicado" field.
  String? _cuponAplicado;
  String get cuponAplicado => _cuponAplicado ?? '';
  bool hasCuponAplicado() => _cuponAplicado != null;

  // "comprobante_url" field.
  String? _comprobanteUrl;
  String get comprobanteUrl => _comprobanteUrl ?? '';
  bool hasComprobanteUrl() => _comprobanteUrl != null;

  // "notas" field.
  String? _notas;
  String get notas => _notas ?? '';
  bool hasNotas() => _notas != null;

  void _initializeFields() {
    _usuarioUid = snapshotData['usuario_uid'] as String?;
    _clienteEmail = snapshotData['cliente_email'] as String?;
    _nombreCliente = snapshotData['nombre_cliente'] as String?;
    _telefono = snapshotData['telefono'] as String?;
    _direccionEntrega = snapshotData['direccion_entrega'] as String?;
    _metodoPago = snapshotData['metodo_pago'] as String?;
    _resumenProductos = snapshotData['resumen_productos'] as String?;
    _montoTotal = castToType<double>(snapshotData['monto_total']);
    _estado = snapshotData['estado'] as String?;
    _fechaPedido = snapshotData['fecha_pedido'] as DateTime?;
    _descuento = castToType<double>(snapshotData['descuento']);
    _cuponAplicado = snapshotData['cupon_aplicado'] as String?;
    _comprobanteUrl = snapshotData['comprobante_url'] as String?;
    _notas = snapshotData['notas'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('pedidos');

  static Stream<PedidosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PedidosRecord.fromSnapshot(s));

  static Future<PedidosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PedidosRecord.fromSnapshot(s));

  static PedidosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PedidosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PedidosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PedidosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PedidosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PedidosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createPedidosRecordData({
  String? usuarioUid,
  String? clienteEmail,
  String? nombreCliente,
  String? telefono,
  String? direccionEntrega,
  String? metodoPago,
  String? resumenProductos,
  double? montoTotal,
  String? estado,
  DateTime? fechaPedido,
  double? descuento,
  String? cuponAplicado,
  String? comprobanteUrl,
  String? notas,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'usuario_uid': usuarioUid,
      'cliente_email': clienteEmail,
      'nombre_cliente': nombreCliente,
      'telefono': telefono,
      'direccion_entrega': direccionEntrega,
      'metodo_pago': metodoPago,
      'resumen_productos': resumenProductos,
      'monto_total': montoTotal,
      'estado': estado,
      'fecha_pedido': fechaPedido,
      'descuento': descuento,
      'cupon_aplicado': cuponAplicado,
      'comprobante_url': comprobanteUrl,
      'notas': notas,
    }.withoutNulls,
  );

  return firestoreData;
}

class PedidosRecordDocumentEquality implements Equality<PedidosRecord> {
  const PedidosRecordDocumentEquality();

  @override
  bool equals(PedidosRecord? e1, PedidosRecord? e2) {
    return e1?.usuarioUid == e2?.usuarioUid &&
        e1?.clienteEmail == e2?.clienteEmail &&
        e1?.nombreCliente == e2?.nombreCliente &&
        e1?.telefono == e2?.telefono &&
        e1?.direccionEntrega == e2?.direccionEntrega &&
        e1?.metodoPago == e2?.metodoPago &&
        e1?.resumenProductos == e2?.resumenProductos &&
        e1?.montoTotal == e2?.montoTotal &&
        e1?.estado == e2?.estado &&
        e1?.fechaPedido == e2?.fechaPedido &&
        e1?.descuento == e2?.descuento &&
        e1?.cuponAplicado == e2?.cuponAplicado &&
        e1?.comprobanteUrl == e2?.comprobanteUrl &&
        e1?.notas == e2?.notas;
  }

  @override
  int hash(PedidosRecord? e) => const ListEquality().hash([
        e?.usuarioUid,
        e?.clienteEmail,
        e?.nombreCliente,
        e?.telefono,
        e?.direccionEntrega,
        e?.metodoPago,
        e?.resumenProductos,
        e?.montoTotal,
        e?.estado,
        e?.fechaPedido,
        e?.descuento,
        e?.cuponAplicado,
        e?.comprobanteUrl,
        e?.notas
      ]);

  @override
  bool isValidKey(Object? o) => o is PedidosRecord;
}

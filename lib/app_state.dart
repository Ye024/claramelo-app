import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _carrito = prefs
              .getStringList('ff_carrito')
              ?.map((x) {
                try {
                  return ItemCarritoStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _carrito;
    });
    _safeInit(() {
      _totalCarrito = prefs.getDouble('ff_totalCarrito') ?? _totalCarrito;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  /// App state carrito
  List<ItemCarritoStruct> _carrito = [];
  List<ItemCarritoStruct> get carrito => _carrito;
  set carrito(List<ItemCarritoStruct> value) {
    _carrito = value;
    prefs.setStringList('ff_carrito', value.map((x) => x.serialize()).toList());
  }

  void addToCarrito(ItemCarritoStruct value) {
    carrito.add(value);
    prefs.setStringList(
        'ff_carrito', _carrito.map((x) => x.serialize()).toList());
  }

  void removeFromCarrito(ItemCarritoStruct value) {
    carrito.remove(value);
    prefs.setStringList(
        'ff_carrito', _carrito.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromCarrito(int index) {
    carrito.removeAt(index);
    prefs.setStringList(
        'ff_carrito', _carrito.map((x) => x.serialize()).toList());
  }

  void updateCarritoAtIndex(
    int index,
    ItemCarritoStruct Function(ItemCarritoStruct) updateFn,
  ) {
    carrito[index] = updateFn(_carrito[index]);
    prefs.setStringList(
        'ff_carrito', _carrito.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInCarrito(int index, ItemCarritoStruct value) {
    carrito.insert(index, value);
    prefs.setStringList(
        'ff_carrito', _carrito.map((x) => x.serialize()).toList());
  }

  /// App state totalCarrito
  double _totalCarrito = 0.0;
  double get totalCarrito => _totalCarrito;
  set totalCarrito(double value) {
    _totalCarrito = value;
    prefs.setDouble('ff_totalCarrito', value);
  }

  /// App state tasaUsd
  double _tasaUsd = 0.0022;
  double get tasaUsd => _tasaUsd;
  set tasaUsd(double value) {
    _tasaUsd = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

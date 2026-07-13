import 'package:flutter/foundation.dart';
import 'package:juhacar/pages/aaaMapPage/spare_parts_store/models/spare_store_models.dart';

class SpareDeliveryAddress {
  final String fullName;
  final String governorate;
  final String area;
  final String street;
  final String nearestPoint;
  final String phone;
  final bool saveAsDefault;

  const SpareDeliveryAddress({
    required this.fullName,
    required this.governorate,
    required this.area,
    required this.street,
    required this.nearestPoint,
    required this.phone,
    this.saveAsDefault = false,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullName': fullName,
      'governorate': governorate,
      'area': area,
      'street': street,
      'nearestPoint': nearestPoint,
      'phone': phone,
      'saveAsDefault': saveAsDefault,
    };
  }

  static SpareDeliveryAddress? fromMap(Map<String, dynamic>? map) {
    if (map == null || map.isEmpty) return null;
    final fullName = (map['fullName'] ?? '').toString().trim();
    final governorate = (map['governorate'] ?? '').toString().trim();
    final area = (map['area'] ?? '').toString().trim();
    final street = (map['street'] ?? '').toString().trim();
    final nearestPoint = (map['nearestPoint'] ?? '').toString().trim();
    final phone = (map['phone'] ?? '').toString().trim();
    if (fullName.isEmpty ||
        governorate.isEmpty ||
        area.isEmpty ||
        street.isEmpty ||
        phone.isEmpty) {
      return null;
    }
    return SpareDeliveryAddress(
      fullName: fullName,
      governorate: governorate,
      area: area,
      street: street,
      nearestPoint: nearestPoint,
      phone: phone,
      saveAsDefault: map['saveAsDefault'] == true,
    );
  }
}

class SpareCartLine {
  final StoreProductItem product;
  final int quantity;

  const SpareCartLine({
    required this.product,
    required this.quantity,
  });

  SpareCartLine copyWith({
    StoreProductItem? product,
    int? quantity,
  }) {
    return SpareCartLine(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }
}

class SpareCartState extends ChangeNotifier {
  SpareCartState._();
  static final SpareCartState instance = SpareCartState._();

  final List<SpareCartLine> _lines = <SpareCartLine>[];
  SpareDeliveryAddress? _address;

  List<SpareCartLine> get lines => List<SpareCartLine>.unmodifiable(_lines);
  SpareDeliveryAddress? get address => _address;
  bool get hasAddress => _address != null;
  int get totalItems => _lines.fold<int>(0, (sum, l) => sum + l.quantity);

  void addProduct(StoreProductItem product) {
    final idx = _lines.indexWhere((e) => e.product.id == product.id);
    if (idx >= 0) {
      _lines[idx] = _lines[idx].copyWith(quantity: _lines[idx].quantity + 1);
    } else {
      _lines.add(SpareCartLine(product: product, quantity: 1));
    }
    notifyListeners();
  }

  void increaseQty(String productId) {
    final idx = _lines.indexWhere((e) => e.product.id == productId);
    if (idx < 0) return;
    _lines[idx] = _lines[idx].copyWith(quantity: _lines[idx].quantity + 1);
    notifyListeners();
  }

  void decreaseQty(String productId) {
    final idx = _lines.indexWhere((e) => e.product.id == productId);
    if (idx < 0) return;
    final next = _lines[idx].quantity - 1;
    if (next <= 0) {
      _lines.removeAt(idx);
    } else {
      _lines[idx] = _lines[idx].copyWith(quantity: next);
    }
    notifyListeners();
  }

  void removeProduct(String productId) {
    _lines.removeWhere((e) => e.product.id == productId);
    notifyListeners();
  }

  void setAddress(SpareDeliveryAddress address) {
    _address = address;
    notifyListeners();
  }

  void clearAll() {
    _lines.clear();
    notifyListeners();
  }
}

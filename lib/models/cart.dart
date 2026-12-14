import 'package:flutter/foundation.dart';

import 'product.dart';

class CartItem {
  CartItem(this.product, this.quantity);

  final Product product;
  int quantity;
}

// Simple state holder. Widgets listen to it and rebuild when it changes.
class CartModel extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);
  bool get isEmpty => _items.isEmpty;
  int get totalCount => _items.fold<int>(0, (sum, item) => sum + item.quantity);
  double get totalPrice => _items.fold<double>(
    0,
    (sum, item) => sum + item.product.price * item.quantity,
  );

  void add(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index == -1) {
      _items.add(CartItem(product, 1));
    } else {
      _items[index].quantity++;
    }
    notifyListeners();
  }

  void decrease(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index == -1) return;
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

// One shared cart for the whole app (a simulation, nothing is sent anywhere).
final CartModel cart = CartModel();

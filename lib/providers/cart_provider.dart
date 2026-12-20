import 'package:flutter/foundation.dart';
import '../models/food_item.dart';

class CartLine {
  final FoodItem item;
  int quantity;
  CartLine({required this.item, this.quantity = 1});
  double get subtotal => item.price * quantity;
}

class CartProvider extends ChangeNotifier {
  final Map<String, CartLine> _items = {};

  List<CartLine> get items => _items.values.toList(growable: false);
  int get itemCount => _items.values.fold(0, (sum, line) => sum + line.quantity);
  double get total => _items.values.fold(0, (sum, line) => sum + line.subtotal);

  void add(FoodItem food) {
    if (_items.containsKey(food.id)) {
      _items[food.id]!.quantity++;
    } else {
      _items[food.id] = CartLine(item: food);
    }
    notifyListeners();
  }

  void decrement(String id) {
    final line = _items[id];
    if (line == null) return;
    if (line.quantity <= 1) {
      _items.remove(id);
    } else {
      line.quantity--;
    }
    notifyListeners();
  }

  void remove(String id) {
    _items.remove(id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

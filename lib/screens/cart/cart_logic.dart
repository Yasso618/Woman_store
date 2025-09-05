import 'package:ecommerceapp/core/models/product_modles.dart';

class CartItem {
  final ProductModles product;
  int quantity;
  CartItem({required this.product, this.quantity = 1});

  double get price => product.price! * quantity;

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      product: ProductModles.fromMap(map['product']),
      quantity: map['quantity'],
    );
  }

  Map<String, dynamic> toMap() {
    return {'product': product.toMap(), 'quantity': quantity};
  }
}

class Cart {
  static List<CartItem> items = [];

  static double get total => items.fold(0, (total, item) => total + item.price);

  static void add(CartItem newItem) {
    for (var existingItem in items) {
      if (existingItem.product.title == newItem.product.title) {
        existingItem.quantity++;
        return;
      }
    }
    items.add(newItem);
  }

  static void remove(CartItem item) {
    for (var existingItem in items) {
      if (existingItem.product.title == item.product.title) {
        if (existingItem.quantity > 1) {
          existingItem.quantity--;
        } else {
          items.remove(existingItem);
        }
        return;
      }
    }
  }

  static void removeItem(CartItem item) {
    items.removeWhere((e) => e.product.title == item.product.title);
  }

  static void clear() {
    items.clear();
  }

  static Map<String, dynamic> toMap() {
    return {'items': items.map((item) => item.toMap()).toList()};
  }
}

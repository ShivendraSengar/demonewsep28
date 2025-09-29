import 'package:flutter_application_3/app/data/modals/cart/cart_items.dart';
import 'package:get/get.dart';
import 'package:get/get.dart';
import 'package:collection/collection.dart';

import 'package:hive/hive.dart';

class CartScreenController extends GetxController {
  final box = Hive.box<CartItem>('cartBox');
  var items = <CartItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    items.assignAll(box.values.toList());
  }

  void addToCart(CartItem item) {
    final existing =
        box.values.firstWhereOrNull((e) => e.productId == item.productId);
    if (existing != null) {
      existing.quantity += item.quantity;
      existing.save();
    } else {
      box.add(item);
    }
    items.assignAll(box.values.toList());
  }

  void updateQuantity(int productId, int quantity) {
    final existing =
        box.values.firstWhereOrNull((e) => e.productId == productId);
    if (existing != null) {
      existing.quantity = quantity;
      existing.save();
      items.assignAll(box.values.toList());
    }
  }

  void removeFromCart(int productId) {
    final key =
        box.keys.firstWhereOrNull((k) => box.get(k)!.productId == productId);
    if (key != null) box.delete(key);
    items.assignAll(box.values.toList());
  }

  void clearCart() {
    box.clear();
    items.clear();
  }

  int get totalItems => items.fold(0, (sum, e) => sum + e.quantity);
  double get totalAmount =>
      items.fold(0.0, (sum, e) => sum + (e.price * e.quantity));
}

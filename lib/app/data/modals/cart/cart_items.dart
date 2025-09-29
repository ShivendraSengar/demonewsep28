import 'package:hive/hive.dart';
part 'cart_items.g.dart';

@HiveType(typeId: 0)
class CartItem extends HiveObject {
  @HiveField(0)
  int productId;

  @HiveField(1)
  String title;

  @HiveField(2)
  double price;

  @HiveField(3)
  int quantity;

  CartItem({
    required this.productId,
    required this.title,
    required this.price,
    this.quantity = 1,
  });
}
